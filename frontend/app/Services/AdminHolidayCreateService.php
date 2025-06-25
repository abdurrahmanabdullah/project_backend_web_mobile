<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\Holiday;

class AdminHolidayCreateService
{

public function index(string $userId)
{
   return     [
        
    ]
;
}

public function create(string $userId, array $params)
{
$holiday = Holiday::create([
            'name' => $params['name'],
        'date' => $params['date']
        ]);

   return     $holiday;
}

}