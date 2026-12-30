<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Concerns\HasUuids;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\SoftDeletes;

class WorkSchedule extends Model
{
    use HasUuids, SoftDeletes;

    protected $fillable = ['name', 'start_time', 'end_time', 'break_duration_minutes'];

    protected function casts(): array
    {
        // The mobile app reads this as text
        return ['break_duration_minutes' => 'string'];
    }

    public function users(): HasMany
    {
        return $this->hasMany(User::class);
    }
}
