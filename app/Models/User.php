<?php

namespace App\Models;

use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;

class User extends Authenticatable
{
    use Notifiable;

    protected $fillable = [
        'role_id',
        'login',
        'phone',
        'email',
        'password',
        'last_name',
        'first_name',
        'middle_name',
    ];

    protected $hidden = [
        'password',
        'remember_token',
    ];

    public function getFullNameAttribute(): string
    {
        return trim("{$this->last_name} {$this->first_name} {$this->middle_name}");
    }

    public function getRoleNameAttribute(): string
    {
        return match ((int) $this->role_id) {
            1 => 'Администратор',
            2 => 'Менеджер',
            default => 'Авторизованный пользователь',
        };
    }

    public function isAdmin(): bool
    {
        return (int) $this->role_id === 1;
    }

    public function isManager(): bool
    {
        return (int) $this->role_id === 2;
    }

    public function canManageOrders(): bool
    {
        return in_array((int) $this->role_id, [1, 2], true);
    }
}