<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\WorkSchedule;

class AdminWorkScheduleCreateService
{

public function index(string $userId)
{
   return     [
        
    ]
;
}

public function create(string $userId, array $params)
{
$workSchedule = WorkSchedule::create([
            'name' => $params['name'],
        'start_time' => $params['start_time'],
        'end_time' => $params['end_time'],
        'break_duration_minutes' => $params['break_duration_minutes']
        ]);

   return     $workSchedule;
}

}