<?php

namespace App\Http\Controllers;

use App\Models\User;
use Carbon\Carbon;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\Rule;

class ShopController extends Controller
{
    // Каталог товаров (для гостей — без фильтров; для вошедших — поиск, фильтры, сортировка)
    public function catalog(Request $request)
    {
        $query = DB::table('products as p')
            ->join('subcategories as sc', 'sc.id', '=', 'p.subcategory_id')
            ->join('categories as c', 'c.id', '=', 'sc.category_id')
            ->join('manufacturers as m', 'm.id', '=', 'p.manufacturer_id')
            ->select(
                'p.*',
                'c.id as category_id',
                'c.name as category_name',
                'sc.name as subcategory_name',
                'm.name as manufacturer_name'
            );

        if (Auth::check()) {
            if ($request->filled('search')) {
                $s = '%' . trim($request->input('search')) . '%';
                $query->where(function ($q) use ($s) {
                    $q->where('p.name', 'like', $s)
                        ->orWhere('p.description', 'like', $s)
                        ->orWhere('p.composition', 'like', $s)
                        ->orWhere('m.name', 'like', $s);
                });
            }

            if ($request->filled('category_id')) {
                $query->where('c.id', (int) $request->input('category_id'));
            }

            if ($request->filled('manufacturer_id')) {
                $query->where('m.id', (int) $request->input('manufacturer_id'));
            }

            match ($request->input('sort')) {
                'price_asc' => $query->orderBy('p.price', 'asc'),
                'price_desc' => $query->orderBy('p.price', 'desc'),
                'name_asc' => $query->orderBy('p.name', 'asc'),
                default => $query->orderBy('p.id', 'asc'),
            };
        } else {
            $query->orderBy('p.id', 'asc');
        }

        $products = $query->get();

        $stockByProduct = DB::table('stock_items as si')
            ->join('sizes as sz', 'sz.id', '=', 'si.size_id')
            ->select('si.id', 'si.product_id', 'si.quantity', 'sz.size_value')
            ->orderByRaw('CAST(sz.size_value AS DECIMAL(5,1)) ASC')
            ->get()
            ->groupBy('product_id');

        $categories = DB::table('categories')->orderBy('name')->get();
        $manufacturers = DB::table('manufacturers')->orderBy('name')->get();

        return view('catalog', compact('products', 'stockByProduct', 'categories', 'manufacturers'));
    }

    // Вход и восстановление пароля
    public function loginForm()
    {
        return view('login');
    }

    public function login(Request $request)
    {
        $request->validate([
            'identity' => ['required', 'string'],
            'password' => ['required', 'string'],
        ]);

        $identity = trim($request->input('identity'));

        $user = User::where('login', $identity)
            ->orWhere('email', $identity)
            ->orWhere('phone', $identity)
            ->first();

        if ($user && Hash::check($request->input('password'), $user->password)) {
            Auth::login($user);
            $request->session()->regenerate();
            return redirect()->route('catalog')->with('success', 'Добро пожаловать, ' . $user->full_name . '!');
        }

        return back()->withErrors(['identity' => 'Неверный логин, телефон, email или пароль.'])->onlyInput('identity');
    }

    public function resetPassword(Request $request)
    {
        $request->validate([
            'reset_identity' => ['required', 'string'],
            'new_password' => ['required', 'string', 'min:4', 'confirmed'],
        ]);

        $identity = trim($request->input('reset_identity'));
        $user = User::where('login', $identity)
            ->orWhere('email', $identity)
            ->orWhere('phone', $identity)
            ->first();

        if (!$user) {
            return back()->withErrors(['reset_identity' => 'Пользователь с такими данными не найден.']);
        }

        $user->password = Hash::make($request->input('new_password'));
        $user->save();

        return back()->with('success', 'Пароль успешно восстановлен. Теперь можно войти с новым паролем.');
    }

    public function logout(Request $request)
    {
        Auth::logout();
        $request->session()->invalidate();
        $request->session()->regenerateToken();
        return redirect()->route('catalog')->with('success', 'Вы вышли из системы.');
    }

