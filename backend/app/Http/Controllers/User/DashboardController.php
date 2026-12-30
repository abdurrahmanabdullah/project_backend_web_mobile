<?php

namespace App\Http\Controllers\User;

use App\Http\Controllers\Controller;
use App\Services\DashboardService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class DashboardController extends Controller
{
    public function __invoke(Request $request, DashboardService $dashboard): JsonResponse
    {
        $attendances = $request->user()->dailyAttendances();

        return response()->json([
            'attendances' => $dashboard->attendances($request->user()),
            'applications' => $dashboard->applications($request->user()),
            'recentApplications' => $dashboard->recentApplications($request->user()),
            'myAttendanceCount' => $attendances->count(),
            'myRecentAttendances' => $attendances->latest('date')->limit(5)->get(),
        ]);
    }
}
