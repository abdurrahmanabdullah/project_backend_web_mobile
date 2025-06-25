<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\Designation;
use App\Models\Department;

class AdminDesignationEditService
{

public function index(string $userId, string $id)
{
$query = Designation::query()
    ->where('id', $id)
    ->select(['id', 'name', 'department_id']);
$designation = $query->firstOrFail();

$query = Department::query()
    ->select(['id', 'name']);
$departments = $query->get();

   return     [
        $designation,
        $departments
    ]
;
}

public function edit(string $userId, string $id, array $params)
{
$designation = Designation::findOrFail($id);
        $designation->update([
            'name' => $params['name'],
        'department_id' => $params['department_id']
        ]);

   return     $designation;
}

}