<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\WorkSchedule;

class AdminWorkScheduleService
{

public function index(string $userId, array $params)
{
$query = WorkSchedule::query()
    ->select(['id', 'name', 'start_time', 'end_time', 'break_duration_minutes']);
$workSchedules = $query->get();

   return     $workSchedules;
}

public function delete(string $userId, string $id)
{
$workSchedule = WorkSchedule::findOrFail($id)->delete();

   return     $workSchedule;
}

}