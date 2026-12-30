<?php

namespace App\Http\Controllers\Admin;

use App\Models\DailyAttendance;

class AttendanceController extends CrudController
{
    protected string $model = DailyAttendance::class;

    protected string $label = 'attendance record';

    protected string $newestBy = 'date';

    protected array $searchable = ['user.name', 'date', 'status'];

    protected array $with = ['user:id,name,email'];
}
