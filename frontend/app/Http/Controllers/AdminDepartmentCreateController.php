<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\AdminDepartmentCreateService;

use Illuminate\Support\Facades\Auth;

class AdminDepartmentCreateController extends Controller
{

public function __construct(protected AdminDepartmentCreateService $adminDepartmentCreateService)
{
}

public function index()
{    return view('admin.create-department');
}

public function create(Request $request)
{    $params = [
        'name' => $request->input('name'),
    ];

      $department = $this->adminDepartmentCreateService->create(Auth::user()->id, $params);
    return redirect("/admin/departments");
}

}