    // Корзина и оформление заказа
    public function cartAdd(Request $request)
    {
        $request->validate([
            'stock_item_id' => ['required', 'integer', 'exists:stock_items,id'],
            'quantity' => ['required', 'integer', 'min:1'],
        ]);

        $stockItem = DB::table('stock_items')->where('id', $request->input('stock_item_id'))->first();
        $qty = (int) $request->input('quantity');
        $cart = session('cart', []);
        $newQty = ($cart[$stockItem->id] ?? 0) + $qty;

        if ($newQty > $stockItem->quantity) {
            return back()->withErrors(['cart' => "Недостаточно товара на складе (доступно: {$stockItem->quantity} шт.)."]);
        }

        $cart[$stockItem->id] = $newQty;
        session(['cart' => $cart]);

        return back()->with('success', 'Позиция добавлена в заказ (перейдите в Профиль для оформления).');
    }

    public function cartUpdate(Request $request)
    {
        $request->validate([
            'stock_item_id' => ['required', 'integer'],
            'quantity' => ['required', 'integer', 'min:0'],
        ]);

        $id = (int) $request->input('stock_item_id');
        $qty = (int) $request->input('quantity');
        $cart = session('cart', []);

        if ($qty <= 0) {
            unset($cart[$id]);
        } else {
            $stockItem = DB::table('stock_items')->where('id', $id)->first();
            if (!$stockItem || $qty > $stockItem->quantity) {
                return back()->withErrors(['cart' => 'Превышено доступное количество на складе.']);
            }
            $cart[$id] = $qty;
        }

        session(['cart' => $cart]);
        return back()->with('success', 'Корзина обновлена.');
    }

    public function cartRemove(int $stockItemId)
    {
        $cart = session('cart', []);
        unset($cart[$stockItemId]);
        session(['cart' => $cart]);
        return back()->with('success', 'Позиция удалена из корзины.');
    }

    public function checkout(Request $request)
    {
        $cart = session('cart', []);
        if (empty($cart)) {
            return back()->withErrors(['cart' => 'Корзина пуста.']);
        }

        $clientId = Auth::user()->canManageOrders() && $request->filled('client_id')
            ? (int) $request->input('client_id')
            : Auth::id();

        try {
            DB::transaction(function () use ($cart, $clientId) {
                $total = 0;
                $orderId = DB::table('orders')->insertGetId([
                    'user_id' => $clientId,
                    'order_date' => now(),
                    'total_amount' => 0,
                    'created_at' => now(),
                    'updated_at' => now(),
                ]);

                foreach ($cart as $stockItemId => $qty) {
                    $item = DB::table('stock_items as si')
                        ->join('products as p', 'p.id', '=', 'si.product_id')
                        ->where('si.id', $stockItemId)
                        ->select('si.id', 'si.quantity', 'p.price', 'p.name')
                        ->lockForUpdate()
                        ->first();

                    if (!$item || $item->quantity < $qty) {
                        throw new \RuntimeException('Недостаточно остатков на складе для одной из позиций.');
                    }

                    DB::table('order_items')->insert([
                        'order_id' => $orderId,
                        'stock_item_id' => $item->id,
                        'quantity' => $qty,
                        'unit_price' => $item->price,
                    ]);

                    DB::table('stock_items')->where('id', $item->id)->decrement('quantity', $qty);
                    $total += $item->price * $qty;
                }

                DB::table('orders')->where('id', $orderId)->update(['total_amount' => $total]);
            });
        } catch (\RuntimeException $e) {
            return back()->withErrors(['cart' => $e->getMessage()]);
        }

        session()->forget('cart');
        return redirect()->route('profile')->with('success', 'Заказ успешно оформлен!');
    }

