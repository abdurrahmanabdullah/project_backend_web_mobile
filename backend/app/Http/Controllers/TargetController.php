<?php

namespace App\Http\Controllers;

use App\Http\Requests\TargetRequest;
use App\Models\Target;
use Illuminate\Http\JsonResponse;

class TargetController extends Controller
{
    public function index(): JsonResponse
    {
        return response()->json(Target::query()->latest('id')->get());
    }

    public function store(TargetRequest $request): JsonResponse
    {
        return response()->json(Target::query()->create($request->validated()), 201);
    }
}
