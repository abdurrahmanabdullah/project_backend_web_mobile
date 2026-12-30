<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\DailyAttendance;
use App\Models\Department;
use App\Models\Holiday;
use App\Models\User;
use App\Services\DashboardService;
use Illuminate\Http\JsonResponse;

class DashboardController extends Controller
{
    private const RECENT = 10;

    public function __invoke(DashboardService $dashboard): JsonResponse
    {
        return response()->json([
            'departmentCount' => Department::query()->count(),
            'userCount' => User::query()->count(),
            'holidayCount' => Holiday::query()->count(),
            'attendances' => $dashboard->attendances(),
            'applications' => $dashboard->applications(),
            'recentApplications' => $dashboard->recentApplications(),
            'recentAttendances' => DailyAttendance::query()->with('user:id,name,image')
                ->latest('date')->limit(self::RECENT)->get(),
            'recentUsers' => User::query()->latest()->limit(self::RECENT)
                ->get(['id', 'name', 'email', 'username', 'role', 'is_active', 'created_at']),
        ]);
    }
}
