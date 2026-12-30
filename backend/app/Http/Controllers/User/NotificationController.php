<?php

namespace App\Http\Controllers\User;

use App\Http\Controllers\Controller;
use App\Http\Requests\ListRequest;
use App\Models\AppNotification;
use Illuminate\Http\JsonResponse;

class NotificationController extends Controller
{
    public function __invoke(ListRequest $request): JsonResponse
    {
        $query = AppNotification::query()->whereBelongsTo($request->user())
            ->with('lateApplication:id,date,reason')->latest();

        return $this->listing($request, $query, ['title', 'message', 'type'], limit: 100);
    }
}