    // Профиль пользователя
    public function profile()
    {
        $user = Auth::user();
        $cart = session('cart', []);
        $cartItems = [];
        $cartTotal = 0;

        if (!empty($cart)) {
            $rows = DB::table('stock_items as si')
                ->join('products as p', 'p.id', '=', 'si.product_id')
                ->join('sizes as sz', 'sz.id', '=', 'si.size_id')
                ->whereIn('si.id', array_keys($cart))
                ->select('si.id', 'si.quantity as stock_qty', 'p.name', 'p.price', 'sz.size_value')
                ->get();

            foreach ($rows as $row) {
                $qty = $cart[$row->id];
                $row->cart_qty = $qty;
                $row->line_total = $qty * $row->price;
                $cartTotal += $row->line_total;
                $cartItems[] = $row;
            }
        }

        $orders = DB::table('orders')
            ->where('user_id', $user->id)
            ->orderByDesc('order_date')
            ->orderByDesc('id')
            ->get();

        $orderItems = DB::table('order_items as oi')
            ->join('stock_items as si', 'si.id', '=', 'oi.stock_item_id')
            ->join('products as p', 'p.id', '=', 'si.product_id')
            ->join('sizes as sz', 'sz.id', '=', 'si.size_id')
            ->whereIn('oi.order_id', $orders->pluck('id'))
            ->select('oi.*', 'p.name as product_name', 'sz.size_value')
            ->get()
            ->groupBy('order_id');

        $clients = $user->canManageOrders()
            ? User::orderBy('last_name')->get()
            : collect();

        return view('profile', compact('user', 'cartItems', 'cartTotal', 'orders', 'orderItems', 'clients'));
    }

    public function profileUpdate(Request $request)
    {
        $user = Auth::user();

        $data = $request->validate([
            'last_name' => ['required', 'string', 'max:100'],
            'first_name' => ['required', 'string', 'max:100'],
            'middle_name' => ['nullable', 'string', 'max:100'],
            'phone' => ['nullable', 'string', 'max:20', Rule::unique('users', 'phone')->ignore($user->id)],
            'email' => ['nullable', 'email', 'max:150', Rule::unique('users', 'email')->ignore($user->id)],
        ]);

        $user->update($data);
        return back()->with('success', 'Данные профиля обновлены.');
    }

    public function profilePassword(Request $request)
    {
        $user = Auth::user();

        $request->validate([
            'current_password' => ['required', 'string'],
            'new_password' => ['required', 'string', 'min:4', 'confirmed'],
        ]);

        if (!Hash::check($request->input('current_password'), $user->password)) {
            return back()->withErrors(['current_password' => 'Текущий пароль указан неверно.']);
        }

        $user->password = Hash::make($request->input('new_password'));
        $user->save();

        return back()->with('success', 'Пароль успешно изменён.');
    }

    // Управление заказами (Менеджер и Администратор)
    public function orders()
    {
        abort_unless(Auth::user()->canManageOrders(), 403);

        $orders = DB::table('orders as o')
            ->join('users as u', 'u.id', '=', 'o.user_id')
            ->select('o.*', 'u.last_name', 'u.first_name', 'u.middle_name')
            ->orderByDesc('o.order_date')
            ->orderByDesc('o.id')
            ->get();

        $orderItems = DB::table('order_items as oi')
            ->join('stock_items as si', 'si.id', '=', 'oi.stock_item_id')
            ->join('products as p', 'p.id', '=', 'si.product_id')
            ->join('sizes as sz', 'sz.id', '=', 'si.size_id')
            ->select('oi.*', 'p.name as product_name', 'sz.size_value')
            ->get()
            ->groupBy('order_id');

        $clients = User::orderBy('last_name')->get();
        $stockItems = DB::table('stock_items as si')
            ->join('products as p', 'p.id', '=', 'si.product_id')
            ->join('sizes as sz', 'sz.id', '=', 'si.size_id')
            ->where('si.quantity', '>', 0)
            ->select('si.id', 'si.quantity', 'p.name', 'p.price', 'sz.size_value')
            ->orderBy('p.name')
            ->get();

        return view('orders', compact('orders', 'orderItems', 'clients', 'stockItems'));
    }

