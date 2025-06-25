<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\AdminHolidayEditService;

use Illuminate\Support\Facades\Auth;

class AdminHolidayEditController extends Controller
{

public function __construct(protected AdminHolidayEditService $adminHolidayEditService)
{
}

public function index(Request $request, string $id)
{      $holiday = $this->adminHolidayEditService->index(Auth::user()->id, $id);
    return view('admin.edit-holiday', [
          'holiday' => $holiday
      ]);
}

public function edit(Request $request, string $id)
{    $params = [
        'name' => $request->input('name'),
        'date' => $request->input('date'),
    ];

      $holiday = $this->adminHolidayEditService->edit(Auth::user()->id, $id, $params);
    return redirect("/admin/holidays");
}

}