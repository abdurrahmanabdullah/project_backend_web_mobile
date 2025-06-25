<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\LateApplication;
use App\Models\AppNotification;
use App\Models\User;

class UserLateApplicationService
{

public function index(string $userId, array $params)
{
$query = LateApplication::query()
    ->select(['id', 'date', 'reason', 'status_id', 'created_at', 'updated_at'])
    ->orderBy('created_at', 'desc')
    ->with(['user', 'status']);
$myApplications = $query->get();

   return     $myApplications;
}

}