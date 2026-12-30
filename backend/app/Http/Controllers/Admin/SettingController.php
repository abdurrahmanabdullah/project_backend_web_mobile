<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Http\Requests\SettingRequest;
use App\Models\Setting;
use Illuminate\Http\JsonResponse;

class SettingController extends Controller
{
    public function show(): JsonResponse
    {
        return response()->json(Setting::current());
    }

    public function update(SettingRequest $request): JsonResponse
    {
        $settings = Setting::current();
        $settings->update($request->validated());

        return response()->json($settings);
    }
}
