<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\DashboardService;

use Illuminate\Support\Facades\Auth;

class DashboardController extends Controller
{

public function __construct(protected DashboardService $dashboardService)
{
}

public function index()
{      [
        $departmentCount,
        $userCount,
        $holidayCount,
        $recentAttendances,
        $recentUsers
    ]
 = $this->dashboardService->index(Auth::user()->id);
    return view('admin.dashboard', [
          'departmentCount' => $departmentCount,
        'userCount' => $userCount,
        'holidayCount' => $holidayCount,
        'recentAttendances' => $recentAttendances,
        'recentUsers' => $recentUsers
      ]);
}

}