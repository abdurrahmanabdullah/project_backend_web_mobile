<?php

namespace App\Http\Controllers\Admin;

use App\Http\Requests\StatusRequest;
use App\Models\Status;
use Illuminate\Http\JsonResponse;

class StatusController extends CrudController
{
    protected string $model = Status::class;

    protected string $label = 'status';

    protected array $blockedBy = ['lateApplications'];

    public function store(StatusRequest $request): JsonResponse
    {
        return $this->created($request->validated());
    }

    public function update(StatusRequest $request, string $id): JsonResponse
    {
        return $this->updated($id, $request->validated());
    }
}
