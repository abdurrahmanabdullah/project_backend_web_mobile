<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Casts\Attribute;
use Illuminate\Database\Eloquent\Concerns\HasUuids;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class AppNotification extends Model
{
    use HasUuids;

    protected $fillable = ['user_id', 'late_application_id', 'title', 'message', 'type', 'is_read'];

    /** The mobile app reads this as the text "true" or "false". */
    protected function isRead(): Attribute
    {
        return Attribute::get(fn ($value) => $value ? 'true' : 'false');
    }

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    public function lateApplication(): BelongsTo
    {
        return $this->belongsTo(LateApplication::class);
    }
}
