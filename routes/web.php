<?php

use App\Http\Controllers\ShopController;
use Illuminate\Support\Facades\Route;

Route::get('/', [ShopController::class, 'catalog'])->name('catalog');

Route::get('/login', [ShopController::class, 'loginForm'])->name('login');
Route::post('/login', [ShopController::class, 'login'])->name('login.post');
Route::post('/reset-password', [ShopController::class, 'resetPassword'])->name('password.reset.local');

Route::middleware('auth')->group(function () {
    Route::post('/logout', [ShopController::class, 'logout'])->name('logout');

    Route::post('/cart/add', [ShopController::class, 'cartAdd'])->name('cart.add');
    Route::post('/cart/update', [ShopController::class, 'cartUpdate'])->name('cart.update');
    Route::post('/cart/remove/{stockItemId}', [ShopController::class, 'cartRemove'])->name('cart.remove');
    Route::post('/checkout', [ShopController::class, 'checkout'])->name('checkout');

    Route::get('/profile', [ShopController::class, 'profile'])->name('profile');
    Route::post('/profile/update', [ShopController::class, 'profileUpdate'])->name('profile.update');
    Route::post('/profile/password', [ShopController::class, 'profilePassword'])->name('profile.password');

    Route::get('/orders', [ShopController::class, 'orders'])->name('orders.index');
    Route::post('/orders', [ShopController::class, 'orderStore'])->name('orders.store');
    Route::post('/orders/{id}/delete', [ShopController::class, 'orderDelete'])->name('orders.delete');

    Route::get('/orders/{id}/edit', [ShopController::class, 'orderEdit'])->name('orders.edit');
    Route::post('/orders/{id}/update', [ShopController::class, 'orderUpdate'])->name('orders.update');
    Route::post('/orders/{id}/items/add', [ShopController::class, 'orderAddItem'])->name('orders.items.add');
    Route::post('/orders/{orderId}/items/{itemId}/update', [ShopController::class, 'orderUpdateItem'])->name('orders.items.update');
    Route::post('/orders/{orderId}/items/{itemId}/delete', [ShopController::class, 'orderDeleteItem'])->name('orders.items.delete');
});