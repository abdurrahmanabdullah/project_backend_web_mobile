<?php

namespace App\Http\Controllers;

use Illuminate\Contracts\View\View;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;

class ProfileController extends Controller
{
    public function show(): View
    {
        return view('profile', ['profile' => $this->api->get('user/profile')]);
    }

    public function update(Request $request): RedirectResponse
    {
        $this->user->update($this->api->post('user/profile', $request->only(['name', 'email', 'phone', 'image'])));

        return back()->with('success', 'Profile saved.');
    }

    public function changePassword(Request $request): RedirectResponse
    {
        $data = $request->only(['currentPassword', 'newPassword', 'confirmPassword']);

        return back()->with('success', $this->api->put('users/me/password', $data)['message']);
    }
}
