<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\LateApplication;
use App\Models\User;
use App\Models\Status;

class AdminLateApplicationService
{

public function index(string $userId, array $params)
{
$query = LateApplication::query()
    ->select(['id', 'user_id', 'date', 'reason', 'status_id', 'created_at', 'updated_at'])
    ->orderBy('created_at', 'desc')
    ->with(['user', 'status']);
$lateApplications = $query->get();

   return     $lateApplications;
}

}