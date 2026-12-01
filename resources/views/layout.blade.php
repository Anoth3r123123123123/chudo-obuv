<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>@yield('title', 'Чудо Обувь')</title>
    <link rel="icon" type="image/x-icon" href="{{ asset('favicon.ico') }}">
    <style>
        * { box-sizing: border-box; }
        body {
            font-family: "Calibri", sans-serif;
            margin: 0;
            background: #FFFFFF;
            color: #222222;
            font-size: 16px;
        }
        input, select, button, textarea {
            font-family: "Calibri", sans-serif;
            font-size: 15px;
        }
        header {
            background: #D2F6E7;
            border-bottom: 2px solid #70B2AF;
            padding: 12px 24px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 12px;
        }
        .brand {
            display: flex;
            align-items: center;
            gap: 12px;
            text-decoration: none;
            color: #111111;
            font-weight: 700;
            font-size: 22px;
        }
        .brand img {
            height: 48px;
            width: auto;
            object-fit: contain;
            display: block;
        }
        nav { display: flex; align-items: center; gap: 12px; flex-wrap: wrap; }
        nav a, .btn {
            padding: 8px 14px;
            border-radius: 6px;
            text-decoration: none;
            border: 1px solid #70B2AF;
            background: #FFFFFF;
            color: #222222;
            cursor: pointer;
            font-size: 15px;
        }
        .btn-primary {
            background: #70B2AF;
            color: #FFFFFF;
            border-color: #70B2AF;
            font-weight: 700;
        }
        .btn-primary:hover {
            background: #5b9d9a;
            border-color: #5b9d9a;
        }
        .btn-danger {
            background: #d94343;
            color: #FFFFFF;
            border-color: #d94343;
        }
        .container { max-width: 1240px; margin: 20px auto; padding: 0 16px; }
        h1 { margin-top: 0; color: #1c3d3b; }
        .alert { padding: 12px 16px; border-radius: 6px; margin-bottom: 16px; }
        .alert-success { background: #D2F6E7; border: 1px solid #70B2AF; color: #163b38; }
        .alert-error { background: #ff8080; border: 1px solid #c94a4a; color: #2b0909; }
        .card {
            background: #FFFFFF;
            border: 1px solid #bfe3d5;
            border-radius: 8px;
            padding: 16px;
            margin-bottom: 16px;
        }
        .card-secondary {
            background: #D2F6E7;
            border: 1px solid #70B2AF;
        }
        .card.low-stock {
            background: #ff8080;
            border-color: #cc5252;
        }
        .card.low-stock .muted,
        .card.low-stock .price {
            color: #1a1a1a;
        }
        .grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap: 16px; }
        .product-img {
            width: 100%;
            height: 210px;
            object-fit: contain;
            background: #FFFFFF;
            border-radius: 6px;
            margin-bottom: 10px;
            padding: 6px;
        }
        table { width: 100%; border-collapse: collapse; background: #FFFFFF; }
        th, td { border: 1px solid #bfe3d5; padding: 10px; text-align: left; vertical-align: top; }
        th { background: #D2F6E7; color: #163b38; }
        input, select { padding: 7px 10px; border: 1px solid #70B2AF; border-radius: 6px; background: #FFFFFF; }
        .row { display: flex; gap: 10px; flex-wrap: wrap; align-items: center; }
        .muted { color: #555555; font-size: 14px; }
        .price { font-size: 20px; font-weight: 700; color: #3d7d7a; margin: 8px 0; }
    </style>
</head>
<body>
<header>
    <a class="brand" href="{{ route('catalog') }}">
        <img src="{{ asset('images/logo.png') }}" alt="Логотип Чудо Обувь">
        <span>Чудо Обувь</span>
    </a>
    <nav>
        <a href="{{ route('catalog') }}">Каталог</a>
        @auth
            @if(auth()->user()->canManageOrders())
                <a href="{{ route('orders.index') }}">Заказы</a>
            @endif
            <a class="btn-primary" href="{{ route('profile') }}">
                Профиль и заказ ({{ array_sum(session('cart', [])) }})
            </a>
            <span class="muted">{{ auth()->user()->full_name }} ({{ auth()->user()->role_name }})</span>
            <form method="POST" action="{{ route('logout') }}" style="margin:0;">
                @csrf
                <button class="btn" type="submit">Выйти</button>
            </form>
        @else
            <a class="btn-primary" href="{{ route('login') }}">Войти</a>
        @endauth
    </nav>
</header>

<div class="container">
    @if(session('success'))
        <div class="alert alert-success">{{ session('success') }}</div>
    @endif
    @if($errors->any())
        <div class="alert alert-error">
            @foreach($errors->all() as $error)
                <div>{{ $error }}</div>
            @endforeach
        </div>
    @endif

    @yield('content')
</div>
</body>
</html>