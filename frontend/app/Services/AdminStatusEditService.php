<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\Status;

class AdminStatusEditService
{

public function index(string $userId, string $id)
{
$query = Status::query()
    ->where('id', $id)
    ->select(['id', 'name']);
$status = $query->firstOrFail();

   return     $status;
}

public function edit(string $userId, string $id, array $params)
{
$status = Status::findOrFail($id);
        $status->update([
            'name' => $params['name']
        ]);

   return     $status;
}

}