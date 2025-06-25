<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\AdminUserService;

use Illuminate\Support\Facades\Auth;

class AdminUserController extends Controller
{

public function __construct(protected AdminUserService $adminUserService)
{
}

public function index(Request $request)
{    $params = [
        'page' => $request->input('page'),
        'limit' => $request->input('limit'),
        'search' => $request->input('search'),
    ];

      $users = $this->adminUserService->index(Auth::user()->id, $params);
    return view('admin.user', [
          'users' => $users
      ]);
}

}