<?php

namespace Tests;

use Illuminate\Foundation\Testing\TestCase as BaseTestCase;
use Illuminate\Support\Facades\Http;

abstract class TestCase extends BaseTestCase
{
    protected function setUp(): void
    {
        parent::setUp();
        Http::preventStrayRequests();
    }

    protected function loginAs(string $role): static
    {
        return $this->withSession([
            'user' => ['id' => '1', 'name' => 'Jane', 'role' => $role, 'image' => null],
            'tokens' => ['accessToken' => 'access', 'refresh_token' => 'refresh'],
        ]);
    }
}
