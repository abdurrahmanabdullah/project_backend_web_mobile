<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Concerns\HasUuids;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

class Holiday extends Model
{
    use HasUuids, SoftDeletes;

    protected $fillable = ['name', 'date'];

    protected function casts(): array
    {
        return ['date' => 'date:Y-m-d'];
    }
}
