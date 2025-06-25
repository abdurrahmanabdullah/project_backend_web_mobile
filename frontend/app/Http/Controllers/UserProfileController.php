<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\UserProfileService;

use Illuminate\Support\Facades\Auth;

class UserProfileController extends Controller
{

public function __construct(protected UserProfileService $userProfileService)
{
}

public function index()
{      $profile = $this->userProfileService->index(Auth::user()->id);
    return view('user.user-profile', [
          'profile' => $profile
      ]);
}

public function updateProfile(Request $request)
{    $params = [
        'name' => $request->input('name'),
        'email' => $request->input('email'),
        'phone' => $request->input('phone'),
        'image' => $request->input('image'),
    ];

      $profile = $this->userProfileService->updateProfile(Auth::user()->id, $params);
    return redirect("/user/profile");
}

}