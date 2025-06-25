<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\Designation;
use App\Models\Department;

class AdminDesignationCreateService
{

public function index(string $userId)
{
$query = Department::query()
    ->select(['id', 'name']);
$departments = $query->get();

   return     $departments;
}

public function create(string $userId, array $params)
{
$designation = Designation::create([
            'name' => $params['name'],
        'department_id' => $params['department_id']
        ]);

   return     $designation;
}

}