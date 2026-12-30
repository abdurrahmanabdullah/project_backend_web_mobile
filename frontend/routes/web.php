<?php

use App\Http\Controllers\AuthController;
use App\Http\Controllers\DashboardController;
use App\Http\Controllers\LateApplicationController;
use App\Http\Controllers\ModuleController;
use App\Http\Controllers\ProfileController;
use App\Http\Controllers\SettingController;
use Illuminate\Support\Facades\Route;

Route::get('/', [DashboardController::class, 'home'])->name('home');

Route::controller(AuthController::class)->group(function () {
    Route::view('login', 'auth.login')->name('login');
    Route::post('login', 'login');
    Route::view('register', 'auth.register')->name('register');
    Route::post('register', 'register');
    Route::view('forgot-password', 'auth.forgot-password')->name('password.request');
    Route::post('forgot-password', 'forgotPassword');
    // The links in the emails open these two
    Route::view('reset-password', 'auth.reset-password')->name('password.reset');
    Route::post('reset-password', 'resetPassword');
    Route::view('verify-email', 'auth.verify-email')->name('verify-email');
    Route::post('verify-email', 'verifyEmail');
    Route::post('logout', 'logout')->name('logout');
});

Route::middleware('login')->group(function () {
    Route::get('profile', [ProfileController::class, 'show'])->name('profile');
    Route::put('profile', [ProfileController::class, 'update']);
    Route::put('profile/password', [ProfileController::class, 'changePassword'])->name('profile.password');

    Route::prefix('admin')->middleware('role:admin')->group(function () {
        Route::get('dashboard', [DashboardController::class, 'admin'])->name('admin.dashboard');
        Route::get('settings', [SettingController::class, 'show'])->name('settings');
        Route::put('settings', [SettingController::class, 'update']);
    });

    Route::prefix('user')->middleware('role:user')->group(function () {
        Route::get('dashboard', [DashboardController::class, 'user'])->name('user.dashboard');
        Route::get('apply-late', [LateApplicationController::class, 'create'])->name('apply-late');
        Route::post('apply-late', [LateApplicationController::class, 'store']);
    });

    // Every list and form in config/modules.php
    foreach (config('modules') as $area => $modules) {
        Route::prefix("$area/{module}")->middleware("role:$area")->name("$area.modules.")
            ->controller(ModuleController::class)->whereIn('module', array_keys($modules))->group(function () {
                Route::get('/', 'index')->name('index');
                Route::get('create', 'create')->name('create');
                Route::post('/', 'store')->name('store');
                Route::get('{id}/edit', 'edit')->name('edit')->whereUuid('id');
                Route::put('{id}', 'update')->name('update')->whereUuid('id');
                Route::delete('{id}', 'destroy')->name('destroy')->whereUuid('id');
            });
    }
});
