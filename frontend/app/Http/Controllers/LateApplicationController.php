<?php

namespace App\Http\Controllers;

use Illuminate\Contracts\View\View;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;

class LateApplicationController extends Controller
{
    public function create(): View
    {
        return view('apply-late');
    }

    public function store(Request $request): RedirectResponse
    {
        $this->api->post('user/apply-late', $request->only(['date', 'reason']));

        return redirect()->route('user.modules.index', 'late-applications')->with('success', 'Your application was sent.');
    }
}
