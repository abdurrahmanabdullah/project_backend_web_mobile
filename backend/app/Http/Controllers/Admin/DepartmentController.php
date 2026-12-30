<?php

namespace App\Http\Controllers\Admin;

use App\Http\Requests\DepartmentRequest;
use App\Models\Department;
use Illuminate\Http\JsonResponse;

class DepartmentController extends CrudController
{
    protected string $model = Department::class;

    protected string $label = 'department';

    protected array $blockedBy = ['designations', 'users'];

    public function store(DepartmentRequest $request): JsonResponse
    {
        return $this->created($request->validated());
    }

    public function update(DepartmentRequest $request, string $id): JsonResponse
    {
        return $this->updated($id, $request->validated());
    }
}
