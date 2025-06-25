<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\AdminStatusService;

use Illuminate\Support\Facades\Auth;

class AdminStatusController extends Controller
{

public function __construct(protected AdminStatusService $adminStatusService)
{
}

public function index(Request $request)
{    $params = [
        'page' => $request->input('page'),
        'limit' => $request->input('limit'),
    ];

      $statuses = $this->adminStatusService->index(Auth::user()->id, $params);
    return view('admin.status', [
          'statuses' => $statuses
      ]);
}

public function delete(Request $request, string $id)
{      $status = $this->adminStatusService->delete(Auth::user()->id, $id);
    return redirect("/admin/statuses")->with('success', 'Deleted successfully');
}

}