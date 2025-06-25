<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\AdminDesignationEditService;

use Illuminate\Support\Facades\Auth;

class AdminDesignationEditController extends Controller
{

public function __construct(protected AdminDesignationEditService $adminDesignationEditService)
{
}

public function index(Request $request, string $id)
{      [
        $designation,
        $departments
    ]
 = $this->adminDesignationEditService->index(Auth::user()->id, $id);
    return view('admin.edit-designation', [
          'departments' => $departments,
        'designation' => $designation
      ]);
}

public function edit(Request $request, string $id)
{    $params = [
        'name' => $request->input('name'),
        'department_id' => $request->input('department_id'),
    ];

      $designation = $this->adminDesignationEditService->edit(Auth::user()->id, $id, $params);
    return redirect("/admin/designations");
}

}