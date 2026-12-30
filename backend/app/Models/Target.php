<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Target extends Model
{
    protected $fillable = ['title', 'description', 'targetAmount', 'achievedAmount', 'startDate', 'endDate'];

    protected $attributes = ['achievedAmount' => 0];

    protected function casts(): array
    {
        return [
            'targetAmount' => 'decimal:2',
            'achievedAmount' => 'decimal:2',
            'startDate' => 'date:Y-m-d',
            'endDate' => 'date:Y-m-d',
        ];
    }
}
