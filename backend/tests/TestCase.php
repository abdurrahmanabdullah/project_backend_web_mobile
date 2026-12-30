<?php

namespace Tests;

use App\Models\User;
use App\Services\AuthService;
use Illuminate\Foundation\Testing\TestCase as BaseTestCase;

abstract class TestCase extends BaseTestCase
{
    /** Uses a real login token, as the website and the mobile app do. */
    protected function loginAs(User $user): static
    {
        $this->app['auth']->forgetGuards();

        return $this->withToken(app(AuthService::class)->issueTokens($user)['accessToken']);
    }

    protected function loginAsAdmin(): static
    {
        return $this->loginAs(User::factory()->admin()->create());
    }
}
