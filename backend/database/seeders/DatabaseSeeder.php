<?php

namespace Database\Seeders;

use App\Models\Setting;
use App\Models\Status;
use Illuminate\Database\Seeder;

/** Data the app needs to start. Safe to run more than once. */
class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        foreach ([Status::PENDING, 'Approved', 'Rejected'] as $name) {
            Status::query()->firstOrCreate(['name' => $name]);
        }

        Setting::current();
    }
}
