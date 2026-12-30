<?php

namespace App\Http\Controllers;

use App\Http\Requests\Auth\LoginRequest;
use App\Http\Requests\Auth\RegisterRequest;
use App\Http\Requests\Auth\ResetPasswordRequest;
use App\Services\AuthService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class AuthController extends Controller
{
    public function __construct(private readonly AuthService $auth) {}

    /**
     * The first account ever created becomes the admin.
     *
     * @unauthenticated
     */
    public function register(RegisterRequest $request): JsonResponse
    {
        $user = $this->auth->register(...$request->validated());

        return response()->json([
            'message' => $user->email_verified
                ? 'Registration successful'
                : 'Registration successful. Please verify your email.',
        ], 201);
    }

    /**
     * @unauthenticated
     */
    public function login(LoginRequest $request): JsonResponse
    {
        $user = $this->auth->attempt(...$request->validated());

        return response()->json([
            'user' => $user->only(['id', 'email', 'name', 'role', 'image']),
            'tokens' => $this->auth->issueTokens($user),
        ]);
    }

    /**
     * Swaps a refresh token for a new pair. The old pair stops working.
     *
     * @unauthenticated
     */
    public function refresh(Request $request): JsonResponse
    {
        $data = $request->validate(['refresh_token' => ['required', 'string']]);

        return response()->json($this->auth->refresh($data['refresh_token']));
    }

    public function logout(Request $request): JsonResponse
    {
        $this->auth->logout($request->user());

        return response()->json(['message' => 'Logged out successfully']);
    }

    /**
     * Gives the same answer whether or not the email is registered.
     *
     * @unauthenticated
     */
    public function forgotPassword(Request $request): JsonResponse
    {
        $data = $request->validate(['email' => ['required', 'email']]);
        $this->auth->sendResetLink($data['email']);

        return response()->json([
            'message' => 'If your email is registered, you will receive reset instructions.',
        ]);
    }

    /**
     * @unauthenticated
     */
    public function resetPassword(ResetPasswordRequest $request): JsonResponse
    {
        $this->auth->resetPassword($request->validated());

        return response()->json(['message' => 'Password has been reset successfully']);
    }

    /**
     * @unauthenticated
     */
    public function verifyEmail(Request $request): JsonResponse
    {
        $data = $request->validate(['id' => ['required', 'uuid'], 'token' => ['required', 'string']]);
        $this->auth->verifyEmail($data['id'], $data['token']);

        return response()->json(['message' => 'Email verified successfully']);
    }
}
