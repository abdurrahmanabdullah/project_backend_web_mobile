<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\Department;

class AdminDepartmentService
{

public function index(string $userId, array $params)
{
$query = Department::query()
    ->select(['id', 'name', 'created_at']);
$departments = $query->get();

   return     $departments;
}

public function delete(string $userId, string $id)
{
$department = Department::findOrFail($id)->delete();

   return     $department;
}

}