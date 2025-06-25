<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\UserApplyLateService;

use Illuminate\Support\Facades\Auth;

class UserApplyLateController extends Controller
{

public function __construct(protected UserApplyLateService $userApplyLateService)
{
}

public function index()
{    return view('user.apply-late');
}

public function create(Request $request)
{    $params = [
        'date' => $request->input('date'),
        'reason' => $request->input('reason'),
    ];

      $application = $this->userApplyLateService->create(Auth::user()->id, $params);
    return redirect("/user/late-applications");
}

}