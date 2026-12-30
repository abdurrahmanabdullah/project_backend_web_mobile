<?php

use App\Http\Controllers\Admin;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\ProfileController;
use App\Http\Controllers\TargetController;
use App\Http\Controllers\User;
use Illuminate\Support\Facades\Route;

/*
| Every path here starts with /api. The website and the mobile app share them.
| "access" tokens call the API; "refresh" tokens can only get new tokens.
*/

// Public
Route::prefix('auth')->controller(AuthController::class)->middleware('throttle:auth')->group(function () {
    Route::post('register', 'register');
    Route::post('login', 'login');
    Route::post('refresh-token', 'refresh');
    Route::post('forgot-password', 'forgotPassword');
    Route::post('reset-password', 'resetPassword');
    Route::post('verify-email', 'verifyEmail');
});

// Any logged-in user
Route::middleware(['auth:sanctum', 'abilities:access'])->group(function () {
    Route::get('auth/me', [ProfileController::class, 'show']);
    Route::get('auth/profile', [ProfileController::class, 'show']);
    Route::post('auth/logout', [AuthController::class, 'logout']);

    Route::controller(ProfileController::class)->group(function () {
        Route::get('user/profile', 'show');
        Route::post('user/profile', 'update');
        Route::get('users/me', 'show');
        Route::put('users/me', 'update');
        Route::put('users/me/password', 'changePassword');
        Route::put('users/deactivate', 'deactivate');
    });

    Route::get('targets', [TargetController::class, 'index']);
    Route::post('targets', [TargetController::class, 'store']);

    // Employee: only ever returns the caller's own records
    Route::prefix('user')->group(function () {
        Route::get('dashboard', User\DashboardController::class);
        Route::get('attendances', User\AttendanceController::class);
        Route::get('notifications', User\NotificationController::class);
        Route::get('late-applications', [User\LateApplicationController::class, 'index']);
        Route::post('apply-late', [User\LateApplicationController::class, 'store']);
    });
});

// Admin only
Route::middleware(['auth:sanctum', 'abilities:access', 'admin'])->group(function () {
    Route::prefix('admin')->group(function () {
        Route::get('dashboard', Admin\DashboardController::class);
        Route::get('settings', [Admin\SettingController::class, 'show']);
        Route::post('settings', [Admin\SettingController::class, 'update']);

        // Modules with a list, a create form and an edit form
        $forms = [
            'departments' => Admin\DepartmentController::class,
            'designations' => Admin\DesignationController::class,
            'holidays' => Admin\HolidayController::class,
            'statuses' => Admin\StatusController::class,
            'work-schedules' => Admin\WorkScheduleController::class,
        ];
        foreach ($forms as $path => $controller) {
            Route::get($path, [$controller, 'index']);
            Route::get("$path/create", [$controller, 'create']);
            Route::post("$path/create", [$controller, 'store']);
            Route::get("$path/edit/{id}", [$controller, 'edit']);
            Route::put("$path/edit/{id}", [$controller, 'update']);
            Route::delete("$path/{id}", [$controller, 'destroy']);
        }
        // The mobile app creates designations at this address
        Route::post('designations', [Admin\DesignationController::class, 'store']);

        // Modules that are only listed and deleted
        $lists = [
            'attendances' => Admin\AttendanceController::class,
            'late-applications' => Admin\LateApplicationController::class,
            'notifications' => Admin\NotificationController::class,
            'users' => Admin\UserController::class,
        ];
        foreach ($lists as $path => $controller) {
            Route::get($path, [$controller, 'index']);
            Route::delete("$path/{id}", [$controller, 'destroy']);
        }
    });

    Route::controller(Admin\UserController::class)->prefix('users')->group(function () {
        Route::get('{id}', 'show');
        Route::put('{id}', 'update');
        Route::delete('{id}', 'destroy');
    });
});
