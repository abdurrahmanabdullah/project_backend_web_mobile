<?php

namespace App\Providers;

use Dedoc\Scramble\Scramble;
use Dedoc\Scramble\Support\Generator\OpenApi;
use Dedoc\Scramble\Support\Generator\SecurityScheme;
use Illuminate\Auth\Notifications\ResetPassword;
use Illuminate\Cache\RateLimiting\Limit;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Http\Request;
use Illuminate\Routing\Route;
use Illuminate\Support\Facades\RateLimiter;
use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
    public function register(): void
    {
        Scramble::ignoreDefaultRoutes();
    }

    public function boot(): void
    {
        // Fail in development when a query would load relations one row at a time
        Model::preventLazyLoading(! $this->app->isProduction());

        // Every website visitor reaches the API from the website's address, so also count per email
        RateLimiter::for('auth', fn (Request $request) => Limit::perMinute(10)
            ->by($request->ip().'|'.strtolower($request->string('email').$request->string('refresh_token'))));

        ResetPassword::createUrlUsing(fn ($user, string $token) => config('app.frontend_url').'/reset-password?'
            .http_build_query(['token' => $token, 'email' => $user->email]));

        // API docs, built from the routes and request classes. Only open when APP_ENV=local.
        Scramble::configure()
            ->routes(fn (Route $route) => str_starts_with($route->uri, 'api/')
                && ! in_array($route->uri, ['api/docs', 'api/openapi.json']))
            ->expose(ui: 'api/docs', document: 'api/openapi.json')
            ->withDocumentTransformers(fn (OpenApi $openApi) => $openApi->secure(SecurityScheme::http('bearer')));
    }
}
