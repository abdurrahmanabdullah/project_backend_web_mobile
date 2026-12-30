<?php

namespace App\Http\Controllers;

use App\Services\ApiException;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;

class AuthController extends Controller
{
    public function login(Request $request): RedirectResponse
    {
        $this->user->login($this->api->post('auth/login', $request->validate([
            'email' => ['required', 'email'],
            'password' => ['required', 'string'],
        ])));

        return redirect()->intended(route('home'));
    }

    public function register(Request $request): RedirectResponse
    {
        $data = $request->validate([
            'name' => ['required', 'string', 'min:2'],
            'email' => ['required', 'email'],
            'password' => ['required', 'string', 'min:6', 'confirmed'],
        ]);

        return redirect()->route('login')->with('success', $this->api->post('auth/register', $data)['message']);
    }

    public function forgotPassword(Request $request): RedirectResponse
    {
        $data = $request->validate(['email' => ['required', 'email']]);

        return back()->with('success', $this->api->post('auth/forgot-password', $data)['message']);
    }

    public function resetPassword(Request $request): RedirectResponse
    {
        $data = $request->validate([
            'token' => ['required', 'string'],
            'email' => ['required', 'email'],
            'password' => ['required', 'string', 'min:6', 'confirmed'],
        ]);

        return redirect()->route('login')->with('success', $this->api->post('auth/reset-password', $data)['message']);
    }

    public function verifyEmail(Request $request): RedirectResponse
    {
        $data = $request->validate(['id' => ['required', 'string'], 'token' => ['required', 'string']]);

        return redirect()->route('login')->with('success', $this->api->post('auth/verify-email', $data)['message']);
    }

    public function logout(): RedirectResponse
    {
        if ($this->user->check()) {
            try {
                $this->api->post('auth/logout');
            } catch (ApiException) {
                // Log out here even if the API is down or the token already ended
            }
        }
        $this->user->logout();

        return redirect()->route('login');
    }
}
