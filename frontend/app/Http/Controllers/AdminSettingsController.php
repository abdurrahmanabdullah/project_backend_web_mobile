<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Services\AdminSettingsService;

use Illuminate\Support\Facades\Auth;

class AdminSettingsController extends Controller
{

public function __construct(protected AdminSettingsService $adminSettingsService)
{
}

public function index()
{      $settings = $this->adminSettingsService->index(Auth::user()->id);
    return view('admin.admin-settings', [
          'settings' => $settings
      ]);
}

public function store(Request $request)
{    $params = [
        'site_name' => $request->input('site_name'),
        'site_description' => $request->input('site_description'),
        'site_logo' => $request->input('site_logo'),
        'site_favicon' => $request->input('site_favicon'),
        'contact_email' => $request->input('contact_email'),
        'contact_phone' => $request->input('contact_phone'),
    ];

      $settings = $this->adminSettingsService->store(Auth::user()->id, $params);
    return redirect("/admin/settings");
}

}