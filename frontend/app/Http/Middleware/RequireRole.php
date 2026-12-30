<?php

namespace App\Http\Middleware;

use App\Services\CurrentUser;
use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

/** Sends people to their own part of the site. The API checks the role again on every call. */
class RequireRole
{
    public function __construct(private readonly CurrentUser $user) {}

    public function handle(Request $request, Closure $next, string $role): Response
    {
        return $this->user->area() === $role ? $next($request) : redirect()->route('home');
    }
}
