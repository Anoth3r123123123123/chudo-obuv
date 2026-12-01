@extends('layout')
@section('title', 'Авторизация — Чудо Обувь')

@section('content')
<h1>Авторизация</h1>

<div class="grid" style="grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));">
    <div class="card card-secondary">
        <h2>Вход в систему</h2>
        <form method="POST" action="{{ route('login.post') }}">
            @csrf
            <div style="margin-bottom:12px;">
                <label>Логин, телефон или email</label><br>
                <input type="text" name="identity" value="{{ old('identity') }}" required style="width:100%; margin-top:4px;">
            </div>
            <div style="margin-bottom:12px;">
                <label>Пароль</label><br>
                <input type="password" name="password" required style="width:100%; margin-top:4px;">
            </div>
            <button class="btn btn-primary" type="submit">Войти</button>
        </form>
        <div class="muted" style="margin-top:16px;">
            <strong>Тестовые аккаунты (пароль 123456):</strong><br>
            Администратор: <code>isivanov</code><br>
            Менеджер: <code>papetrov</code><br>
            Пользователь: <code>asidorova</code>
        </div>
    </div>

    <div class="card">
        <h2>Восстановление пароля</h2>
        <form method="POST" action="{{ route('password.reset.local') }}">
            @csrf
            <div style="margin-bottom:12px;">
                <label>Логин, телефон или email</label><br>
                <input type="text" name="reset_identity" required style="width:100%; margin-top:4px;">
            </div>
            <div style="margin-bottom:12px;">
                <label>Новый пароль</label><br>
                <input type="password" name="new_password" required style="width:100%; margin-top:4px;">
            </div>
            <div style="margin-bottom:12px;">
                <label>Повторите новый пароль</label><br>
                <input type="password" name="new_password_confirmation" required style="width:100%; margin-top:4px;">
            </div>
            <button class="btn btn-primary" type="submit">Восстановить пароль</button>
        </form>
    </div>
</div>
@endsection