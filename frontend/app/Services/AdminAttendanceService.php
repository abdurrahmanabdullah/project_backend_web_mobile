<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\DailyAttendance;
use App\Models\User;

class AdminAttendanceService
{

public function index(string $userId, array $params)
{
$query = DailyAttendance::query()
    ->select(['id', 'date', 'status', 'check_in_time', 'check_out_time', 'user_id'])
    ->with(['user']);
$attendances = $query->get();

   return     $attendances;
}

public function delete(string $userId, string $id)
{
$attendance = DailyAttendance::findOrFail($id)->delete();

   return     $attendance;
}

}