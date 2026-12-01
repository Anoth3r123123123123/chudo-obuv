@extends('layout')
@section('title', 'Каталог — Чудо Обувь')

@section('content')
<h1>Каталог обуви</h1>

@auth
    <form method="GET" action="{{ route('catalog') }}" class="card card-secondary row">
        <input type="text" name="search" placeholder="Поиск по названию, описанию, бренду..." value="{{ request('search') }}" style="flex:1; min-width:220px;">
        <select name="category_id">
            <option value="">Все категории</option>
            @foreach($categories as $cat)
                <option value="{{ $cat->id }}" @selected(request('category_id') == $cat->id)>{{ $cat->name }}</option>
            @endforeach
        </select>
        <select name="manufacturer_id">
            <option value="">Все производители</option>
            @foreach($manufacturers as $man)
                <option value="{{ $man->id }}" @selected(request('manufacturer_id') == $man->id)>{{ $man->name }}</option>
            @endforeach
        </select>
        <select name="sort">
            <option value="">По умолчанию</option>
            <option value="price_asc" @selected(request('sort') === 'price_asc')>Цена: по возрастанию</option>
            <option value="price_desc" @selected(request('sort') === 'price_desc')>Цена: по убыванию</option>
            <option value="name_asc" @selected(request('sort') === 'name_asc')>Название: А–Я</option>
        </select>
        <button class="btn btn-primary" type="submit">Применить</button>
        <a class="btn" href="{{ route('catalog') }}">Сбросить</a>
    </form>
@else
    <div class="card card-secondary">
        Войдите в систему, чтобы пользоваться поиском, фильтрацией, сортировкой и оформлением заказов.
    </div>
@endauth

<div class="grid">
    @forelse($products as $p)
        @php
            $items = $stockByProduct->get($p->id, collect());
            $availableItems = $items->where('quantity', '>', 0);
            $totalStock = $items->sum('quantity');
        @endphp
        <div class="card {{ $totalStock <= 3 ? 'low-stock' : '' }}" style="display:flex; flex-direction:column; justify-content:space-between;">
            <div>
                <img
                    class="product-img"
                    src="{{ asset($p->image ? 'images/products/' . $p->image : 'images/picture.png') }}"
                    onerror="this.onerror=null;this.src='{{ asset('images/picture.png') }}';"
                    alt="{{ $p->name }}"
                >
                <div class="muted">{{ $p->category_name }} / {{ $p->subcategory_name }} · {{ $p->manufacturer_name }}</div>
                <h3 style="margin:6px 0;">{{ $p->name }}</h3>
                <div class="price">{{ number_format($p->price, 0, ',', ' ') }} ₽</div>
                <p class="muted" style="margin:6px 0;">{{ $p->description }}</p>
                <p class="muted" style="margin:6px 0;"><strong>Состав:</strong> {{ $p->composition }}</p>
                <p class="muted" style="margin:6px 0;">
                    <strong>Размерный ряд:</strong>
                    @if($items->isNotEmpty())
                        {{ $items->pluck('size_value')->implode(', ') }}
                    @else
                        —
                    @endif
                </p>
                <p class="muted" style="margin:6px 0;">
                    <strong>Доступные для заказа размеры:</strong>
                    @if($availableItems->isNotEmpty())
                        {{ $availableItems->map(fn($i) => $i->size_value . ' (' . $i->quantity . ' шт.)')->implode(', ') }}
                    @else
                        Нет в наличии
                    @endif
                </p>
                <div class="muted"><strong>Всего доступно:</strong> {{ $totalStock }} шт.</div>
            </div>

            @auth
                @if($availableItems->isNotEmpty())
                    <form method="POST" action="{{ route('cart.add') }}" class="row" style="margin-top:12px;">
                        @csrf
                        <select name="stock_item_id" required style="flex:1;">
                            @foreach($availableItems as $si)
                                <option value="{{ $si->id }}">Размер {{ $si->size_value }} (ост. {{ $si->quantity }})</option>
                            @endforeach
                        </select>
                        <input type="number" name="quantity" value="1" min="1" style="width:70px;">
                        <button class="btn btn-primary" type="submit">В заказ</button>
                    </form>
                @endif
            @endauth
        </div>
    @empty
        <div class="card">Товары не найдены.</div>
    @endforelse
</div>
@endsection