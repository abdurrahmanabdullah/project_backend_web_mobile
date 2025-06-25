<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\UserAttendanceService;

use Illuminate\Support\Facades\Auth;

class UserAttendanceController extends Controller
{

public function __construct(protected UserAttendanceService $userAttendanceService)
{
}

public function index(Request $request)
{    $params = [
        'page' => $request->input('page'),
        'limit' => $request->input('limit'),
    ];

      $myAttendances = $this->userAttendanceService->index(Auth::user()->id, $params);
    return view('user.my-attendances', [
          'myAttendances' => $myAttendances
      ]);
}

}