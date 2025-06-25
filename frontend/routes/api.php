<?php

use Illuminate\Support\Facades\Route;


// User API Routes
Route::prefix('api')->middleware(['auth:sanctum', 'verified'])->group(function () {
    Route::post('/user/apply-late', [App\Http\Controllers\UserApplyLateController::class, 'create'])->name('api.user.apply-late.create');
    Route::post('/user/profile', [App\Http\Controllers\UserProfileController::class, 'updateProfile'])->name('api.user.profile.update_profile');
});

// Admin API Routes
Route::prefix('api')->middleware(['auth:sanctum', 'verified', 'admin'])->group(function () {
    Route::delete('/admin/statuses/{id}', [App\Http\Controllers\AdminStatusController::class, 'delete'])->name('api.admin.statuses.delete');
    Route::post('/admin/statuses/create', [App\Http\Controllers\AdminStatusCreateController::class, 'create'])->name('api.admin.statuses.create.create');
    Route::put('/admin/statuses/edit/{id}', [App\Http\Controllers\AdminStatusEditController::class, 'edit'])->name('api.admin.statuses.edit.edit');
    Route::delete('/admin/departments/{id}', [App\Http\Controllers\AdminDepartmentController::class, 'delete'])->name('api.admin.departments.delete');
    Route::post('/admin/departments/create', [App\Http\Controllers\AdminDepartmentCreateController::class, 'create'])->name('api.admin.departments.create.create');
    Route::put('/admin/departments/edit/{id}', [App\Http\Controllers\AdminDepartmentEditController::class, 'edit'])->name('api.admin.departments.edit.edit');
    Route::delete('/admin/designations/{id}', [App\Http\Controllers\AdminDesignationController::class, 'delete'])->name('api.admin.designations.delete');
    Route::post('/admin/designations', [App\Http\Controllers\AdminDesignationCreateController::class, 'create'])->name('api.admin.designations.create');
    Route::put('/admin/designations/edit/{id}', [App\Http\Controllers\AdminDesignationEditController::class, 'edit'])->name('api.admin.designations.edit.edit');
    Route::delete('/admin/work-schedules/{id}', [App\Http\Controllers\AdminWorkScheduleController::class, 'delete'])->name('api.admin.work-schedules.delete');
    Route::post('/admin/work-schedules/create', [App\Http\Controllers\AdminWorkScheduleCreateController::class, 'create'])->name('api.admin.work-schedules.create.create');
    Route::put('/admin/work-schedules/edit/{id}', [App\Http\Controllers\AdminWorkScheduleEditController::class, 'edit'])->name('api.admin.work-schedules.edit.edit');
    Route::delete('/admin/holidays/{id}', [App\Http\Controllers\AdminHolidayController::class, 'delete'])->name('api.admin.holidays.delete');
    Route::post('/admin/holidays/create', [App\Http\Controllers\AdminHolidayCreateController::class, 'create'])->name('api.admin.holidays.create.create');
    Route::put('/admin/holidays/edit/{id}', [App\Http\Controllers\AdminHolidayEditController::class, 'edit'])->name('api.admin.holidays.edit.edit');
    Route::delete('/admin/attendances/{id}', [App\Http\Controllers\AdminAttendanceController::class, 'delete'])->name('api.admin.attendances.delete');
    Route::post('/admin/settings', [App\Http\Controllers\AdminSettingsController::class, 'store'])->name('api.admin.settings.store');
});
