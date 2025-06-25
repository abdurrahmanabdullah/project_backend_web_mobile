<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\AdminHolidayCreateService;

use Illuminate\Support\Facades\Auth;

class AdminHolidayCreateController extends Controller
{

public function __construct(protected AdminHolidayCreateService $adminHolidayCreateService)
{
}

public function index()
{    return view('admin.create-holiday');
}

public function create(Request $request)
{    $params = [
        'name' => $request->input('name'),
        'date' => $request->input('date'),
    ];

      $holiday = $this->adminHolidayCreateService->create(Auth::user()->id, $params);
    return redirect("/admin/holidays");
}

}