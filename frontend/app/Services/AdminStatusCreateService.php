<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\Status;

class AdminStatusCreateService
{

public function index(string $userId)
{
   return     [
        
    ]
;
}

public function create(string $userId, array $params)
{
$status = Status::create([
            'name' => $params['name']
        ]);

   return     $status;
}

}