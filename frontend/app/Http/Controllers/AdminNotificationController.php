<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\AdminNotificationService;

use Illuminate\Support\Facades\Auth;

class AdminNotificationController extends Controller
{

public function __construct(protected AdminNotificationService $adminNotificationService)
{
}

public function index(Request $request)
{    $params = [
        'page' => $request->input('page'),
        'limit' => $request->input('limit'),
    ];

      $notifications = $this->adminNotificationService->index(Auth::user()->id, $params);
    return view('admin.admin-notifications', [
          'notifications' => $notifications
      ]);
}

}