<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\UserDashboardService;

use Illuminate\Support\Facades\Auth;

class UserDashboardController extends Controller
{

public function __construct(protected UserDashboardService $userDashboardService)
{
}

public function index()
{      [
        $myAttendanceCount,
        $myRecentAttendances
    ]
 = $this->userDashboardService->index(Auth::user()->id);
    return view('user.user-dashboard', [
          'myAttendanceCount' => $myAttendanceCount,
        'myRecentAttendances' => $myRecentAttendances
      ]);
}

}