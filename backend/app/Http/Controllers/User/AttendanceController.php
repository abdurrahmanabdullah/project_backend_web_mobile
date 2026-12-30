<?php

namespace App\Http\Controllers\User;

use App\Http\Controllers\Controller;
use App\Http\Requests\ListRequest;
use App\Models\DailyAttendance;
use Illuminate\Http\JsonResponse;

class AttendanceController extends Controller
{
    public function __invoke(ListRequest $request): JsonResponse
    {
        $query = DailyAttendance::query()->whereBelongsTo($request->user())->latest('date');

        return $this->listing($request, $query, ['date', 'status'], limit: 100);
    }
}
