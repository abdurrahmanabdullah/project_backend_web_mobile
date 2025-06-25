<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\AdminDesignationCreateService;

use Illuminate\Support\Facades\Auth;

class AdminDesignationCreateController extends Controller
{

public function __construct(protected AdminDesignationCreateService $adminDesignationCreateService)
{
}

public function index()
{      $departments = $this->adminDesignationCreateService->index(Auth::user()->id);
    return view('admin.create-designation', [
          'departments' => $departments
      ]);
}

public function create(Request $request)
{    $params = [
        'name' => $request->input('name'),
        'department_id' => $request->input('department_id'),
    ];

      $designation = $this->adminDesignationCreateService->create(Auth::user()->id, $params);
    return redirect("/admin/designations");
}

}