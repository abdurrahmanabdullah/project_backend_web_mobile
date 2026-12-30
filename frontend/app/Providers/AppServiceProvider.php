<?php

namespace App\Providers;

use App\Services\CurrentUser;
use Illuminate\Pagination\Paginator;
use Illuminate\Support\Facades\View;
use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
    public function boot(): void
    {
        Paginator::defaultView('components.pagination');
        View::composer('components.layout', fn ($view) => $view->with('user', app(CurrentUser::class)));
    }
}
