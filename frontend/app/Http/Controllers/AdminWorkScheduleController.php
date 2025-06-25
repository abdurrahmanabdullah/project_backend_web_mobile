<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\AdminWorkScheduleService;

use Illuminate\Support\Facades\Auth;

class AdminWorkScheduleController extends Controller
{

public function __construct(protected AdminWorkScheduleService $adminWorkScheduleService)
{
}

public function index(Request $request)
{    $params = [
        'page' => $request->input('page'),
        'limit' => $request->input('limit'),
    ];

      $workSchedules = $this->adminWorkScheduleService->index(Auth::user()->id, $params);
    return view('admin.work-schedule', [
          'workSchedules' => $workSchedules
      ]);
}

public function delete(Request $request, string $id)
{      $workSchedule = $this->adminWorkScheduleService->delete(Auth::user()->id, $id);
    return redirect("/admin/work-schedules")->with('success', 'Deleted successfully');
}

}