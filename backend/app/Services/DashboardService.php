<?php

namespace App\Services;

use App\Models\DailyAttendance;
use App\Models\LateApplication;
use App\Models\User;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Collection;

/** Numbers for the dashboards: of everyone, or of one employee. */
class DashboardService
{
    /** @return array{total: int, present: int, late: int, absent: int} */
    public function attendances(?User $user = null): array
    {
        $counts = $this->of(DailyAttendance::query(), $user)
            ->toBase()->selectRaw('status as name, count(*) as total')->groupBy('status')->pluck('total', 'name')->all();

        return $this->tally($counts, ['present', 'late', 'absent']);
    }

    /** @return array{total: int, approved: int, pending: int, rejected: int, cancelled: int} */
    public function applications(?User $user = null): array
    {
        $counts = $this->of(LateApplication::query(), $user)
            ->leftJoin('statuses', 'statuses.id', '=', 'late_applications.status_id')
            ->toBase()->selectRaw('statuses.name as name, count(*) as total')->groupBy('statuses.name')->pluck('total', 'name')->all();

        return $this->tally($counts, ['approved', 'pending', 'rejected', 'cancelled']);
    }

    /** @return Collection<int, LateApplication> */
    public function recentApplications(?User $user = null): Collection
    {
        return $this->of(LateApplication::query(), $user)
            ->with(['user:id,name', 'status:id,name'])->latest()->limit(5)->get();
    }

    private function of(Builder $query, ?User $user): Builder
    {
        return $user ? $query->whereBelongsTo($user) : $query;
    }

    /** Statuses are typed by people, so "Present" and "present" count as one. */
    private function tally(array $counts, array $names): array
    {
        $tally = ['total' => array_sum($counts), ...array_fill_keys($names, 0)];
        foreach ($counts as $name => $count) {
            if (in_array($name = strtolower($name), $names, true)) {
                $tally[$name] += $count;
            }
        }

        return $tally;
    }
}
