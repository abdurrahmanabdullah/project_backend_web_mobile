<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\Holiday;

class AdminHolidayService
{

public function index(string $userId, array $params)
{
$query = Holiday::query()
    ->select(['id', 'name', 'date'])
    ->orderBy('date', 'desc');
$holidays = $query->get();

   return     $holidays;
}

public function delete(string $userId, string $id)
{
$holiday = Holiday::findOrFail($id)->delete();

   return     $holiday;
}

}