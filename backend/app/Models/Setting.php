<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Concerns\HasUuids;
use Illuminate\Database\Eloquent\Model;

/** The table holds one row: the site settings. */
class Setting extends Model
{
    use HasUuids;

    protected $fillable = [
        'site_name', 'site_description', 'site_logo', 'site_favicon', 'contact_email', 'contact_phone',
    ];

    public static function current(): self
    {
        return static::query()->oldest()->first()
            ?? static::query()->create(['site_name' => config('app.name')]);
    }
}
