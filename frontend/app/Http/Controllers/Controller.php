<?php

namespace App\Http\Controllers;

use App\Services\ApiClient;
use App\Services\CurrentUser;

abstract class Controller
{
    public function __construct(
        protected readonly ApiClient $api,
        protected readonly CurrentUser $user,
    ) {}
}
