@extends('layout')
@section('title', 'Профиль — Чудо Обувь')

@section('content')
<h1>Профиль: {{ $user->full_name }}</h1>

<div class="card">
    <h2>Оформление заказа (корзина)</h2>
    @if(count($cartItems) > 0)
        <table>
            <thead>
                <tr>
                    <th>Модель</th>
                    <th>Размер</th>
                    <th>Цена</th>
                    <th>Количество</th>
                    <th>Сумма</th>
                    <th></th>
                </tr>
            </thead>
            <tbody>
                @foreach($cartItems as $item)
                    <tr>
                        <td>{{ $item->name }}</td>
                        <td>{{ $item->size_value }}</td>
                        <td>{{ number_format($item->price, 0, ',', ' ') }} ₽</td>
                        <td>
                            <form method="POST" action="{{ route('cart.update') }}" class="row">
                                @csrf
                                <input type="hidden" name="stock_item_id" value="{{ $item->id }}">
                                <input type="number" name="quantity" value="{{ $item->cart_qty }}" min="1" max="{{ $item->stock_qty }}" style="width:70px;">
                                <button class="btn" type="submit">Ок</button>
                            </form>
                        </td>
                        <td>{{ number_format($item->line_total, 0, ',', ' ') }} ₽</td>
                        <td>
                            <form method="POST" action="{{ route('cart.remove', $item->id) }}">
                                @csrf
                                <button class="btn btn-danger" type="submit">Удалить</button>
                            </form>
                        </td>
                    </tr>
                @endforeach
            </tbody>
        </table>
        <div class="row" style="justify-content:space-between; margin-top:14px;">
            <div class="price">Итого: {{ number_format($cartTotal, 0, ',', ' ') }} ₽</div>
            <form method="POST" action="{{ route('checkout') }}" class="row">
                @csrf
                @if($user->canManageOrders())
                    <select name="client_id">
                        @foreach($clients as $c)
                            <option value="{{ $c->id }}" @selected($c->id === $user->id)>{{ $c->full_name }}</option>
                        @endforeach
                    </select>
                @endif
                <button class="btn btn-primary" type="submit">Оформить заказ</button>
            </form>
        </div>
    @else
        <p class="muted">Корзина пуста. Выберите обувь в <a href="{{ route('catalog') }}">каталоге</a>.</p>
    @endif
</div>

<div class="grid" style="grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));">
    <div class="card">
        <h2>Мои данные</h2>
        <form method="POST" action="{{ route('profile.update') }}">
            @csrf
            <div style="margin-bottom:8px;"><label>Фамилия</label><br><input type="text" name="last_name" value="{{ old('last_name', $user->last_name) }}" required style="width:100%;"></div>
            <div style="margin-bottom:8px;"><label>Имя</label><br><input type="text" name="first_name" value="{{ old('first_name', $user->first_name) }}" required style="width:100%;"></div>
            <div style="margin-bottom:8px;"><label>Отчество</label><br><input type="text" name="middle_name" value="{{ old('middle_name', $user->middle_name) }}" style="width:100%;"></div>
            <div style="margin-bottom:8px;"><label>Телефон</label><br><input type="text" name="phone" value="{{ old('phone', $user->phone) }}" style="width:100%;"></div>
            <div style="margin-bottom:12px;"><label>Email</label><br><input type="email" name="email" value="{{ old('email', $user->email) }}" style="width:100%;"></div>
            <button class="btn btn-primary" type="submit">Сохранить данные</button>
        </form>
    </div>

    <div class="card">
        <h2>Смена пароля</h2>
        <form method="POST" action="{{ route('profile.password') }}">
            @csrf
            <div style="margin-bottom:8px;"><label>Текущий пароль</label><br><input type="password" name="current_password" required style="width:100%;"></div>
            <div style="margin-bottom:8px;"><label>Новый пароль</label><br><input type="password" name="new_password" required style="width:100%;"></div>
            <div style="margin-bottom:12px;"><label>Повторите новый пароль</label><br><input type="password" name="new_password_confirmation" required style="width:100%;"></div>
            <button class="btn btn-primary" type="submit">Изменить пароль</button>
        </form>
        <details style="margin-top:14px;">
            <summary style="cursor:pointer; color:#3d7d7a; font-weight:700;">Восстановление пароля</summary>
            <form method="POST" action="{{ route('password.reset.local') }}" style="margin-top:10px;">
                @csrf
                <input type="hidden" name="reset_identity" value="{{ $user->login }}">
                <div style="margin-bottom:8px;"><label>Новый пароль</label><br><input type="password" name="new_password" required style="width:100%;"></div>
                <div style="margin-bottom:10px;"><label>Повторите новый пароль</label><br><input type="password" name="new_password_confirmation" required style="width:100%;"></div>
                <button class="btn btn-primary" type="submit">Восстановить пароль</button>
            </form>
        </details>
    </div>
</div>

<div class="card">
    <h2>История моих заказов</h2>
    @if($orders->isEmpty())
        <p class="muted">Заказов пока нет.</p>
    @else
        <table>
            <thead>
                <tr>
                    <th>№</th>
                    <th>Дата заказа</th>
                    <th>Состав заказа</th>
                    <th>Итоговая сумма</th>
                </tr>
            </thead>
            <tbody>
                @foreach($orders as $order)
                    <tr>
                        <td>{{ $order->id }}</td>
                        <td>{{ date('d.m.Y H:i', strtotime($order->order_date)) }}</td>
                        <td>
                            @foreach($orderItems->get($order->id, collect()) as $oi)
                                <div>{{ $oi->product_name }} (размер {{ $oi->size_value }}) × {{ $oi->quantity }} шт. — {{ number_format($oi->unit_price, 0, ',', ' ') }} ₽</div>
                            @endforeach
                        </td>
                        <td><strong>{{ number_format($order->total_amount, 0, ',', ' ') }} ₽</strong></td>
                    </tr>
                @endforeach
            </tbody>
        </table>
    @endif
</div>
@endsection