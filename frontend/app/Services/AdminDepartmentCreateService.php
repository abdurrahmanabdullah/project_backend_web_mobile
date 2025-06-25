<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\Department;

class AdminDepartmentCreateService
{

public function index(string $userId)
{
   return     [
        
    ]
;
}

public function create(string $userId, array $params)
{
$department = Department::create([
            'name' => $params['name']
        ]);

   return     $department;
}

}