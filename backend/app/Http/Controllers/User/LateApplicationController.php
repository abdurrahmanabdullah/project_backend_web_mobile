<?php

namespace App\Http\Controllers\User;

use App\Http\Controllers\Controller;
use App\Http\Requests\ApplyLateRequest;
use App\Http\Requests\ListRequest;
use App\Models\LateApplication;
use App\Services\LateApplicationService;
use Illuminate\Http\JsonResponse;

class LateApplicationController extends Controller
{
    public function index(ListRequest $request): JsonResponse
    {
        $query = LateApplication::query()->whereBelongsTo($request->user())->with('status:id,name')->latest();

        return $this->listing($request, $query, ['date', 'reason', 'status.name'], limit: 100);
    }

    public function store(ApplyLateRequest $request, LateApplicationService $service): JsonResponse
    {
        $application = $service->apply($request->user(), $request->validated('date'), $request->validated('reason'));

        return response()->json($application, 201);
    }
}
