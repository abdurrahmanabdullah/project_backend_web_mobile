<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\DailyAttendance;
use App\Models\LateApplication;
use App\Models\User;

class UserDashboardService
{

public function index(string $userId)
{
$query = DailyAttendance::query();
$myAttendanceCount = $query->count();

$query = DailyAttendance::query()
    ->select(['id', 'date', 'status', 'check_in_time', 'check_out_time'])
    ->orderBy('date', 'desc')
    ->limit(5)
    ->with(['user']);
$myRecentAttendances = $query->get();

   return     [
        $myAttendanceCount,
        $myRecentAttendances
    ]
;
}

}