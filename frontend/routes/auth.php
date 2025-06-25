<?php

use App\Http\Controllers\AuthController;
use Illuminate\Support\Facades\Route;

Route::middleware('guest')->group(function () {
    Route::get('register', [AuthController::class, 'showRegistrationForm'])
                ->name('register');

    Route::post('register', [AuthController::class, 'register']);

    Route::get('login', [AuthController::class, 'showLoginForm'])
                ->name('login');

    Route::post('login', [AuthController::class, 'login']);

    Route::get('forgot-password', [AuthController::class, 'showLinkRequestForm'])
                ->name('password.request');

    Route::post('forgot-password', [AuthController::class, 'sendResetLinkEmail'])
                ->name('password.email');

    Route::get('reset-password/{token}', [AuthController::class, 'showResetForm'])
                ->name('password.reset');

    Route::post('reset-password', [AuthController::class, 'resetPassword'])
                ->name('password.store');
});

Route::middleware('auth')->group(function () {
    Route::get('verify-email', [AuthController::class, 'showVerificationNotice'])
                ->name('verification.notice');

    Route::get('verify-email/{id}/{hash}', [AuthController::class, 'verifyEmail'])
                ->middleware(['signed', 'throttle:6,1'])
                ->name('verification.verify');

    Route::post('email/verification-notification', [AuthController::class, 'resendVerificationEmail'])
                ->middleware('throttle:6,1')
                ->name('verification.send');

    Route::post('logout', [AuthController::class, 'logout'])
                ->name('logout');
});