    public function orderStore(Request $request)
    {
        abort_unless(Auth::user()->canManageOrders(), 403);

        $data = $request->validate([
            'user_id' => ['required', 'integer', 'exists:users,id'],
            'stock_item_id' => ['required', 'integer', 'exists:stock_items,id'],
            'quantity' => ['required', 'integer', 'min:1'],
        ]);

        try {
            DB::transaction(function () use ($data) {
                $item = DB::table('stock_items as si')
                    ->join('products as p', 'p.id', '=', 'si.product_id')
                    ->where('si.id', $data['stock_item_id'])
                    ->select('si.id', 'si.quantity', 'p.price')
                    ->lockForUpdate()
                    ->first();

                if (!$item || $item->quantity < $data['quantity']) {
                    throw new \RuntimeException('Недостаточно товара на складе.');
                }

                $total = $item->price * $data['quantity'];
                $orderId = DB::table('orders')->insertGetId([
                    'user_id' => $data['user_id'],
                    'order_date' => now(),
                    'total_amount' => $total,
                    'created_at' => now(),
                    'updated_at' => now(),
                ]);

                DB::table('order_items')->insert([
                    'order_id' => $orderId,
                    'stock_item_id' => $item->id,
                    'quantity' => $data['quantity'],
                    'unit_price' => $item->price,
                ]);

                DB::table('stock_items')->where('id', $item->id)->decrement('quantity', $data['quantity']);
            });
        } catch (\RuntimeException $e) {
            return back()->withErrors(['order' => $e->getMessage()]);
        }

        return redirect()->route('orders.index')->with('success', 'Новый заказ добавлен.');
    }

    public function orderDelete(int $id)
    {
        abort_unless(Auth::user()->canManageOrders(), 403);

        DB::transaction(function () use ($id) {
            $items = DB::table('order_items')->where('order_id', $id)->get();
            foreach ($items as $item) {
                DB::table('stock_items')->where('id', $item->stock_item_id)->increment('quantity', $item->quantity);
            }
            DB::table('orders')->where('id', $id)->delete();
        });

        return redirect()->route('orders.index')->with('success', "Заказ №{$id} удалён, остатки возвращены на склад.");
    }

    // Редактирование заказа (только Администратор)
    public function orderEdit(int $id)
    {
        abort_unless(Auth::user()->isAdmin(), 403);

        $order = DB::table('orders')->where('id', $id)->firstOrFail();
        $items = DB::table('order_items as oi')
            ->join('stock_items as si', 'si.id', '=', 'oi.stock_item_id')
            ->join('products as p', 'p.id', '=', 'si.product_id')
            ->join('sizes as sz', 'sz.id', '=', 'si.size_id')
            ->where('oi.order_id', $id)
            ->select('oi.*', 'p.name as product_name', 'sz.size_value', 'si.quantity as stock_qty')
            ->get();

        $clients = User::orderBy('last_name')->get();
        $stockItems = DB::table('stock_items as si')
            ->join('products as p', 'p.id', '=', 'si.product_id')
            ->join('sizes as sz', 'sz.id', '=', 'si.size_id')
            ->where('si.quantity', '>', 0)
            ->select('si.id', 'si.quantity', 'p.name', 'p.price', 'sz.size_value')
            ->orderBy('p.name')
            ->get();

        return view('order_edit', compact('order', 'items', 'clients', 'stockItems'));
    }

    public function orderUpdate(Request $request, int $id)
    {
        abort_unless(Auth::user()->isAdmin(), 403);

        $data = $request->validate([
            'user_id' => ['required', 'integer', 'exists:users,id'],
            'order_date' => ['required', 'date'],
        ]);

        DB::table('orders')->where('id', $id)->update([
            'user_id' => $data['user_id'],
            'order_date' => Carbon::parse($data['order_date'])->format('Y-m-d H:i:s'),
            'updated_at' => now(),
        ]);

        return back()->with('success', 'Данные заказа обновлены.');
    }

