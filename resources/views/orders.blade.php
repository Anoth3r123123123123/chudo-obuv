@extends('layout')
@section('title', 'Управление заказами — Чудо Обувь')

@section('content')
<h1>Управление заказами</h1>

<div class="card">
    <h2>Добавить новый заказ</h2>
    <form method="POST" action="{{ route('orders.store') }}" class="row">
        @csrf
        <select name="user_id" required>
            @foreach($clients as $c)
                <option value="{{ $c->id }}">{{ $c->full_name }}</option>
            @endforeach
        </select>
        <select name="stock_item_id" required style="flex:1; min-width:260px;">
            @foreach($stockItems as $si)
                <option value="{{ $si->id }}">{{ $si->name }} — размер {{ $si->size_value }} ({{ number_format($si->price, 0, ',', ' ') }} ₽, ост. {{ $si->quantity }})</option>
            @endforeach
        </select>
        <input type="number" name="quantity" value="1" min="1" style="width:75px;">
        <button class="btn btn-primary" type="submit">Создать заказ</button>
    </form>
</div>

<div class="card">
    <h2>Список заказов</h2>
    <table>
        <thead>
            <tr>
                <th>№</th>
                <th>Дата заказа</th>
                <th>ФИО клиента</th>
                <th>Состав заказа</th>
                <th>Итого</th>
                <th>Действия</th>
            </tr>
        </thead>
        <tbody>
            @foreach($orders as $o)
                <tr>
                    <td>{{ $o->id }}</td>
                    <td>{{ date('d.m.Y H:i', strtotime($o->order_date)) }}</td>
                    <td>{{ trim("{$o->last_name} {$o->first_name} {$o->middle_name}") }}</td>
                    <td>
                        <details>
                            <summary style="cursor:pointer;">Показать состав ({{ $orderItems->get($o->id, collect())->count() }} поз.)</summary>
                            <div style="margin-top:8px;">
                                @foreach($orderItems->get($o->id, collect()) as $oi)
                                    <div>{{ $oi->product_name }} (разм. {{ $oi->size_value }}) × {{ $oi->quantity }} — {{ number_format($oi->unit_price, 0, ',', ' ') }} ₽</div>
                                @endforeach
                            </div>
                        </details>
                    </td>
                    <td><strong>{{ number_format($o->total_amount, 0, ',', ' ') }} ₽</strong></td>
                    <td class="row">
                        @if(auth()->user()->isAdmin())
                            <a class="btn" href="{{ route('orders.edit', $o->id) }}">Редактировать</a>
                        @endif
                        <form method="POST" action="{{ route('orders.delete', $o->id) }}" onsubmit="return confirm('Удалить заказ №{{ $o->id }}?');">
                            @csrf
                            <button class="btn btn-danger" type="submit">Удалить</button>
                        </form>
                    </td>
                </tr>
            @endforeach
        </tbody>
    </table>
</div>
@endsection