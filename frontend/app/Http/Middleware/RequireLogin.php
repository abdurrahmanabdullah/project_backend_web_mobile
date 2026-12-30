<?php

namespace App\Http\Middleware;

use App\Services\CurrentUser;
use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class RequireLogin
{
    public function __construct(private readonly CurrentUser $user) {}

    public function handle(Request $request, Closure $next): Response
    {
        if (! $this->user->check()) {
            return redirect()->guest(route('login'));
        }

        $response = $next($request);
        // The back button must not show private pages after logging out
        $response->headers->set('Cache-Control', 'no-store, private');

        return $response;
    }
}
