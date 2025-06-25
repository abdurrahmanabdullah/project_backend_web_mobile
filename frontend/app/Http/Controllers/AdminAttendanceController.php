<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\AdminAttendanceService;

use Illuminate\Support\Facades\Auth;

class AdminAttendanceController extends Controller
{

public function __construct(protected AdminAttendanceService $adminAttendanceService)
{
}

public function index(Request $request)
{    $params = [
        'page' => $request->input('page'),
        'limit' => $request->input('limit'),
    ];

      $attendances = $this->adminAttendanceService->index(Auth::user()->id, $params);
    return view('admin.attendance', [
          'attendances' => $attendances
      ]);
}

public function delete(Request $request, string $id)
{      $attendance = $this->adminAttendanceService->delete(Auth::user()->id, $id);
    return redirect("/admin/attendances")->with('success', 'Deleted successfully');
}

}