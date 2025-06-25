<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\Department;
use App\Models\User;
use App\Models\WorkSchedule;
use App\Models\Holiday;
use App\Models\DailyAttendance;
use App\Models\LateApplication;

class DashboardService
{

public function index(string $userId)
{
$query = Department::query();
$departmentCount = $query->count();

$query = User::query();
$userCount = $query->count();

$query = Holiday::query();
$holidayCount = $query->count();

$query = DailyAttendance::query()
    ->select(['id', 'date', 'status', 'check_in_time', 'check_out_time'])
    ->with(['user']);
$recentAttendances = $query->get();

$query = User::query()
    ->select(['id', 'name', 'email', 'username', 'role', 'is_active', 'created_at']);
$recentUsers = $query->get();

   return     [
        $departmentCount,
        $userCount,
        $holidayCount,
        $recentAttendances,
        $recentUsers
    ]
;
}

}