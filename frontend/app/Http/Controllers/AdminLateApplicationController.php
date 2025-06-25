<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\AdminLateApplicationService;

use Illuminate\Support\Facades\Auth;

class AdminLateApplicationController extends Controller
{

public function __construct(protected AdminLateApplicationService $adminLateApplicationService)
{
}

public function index(Request $request)
{    $params = [
        'page' => $request->input('page'),
        'limit' => $request->input('limit'),
    ];

      $lateApplications = $this->adminLateApplicationService->index(Auth::user()->id, $params);
    return view('admin.late-application', [
          'lateApplications' => $lateApplications
      ]);
}

}