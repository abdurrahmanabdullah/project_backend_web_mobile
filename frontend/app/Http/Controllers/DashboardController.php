<?php

namespace App\Http\Controllers;

use Illuminate\Contracts\View\View;
use Illuminate\Http\RedirectResponse;

class DashboardController extends Controller
{
    public function home(): RedirectResponse
    {
        return redirect()->route($this->user->check() ? $this->user->area().'.dashboard' : 'login');
    }

    public function admin(): View
    {
        return view('dashboard.admin', $this->api->get('admin/dashboard'));
    }

    public function user(): View
    {
        return view('dashboard.user', $this->api->get('user/dashboard'));
    }
}
