<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\AdminStatusCreateService;

use Illuminate\Support\Facades\Auth;

class AdminStatusCreateController extends Controller
{

public function __construct(protected AdminStatusCreateService $adminStatusCreateService)
{
}

public function index()
{    return view('admin.create-status');
}

public function create(Request $request)
{    $params = [
        'name' => $request->input('name'),
    ];

      $status = $this->adminStatusCreateService->create(Auth::user()->id, $params);
    return redirect("/admin/statuses");
}

}