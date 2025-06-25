<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\User;
use App\Models\AppNotification;

class UserProfileService
{

public function index(string $userId)
{
$query = User::query()
    ->where('id', $userId)
    ->select(['id', 'name', 'email', 'phone', 'image', 'created_at', 'updated_at']);
$profile = $query->firstOrFail();

   return     $profile;
}

public function updateProfile(string $userId, array $params)
{
$profile = User::findOrFail($id);
        $profile->update([
            'name' => $params['name'],
        'email' => $params['email'],
        'phone' => $params['phone'],
        'image' => $params['image']
        ]);

$notification = Notification::create([
            'user_id' => $userId,
        'title' => $params['title'],
        'message' => $params['message'],
        'type' => $params['type'],
        'is_read' => $params['is_read']
        ]);

   return     $profile;
}

}