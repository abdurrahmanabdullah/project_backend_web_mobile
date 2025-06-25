<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\Holiday;

class AdminHolidayEditService
{

public function index(string $userId, string $id)
{
$query = Holiday::query()
    ->where('id', $id)
    ->select(['id', 'name', 'date']);
$holiday = $query->firstOrFail();

   return     $holiday;
}

public function edit(string $userId, string $id, array $params)
{
$holiday = Holiday::findOrFail($id);
        $holiday->update([
            'name' => $params['name'],
        'date' => $params['date']
        ]);

   return     $holiday;
}

}