<?php

namespace App\Services;

use App\Services\Service;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Collection;

use App\Models\Setting;

class AdminSettingsService
{

public function index(string $userId)
{
$query = Setting::query()
    ->select(['id', 'site_name', 'site_description', 'site_logo', 'site_favicon', 'contact_email', 'contact_phone']);
$settings = $query->firstOrFail();

   return     $settings;
}

public function store(string $userId, array $params)
{
$query = Setting::query()
    ->select(['id']);
$existingSettings = $query->firstOrFail();

$settings = Setting::create([
            'site_name' => $params['site_name'],
        'site_description' => $params['site_description'],
        'site_logo' => $params['site_logo'],
        'site_favicon' => $params['site_favicon'],
        'contact_email' => $params['contact_email'],
        'contact_phone' => $params['contact_phone']
        ]);

   return     $settings;
}

}