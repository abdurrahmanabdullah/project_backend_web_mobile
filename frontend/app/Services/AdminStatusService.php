<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\Status;

class AdminStatusService
{

public function index(string $userId, array $params)
{
$query = Status::query()
    ->select(['id', 'name', 'created_at']);
$statuses = $query->get();

   return     $statuses;
}

public function delete(string $userId, string $id)
{
$status = Status::findOrFail($id)->delete();

   return     $status;
}

}