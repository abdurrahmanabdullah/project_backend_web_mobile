<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\Designation;
use App\Models\Department;

class AdminDesignationService
{

public function index(string $userId, array $params)
{
$query = Designation::query()
    ->select(['id', 'name', 'department_id', 'created_at'])
    ->with(['department']);
$designations = $query->get();

   return     $designations;
}

public function delete(string $userId, string $id)
{
$designation = Designation::findOrFail($id)->delete();

   return     $designation;
}

}