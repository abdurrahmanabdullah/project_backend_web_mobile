<?php

namespace App\Http\Controllers\Admin;

use App\Http\Requests\DesignationRequest;
use App\Models\Department;
use App\Models\Designation;
use Illuminate\Database\Eloquent\Collection;
use Illuminate\Http\JsonResponse;

class DesignationController extends CrudController
{
    protected string $model = Designation::class;

    protected string $label = 'designation';

    protected array $searchable = ['name', 'department.name'];

    protected array $with = ['department:id,name'];

    protected array $blockedBy = ['users'];

    /** The departments to choose from. */
    public function create(): JsonResponse
    {
        return response()->json($this->departments());
    }

    /** The designation, and the departments to choose from. */
    public function edit(string $id): JsonResponse
    {
        return response()->json([
            'designation' => $this->find($id),
            'departments' => $this->departments(),
        ]);
    }

    public function store(DesignationRequest $request): JsonResponse
    {
        return $this->created($request->validated());
    }

    public function update(DesignationRequest $request, string $id): JsonResponse
    {
        return $this->updated($id, $request->validated());
    }

    private function departments(): Collection
    {
        return Department::query()->orderBy('name')->get(['id', 'name']);
    }
}
