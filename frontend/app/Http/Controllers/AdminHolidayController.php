<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\AdminHolidayService;

use Illuminate\Support\Facades\Auth;

class AdminHolidayController extends Controller
{

public function __construct(protected AdminHolidayService $adminHolidayService)
{
}

public function index(Request $request)
{    $params = [
        'page' => $request->input('page'),
        'limit' => $request->input('limit'),
    ];

      $holidays = $this->adminHolidayService->index(Auth::user()->id, $params);
    return view('admin.holiday', [
          'holidays' => $holidays
      ]);
}

public function delete(Request $request, string $id)
{      $holiday = $this->adminHolidayService->delete(Auth::user()->id, $id);
    return redirect("/admin/holidays")->with('success', 'Deleted successfully');
}

}