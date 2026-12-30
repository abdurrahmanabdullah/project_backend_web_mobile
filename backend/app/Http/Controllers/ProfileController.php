<?php

namespace App\Http\Controllers;

use App\Http\Requests\ChangePasswordRequest;
use App\Http\Requests\ProfileRequest;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

/** The caller's own account. */
class ProfileController extends Controller
{
    public function show(Request $request): JsonResponse
    {
        return response()->json($request->user());
    }

    public function update(ProfileRequest $request): JsonResponse
    {
        $request->user()->update($request->validated());

        return response()->json($request->user());
    }

    /** Also logs out every other device. */
    public function changePassword(ChangePasswordRequest $request): JsonResponse
    {
        $user = $request->user();
        $user->update(['password' => $request->validated('newPassword')]);
        $user->tokens()->where('name', '!=', $user->currentAccessToken()->name)->delete();

        return response()->json(['message' => 'Password changed successfully']);
    }

    public function deactivate(Request $request): JsonResponse
    {
        $user = $request->user();
        $user->forceFill(['is_active' => false])->save();
        $user->tokens()->delete();

        return response()->json(['message' => 'Account deactivated']);
    }
}
