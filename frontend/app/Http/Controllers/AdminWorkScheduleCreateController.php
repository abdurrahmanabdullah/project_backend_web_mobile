<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\AdminWorkScheduleCreateService;

use Illuminate\Support\Facades\Auth;

class AdminWorkScheduleCreateController extends Controller
{

public function __construct(protected AdminWorkScheduleCreateService $adminWorkScheduleCreateService)
{
}

public function index()
{    return view('admin.create-work-schedule');
}

public function create(Request $request)
{    $params = [
        'name' => $request->input('name'),
        'start_time' => $request->input('start_time'),
        'end_time' => $request->input('end_time'),
        'break_duration_minutes' => $request->input('break_duration_minutes'),
    ];

      $workSchedule = $this->adminWorkScheduleCreateService->create(Auth::user()->id, $params);
    return redirect("/admin/work-schedules");
}

}