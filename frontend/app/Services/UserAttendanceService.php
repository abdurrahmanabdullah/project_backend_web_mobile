<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\DailyAttendance;

class UserAttendanceService
{

public function index(string $userId, array $params)
{
$query = DailyAttendance::query()
    ->select(['id', 'date', 'status', 'check_in_time', 'check_out_time', 'user_id'])
    ->orderBy('date', 'desc');
$myAttendances = $query->get();

   return     $myAttendances;
}

}