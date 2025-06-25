<?php

use Illuminate\Support\Facades\Route;


// User Routes
Route::middleware(['auth', 'verified'])->group(function () {
    Route::get('/user/dashboard', [App\Http\Controllers\UserDashboardController::class, 'index'])->name('user.dashboard');
    Route::get('/user/notifications', [App\Http\Controllers\UserNotificationController::class, 'index'])->name('user.notifications');
    Route::get('/user/attendances', [App\Http\Controllers\UserAttendanceController::class, 'index'])->name('user.my_attendances');
    Route::get('/user/late-applications', [App\Http\Controllers\UserLateApplicationController::class, 'index'])->name('user.my_late_applications');
    Route::get('/user/apply-late', [App\Http\Controllers\UserApplyLateController::class, 'index'])->name('user.apply_late');
    Route::get('/user/profile', [App\Http\Controllers\UserProfileController::class, 'index'])->name('user.profile');
});

// Admin Routes
Route::middleware(['auth', 'verified', 'admin'])->group(function () {
    Route::get('/admin/dashboard', [App\Http\Controllers\DashboardController::class, 'index'])->name('admin.dashboard');
    Route::get('/admin/notifications', [App\Http\Controllers\AdminNotificationController::class, 'index'])->name('admin.notifications');
    Route::get('/admin/statuses', [App\Http\Controllers\AdminStatusController::class, 'index'])->name('admin.statuses');
    Route::get('/admin/statuses/create', [App\Http\Controllers\AdminStatusCreateController::class, 'index'])->name('admin.application_status_create');
    Route::get('/admin/statuses/edit/{id}', [App\Http\Controllers\AdminStatusEditController::class, 'index'])->name('admin.application_status_edit');
    Route::get('/admin/late-applications', [App\Http\Controllers\AdminLateApplicationController::class, 'index'])->name('admin.late_applications');
    Route::get('/admin/users', [App\Http\Controllers\AdminUserController::class, 'index'])->name('admin.users');
    Route::get('/admin/departments', [App\Http\Controllers\AdminDepartmentController::class, 'index'])->name('admin.departments');
    Route::get('/admin/departments/create', [App\Http\Controllers\AdminDepartmentCreateController::class, 'index'])->name('admin.departments_create');
    Route::get('/admin/departments/edit/{id}', [App\Http\Controllers\AdminDepartmentEditController::class, 'index'])->name('admin.departments_edit');
    Route::get('/admin/designations', [App\Http\Controllers\AdminDesignationController::class, 'index'])->name('admin.designations');
    Route::get('/admin/designations/create', [App\Http\Controllers\AdminDesignationCreateController::class, 'index'])->name('admin.designation_create');
    Route::get('/admin/designations/edit/{id}', [App\Http\Controllers\AdminDesignationEditController::class, 'index'])->name('admin.designation_edit');
    Route::get('/admin/work-schedules', [App\Http\Controllers\AdminWorkScheduleController::class, 'index'])->name('admin.work_schedules');
    Route::get('/admin/work-schedules/create', [App\Http\Controllers\AdminWorkScheduleCreateController::class, 'index'])->name('admin.work_schedules_create');
    Route::get('/admin/work-schedules/edit/{id}', [App\Http\Controllers\AdminWorkScheduleEditController::class, 'index'])->name('admin.work_schedules_edit');
    Route::get('/admin/holidays', [App\Http\Controllers\AdminHolidayController::class, 'index'])->name('admin.holidays');
    Route::get('/admin/holidays/create', [App\Http\Controllers\AdminHolidayCreateController::class, 'index'])->name('admin.holidays_create');
    Route::get('/admin/holidays/edit/{id}', [App\Http\Controllers\AdminHolidayEditController::class, 'index'])->name('admin.holidays_edit');
    Route::get('/admin/attendances', [App\Http\Controllers\AdminAttendanceController::class, 'index'])->name('admin.daily_attendances');
    Route::get('/admin/settings', [App\Http\Controllers\AdminSettingsController::class, 'index'])->name('admin.settings');
});

require __DIR__.'/auth.php';

require __DIR__.'/api.php';
