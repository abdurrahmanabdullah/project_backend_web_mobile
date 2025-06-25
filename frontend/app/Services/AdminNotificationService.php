<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\AppNotification;
use App\Models\LateApplication;
use App\Models\User;

class AdminNotificationService
{

public function index(string $userId, array $params)
{
$query = AppNotification::query()
    ->select(['id', 'user_id', 'late_application_id', 'title', 'message', 'type', 'is_read', 'created_at'])
    ->orderBy('created_at', 'desc')
    ->with(['user', 'lateApplication']);
$notifications = $query->get();

   return     $notifications;
}

}