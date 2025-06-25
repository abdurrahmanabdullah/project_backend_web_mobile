<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\LateApplication;
use App\Models\AppNotification;
use App\Models\User;

class UserApplyLateService
{

public function index(string $userId)
{
   return     [
        
    ]
;
}

public function create(string $userId, array $params)
{
$application = LateApplication::create([
            'user_id' => $userId,
        'date' => $params['date'],
        'reason' => $params['reason'],
        'status' => $params['status']
        ]);

$userNotification = AppNotification::create([
            'user_id' => $userId,
        'late_application_id' => $params['late_application_id'],
        'title' => $params['title'],
        'message' => $params['message'],
        'type' => $params['type'],
        'is_read' => $params['is_read']
        ]);

$query = User::query()
    ->select(['id'])
    ->where('role', $admin);
$adminUsers = $query->get();

$adminNotification = AppNotification::create([
            'user_id' => $userId,
        'late_application_id' => $params['late_application_id'],
        'title' => $params['title'],
        'message' => $params['message'],
        'type' => $params['type'],
        'is_read' => $params['is_read']
        ]);

   return     $application;
}

}