<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\UserNotificationService;

use Illuminate\Support\Facades\Auth;

class UserNotificationController extends Controller
{

public function __construct(protected UserNotificationService $userNotificationService)
{
}

public function index(Request $request)
{    $params = [
        'page' => $request->input('page'),
        'limit' => $request->input('limit'),
    ];

      $notifications = $this->userNotificationService->index(Auth::user()->id, $params);
    return view('user.user-notifications', [
          'notifications' => $notifications
      ]);
}

}