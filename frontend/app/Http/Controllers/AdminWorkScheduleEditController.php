<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\AdminWorkScheduleEditService;

use Illuminate\Support\Facades\Auth;

class AdminWorkScheduleEditController extends Controller
{

public function __construct(protected AdminWorkScheduleEditService $adminWorkScheduleEditService)
{
}

public function index(Request $request, string $id)
{      $workSchedule = $this->adminWorkScheduleEditService->index(Auth::user()->id, $id);
    return view('admin.edit-work-schedule', [
          'workSchedule' => $workSchedule
      ]);
}

public function edit(Request $request, string $id)
{    $params = [
        'name' => $request->input('name'),
        'start_time' => $request->input('start_time'),
        'end_time' => $request->input('end_time'),
        'break_duration_minutes' => $request->input('break_duration_minutes'),
    ];

      $workSchedule = $this->adminWorkScheduleEditService->edit(Auth::user()->id, $id, $params);
    return redirect("/admin/work-schedules");
}

}