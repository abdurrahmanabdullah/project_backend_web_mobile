<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\AppNotification;
use App\Models\LateApplication;
use App\Models\User;

class UserNotificationService
{

public function index(string $userId, array $params)
{
$query = AppNotification::query()
    ->select(['id', 'late_application_id', 'title', 'message', 'type', 'is_read', 'created_at'])
    ->orderBy('created_at', 'desc')
    ->with(['lateApplication']);
$notifications = $query->get();

   return     $notifications;
}

}