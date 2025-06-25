<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\AdminDesignationService;

use Illuminate\Support\Facades\Auth;

class AdminDesignationController extends Controller
{

public function __construct(protected AdminDesignationService $adminDesignationService)
{
}

public function index(Request $request)
{    $params = [
        'page' => $request->input('page'),
        'limit' => $request->input('limit'),
    ];

      $designations = $this->adminDesignationService->index(Auth::user()->id, $params);
    return view('admin.designation', [
          'designations' => $designations
      ]);
}

public function delete(Request $request, string $id)
{      $designation = $this->adminDesignationService->delete(Auth::user()->id, $id);
    return redirect("/admin/designations")->with('success', 'Deleted successfully');
}

}