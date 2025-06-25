<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\WorkSchedule;

class AdminWorkScheduleEditService
{

public function index(string $userId, string $id)
{
$query = WorkSchedule::query()
    ->where('id', $id)
    ->select(['id', 'name', 'start_time', 'end_time', 'break_duration_minutes']);
$workSchedule = $query->firstOrFail();

   return     $workSchedule;
}

public function edit(string $userId, string $id, array $params)
{
$workSchedule = WorkSchedule::findOrFail($id);
        $workSchedule->update([
            'name' => $params['name'],
        'start_time' => $params['start_time'],
        'end_time' => $params['end_time'],
        'break_duration_minutes' => $params['break_duration_minutes']
        ]);

   return     $workSchedule;
}

}