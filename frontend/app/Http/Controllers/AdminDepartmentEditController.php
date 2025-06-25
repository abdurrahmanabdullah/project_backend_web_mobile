<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\AdminDepartmentEditService;

use Illuminate\Support\Facades\Auth;

class AdminDepartmentEditController extends Controller
{

public function __construct(protected AdminDepartmentEditService $adminDepartmentEditService)
{
}

public function index(Request $request, string $id)
{      $department = $this->adminDepartmentEditService->index(Auth::user()->id, $id);
    return view('admin.edit-department', [
          'department' => $department
      ]);
}

public function edit(Request $request, string $id)
{    $params = [
        'name' => $request->input('name'),
    ];

      $department = $this->adminDepartmentEditService->edit(Auth::user()->id, $id, $params);
    return redirect("/admin/departments");
}

}