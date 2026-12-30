<?php

namespace App\Services;

use App\Enums\Role;
use App\Models\AppNotification;
use App\Models\LateApplication;
use App\Models\Status;
use App\Models\User;
use Illuminate\Support\Facades\DB;

class LateApplicationService
{
    /** Saves the application as pending, and notifies the employee and every admin. */
    public function apply(User $user, string $date, string $reason): LateApplication
    {
        return DB::transaction(function () use ($user, $date, $reason) {
            $application = LateApplication::query()->create([
                'user_id' => $user->id,
                'date' => $date,
                'reason' => $reason,
                'status_id' => Status::query()->firstOrCreate(['name' => Status::PENDING])->id,
            ]);

            $this->notify($user->id, $application, "Your late application for $date was sent.");
            User::query()->where('role', Role::Admin)->whereKeyNot($user->id)->pluck('id')
                ->each(fn (string $id) => $this->notify($id, $application, "$user->name applied for being late on $date."));

            return $application->load('status:id,name');
        });
    }

    private function notify(string $userId, LateApplication $application, string $message): void
    {
        AppNotification::query()->create([
            'user_id' => $userId,
            'late_application_id' => $application->id,
            'title' => 'Late application',
            'message' => $message,
            'type' => 'late_application',
        ]);
    }
}
