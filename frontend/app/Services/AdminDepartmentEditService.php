<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\Department;

class AdminDepartmentEditService
{

public function index(string $userId, string $id)
{
$query = Department::query()
    ->where('id', $id)
    ->select(['id', 'name']);
$department = $query->firstOrFail();

   return     $department;
}

public function edit(string $userId, string $id, array $params)
{
$department = Department::findOrFail($id);
        $department->update([
            'name' => $params['name']
        ]);

   return     $department;
}

}