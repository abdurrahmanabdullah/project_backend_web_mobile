<?php

namespace App\Http\Controllers\Admin;

use App\Http\Requests\WorkScheduleRequest;
use App\Models\WorkSchedule;
use Illuminate\Http\JsonResponse;

class WorkScheduleController extends CrudController
{
    protected string $model = WorkSchedule::class;

    protected string $label = 'work schedule';

    protected array $blockedBy = ['users'];

    public function store(WorkScheduleRequest $request): JsonResponse
    {
        return $this->created($request->validated());
    }

    public function update(WorkScheduleRequest $request, string $id): JsonResponse
    {
        return $this->updated($id, $request->validated());
    }
}
