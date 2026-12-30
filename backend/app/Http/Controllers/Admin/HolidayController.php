<?php

namespace App\Http\Controllers\Admin;

use App\Http\Requests\HolidayRequest;
use App\Models\Holiday;
use Illuminate\Http\JsonResponse;

class HolidayController extends CrudController
{
    protected string $model = Holiday::class;

    protected string $label = 'holiday';

    protected string $newestBy = 'date';

    protected array $searchable = ['name', 'date'];

    public function store(HolidayRequest $request): JsonResponse
    {
        return $this->created($request->validated());
    }

    public function update(HolidayRequest $request, string $id): JsonResponse
    {
        return $this->updated($id, $request->validated());
    }
}
