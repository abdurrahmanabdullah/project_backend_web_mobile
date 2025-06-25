<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\User;

class AdminUserService
{

public function index(string $userId, array $params)
{
$query = User::query()
    ->select(['id', 'name', 'email', 'username', 'role', 'is_active', 'created_at']);
$users = $query->get();

   return     $users;
}

}