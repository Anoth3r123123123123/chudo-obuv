@extends('layout')
@section('title', 'Редактирование заказа — Чудо Обувь')

@section('content')
<div class="row" style="justify-content:space-between; margin-bottom:14px;">
    <h1>Редактирование заказа №{{ $order->id }}</h1>
    <a class="btn" href="{{ route('orders.index') }}">← К списку заказов</a>
</div>

<div class="card">
    <h2>Основные данные заказа</h2>
    <form method="POST" action="{{ route('orders.update', $order->id) }}" class="row">
        @csrf
        <select name="user_id" required>
            @foreach($clients as $c)
                <option value="{{ $c->id }}" @selected($c->id == $order->user_id)>{{ $c->full_name }}</option>
            @endforeach
        </select>
        <input type="datetime-local" name="order_date" value="{{ date('Y-m-d\TH:i', strtotime($order->order_date)) }}" required>
        <button class="btn btn-primary" type="submit">Сохранить</button>
    </form>
</div>

<div class="card">
    <h2>Состав заказа (итого: {{ number_format($order->total_amount, 0, ',', ' ') }} ₽)</h2>
    <table>
        <thead>
            <tr>
                <th>Модель</th>
                <th>Размер</th>
                <th>Цена за ед.</th>
                <th>Количество</th>
                <th>Сумма</th>
                <th></th>
            </tr>
        </thead>
        <tbody>
            @foreach($items as $item)
                <tr>
                    <td>{{ $item->product_name }}</td>
                    <td>{{ $item->size_value }}</td>
                    <td>{{ number_format($item->unit_price, 0, ',', ' ') }} ₽</td>
                    <td>
                        <form method="POST" action="{{ route('orders.items.update', [$order->id, $item->id]) }}" class="row">
                            @csrf
                            <input type="number" name="quantity" value="{{ $item->quantity }}" min="1" max="{{ $item->quantity + $item->stock_qty }}" style="width:75px;">
                            <button class="btn" type="submit">Ок</button>
                        </form>
                    </td>
                    <td>{{ number_format($item->quantity * $item->unit_price, 0, ',', ' ') }} ₽</td>
                    <td>
                        <form method="POST" action="{{ route('orders.items.delete', [$order->id, $item->id]) }}">
                            @csrf
                            <button class="btn btn-danger" type="submit">Удалить</button>
                        </form>
                    </td>
                </tr>
            @endforeach
        </tbody>
    </table>

    <h3 style="margin-top:18px;">Добавить позицию в заказ</h3>
    <form method="POST" action="{{ route('orders.items.add', $order->id) }}" class="row">
        @csrf
        <select name="stock_item_id" required style="flex:1; min-width:260px;">
            @foreach($stockItems as $si)
                <option value="{{ $si->id }}">{{ $si->name }} — размер {{ $si->size_value }} ({{ number_format($si->price, 0, ',', ' ') }} ₽, ост. {{ $si->quantity }})</option>
            @endforeach
        </select>
        <input type="number" name="quantity" value="1" min="1" style="width:75px;">
        <button class="btn btn-primary" type="submit">Добавить</button>
    </form>
</div>
@endsection