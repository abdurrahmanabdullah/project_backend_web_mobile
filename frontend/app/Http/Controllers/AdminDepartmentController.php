<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\AdminDepartmentService;

use Illuminate\Support\Facades\Auth;

class AdminDepartmentController extends Controller
{

public function __construct(protected AdminDepartmentService $adminDepartmentService)
{
}

public function index(Request $request)
{    $params = [
        'page' => $request->input('page'),
        'limit' => $request->input('limit'),
    ];

      $departments = $this->adminDepartmentService->index(Auth::user()->id, $params);
    return view('admin.department', [
          'departments' => $departments
      ]);
}

public function delete(Request $request, string $id)
{      $department = $this->adminDepartmentService->delete(Auth::user()->id, $id);
    return redirect("/admin/departments")->with('success', 'Deleted successfully');
}

}