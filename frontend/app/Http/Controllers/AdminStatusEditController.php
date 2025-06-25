<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\AdminStatusEditService;

use Illuminate\Support\Facades\Auth;

class AdminStatusEditController extends Controller
{

public function __construct(protected AdminStatusEditService $adminStatusEditService)
{
}

public function index(Request $request, string $id)
{      $status = $this->adminStatusEditService->index(Auth::user()->id, $id);
    return view('admin.edit-status', [
          'status' => $status
      ]);
}

public function edit(Request $request, string $id)
{    $params = [
        'name' => $request->input('name'),
    ];

      $status = $this->adminStatusEditService->edit(Auth::user()->id, $id, $params);
    return redirect("/admin/statuses");
}

}