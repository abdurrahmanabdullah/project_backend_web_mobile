<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\UserLateApplicationService;

use Illuminate\Support\Facades\Auth;

class UserLateApplicationController extends Controller
{

public function __construct(protected UserLateApplicationService $userLateApplicationService)
{
}

public function index(Request $request)
{    $params = [
        'page' => $request->input('page'),
        'limit' => $request->input('limit'),
    ];

      $myApplications = $this->userLateApplicationService->index(Auth::user()->id, $params);
    return view('user.my-late-applications', [
          'myApplications' => $myApplications
      ]);
}

}