    public function orderAddItem(Request $request, int $id)
    {
        abort_unless(Auth::user()->isAdmin(), 403);

        $data = $request->validate([
            'stock_item_id' => ['required', 'integer', 'exists:stock_items,id'],
            'quantity' => ['required', 'integer', 'min:1'],
        ]);

        try {
            DB::transaction(function () use ($id, $data) {
                $stock = DB::table('stock_items as si')
                    ->join('products as p', 'p.id', '=', 'si.product_id')
                    ->where('si.id', $data['stock_item_id'])
                    ->select('si.id', 'si.quantity', 'p.price')
                    ->lockForUpdate()
                    ->first();

                if (!$stock || $stock->quantity < $data['quantity']) {
                    throw new \RuntimeException('Недостаточно остатков на складе.');
                }

                $existing = DB::table('order_items')
                    ->where('order_id', $id)
                    ->where('stock_item_id', $stock->id)
                    ->first();

                if ($existing) {
                    DB::table('order_items')->where('id', $existing->id)->increment('quantity', $data['quantity']);
                } else {
                    DB::table('order_items')->insert([
                        'order_id' => $id,
                        'stock_item_id' => $stock->id,
                        'quantity' => $data['quantity'],
                        'unit_price' => $stock->price,
                    ]);
                }

                DB::table('stock_items')->where('id', $stock->id)->decrement('quantity', $data['quantity']);
                $this->recalcOrderTotal($id);
            });
        } catch (\RuntimeException $e) {
            return back()->withErrors(['order' => $e->getMessage()]);
        }

        return back()->with('success', 'Позиция добавлена в заказ.');
    }

    public function orderUpdateItem(Request $request, int $orderId, int $itemId)
    {
        abort_unless(Auth::user()->isAdmin(), 403);

        $data = $request->validate(['quantity' => ['required', 'integer', 'min:1']]);

        try {
            DB::transaction(function () use ($orderId, $itemId, $data) {
                $item = DB::table('order_items')->where('id', $itemId)->where('order_id', $orderId)->firstOrFail();
                $diff = $data['quantity'] - $item->quantity;

                if ($diff > 0) {
                    $stock = DB::table('stock_items')->where('id', $item->stock_item_id)->lockForUpdate()->first();
                    if ($stock->quantity < $diff) {
                        throw new \RuntimeException('Недостаточно товара на складе для увеличения количества.');
                    }
                    DB::table('stock_items')->where('id', $item->stock_item_id)->decrement('quantity', $diff);
                } elseif ($diff < 0) {
                    DB::table('stock_items')->where('id', $item->stock_item_id)->increment('quantity', abs($diff));
                }

                DB::table('order_items')->where('id', $itemId)->update(['quantity' => $data['quantity']]);
                $this->recalcOrderTotal($orderId);
            });
        } catch (\RuntimeException $e) {
            return back()->withErrors(['order' => $e->getMessage()]);
        }

        return back()->with('success', 'Количество обновлено.');
    }

    public function orderDeleteItem(int $orderId, int $itemId)
    {
        abort_unless(Auth::user()->isAdmin(), 403);

        DB::transaction(function () use ($orderId, $itemId) {
            $item = DB::table('order_items')->where('id', $itemId)->where('order_id', $orderId)->firstOrFail();
            DB::table('stock_items')->where('id', $item->stock_item_id)->increment('quantity', $item->quantity);
            DB::table('order_items')->where('id', $itemId)->delete();
            $this->recalcOrderTotal($orderId);
        });

        return back()->with('success', 'Позиция удалена из заказа.');
    }

    private function recalcOrderTotal(int $orderId): void
    {
        $total = DB::table('order_items')
            ->where('order_id', $orderId)
            ->selectRaw('COALESCE(SUM(quantity * unit_price), 0) as total')
            ->value('total');

        DB::table('orders')->where('id', $orderId)->update([
            'total_amount' => $total,
            'updated_at' => now(),
        ]);
    }
}