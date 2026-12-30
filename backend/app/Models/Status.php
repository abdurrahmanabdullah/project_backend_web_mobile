<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Concerns\HasUuids;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

/** The state of a late application, such as Pending or Approved. */
class Status extends Model
{
    use HasUuids;

    /** Given to every new late application. */
    public const PENDING = 'Pending';

    protected $fillable = ['name'];

    public function lateApplications(): HasMany
    {
        return $this->hasMany(LateApplication::class);
    }
}
