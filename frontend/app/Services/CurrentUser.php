<?php

namespace App\Services;

use Illuminate\Http\Request;

/** The logged-in person and their API tokens, kept in the session on the server. */
class CurrentUser
{
    public function __construct(private readonly Request $request) {}

    /** @param  array{user: array, tokens: array}  $login  The API's login answer */
    public function login(array $login): void
    {
        $this->request->session()->regenerate();
        $this->request->session()->put('user', $login['user']);
        $this->storeTokens($login['tokens']);
    }

    public function logout(): void
    {
        $this->request->session()->invalidate();
        $this->request->session()->regenerateToken();
    }

    public function check(): bool
    {
        return $this->accessToken() !== null;
    }

    public function get(string $key): mixed
    {
        return $this->request->session()->get("user.$key");
    }

    /** "admin" or "user": the part of the site this person uses. */
    public function area(): string
    {
        return $this->get('role') === 'admin' ? 'admin' : 'user';
    }

    /** Keeps the name and picture in the header right after a profile change. */
    public function update(array $profile): void
    {
        $this->request->session()->put('user', [
            ...$this->request->session()->get('user', []),
            ...array_intersect_key($profile, array_flip(['name', 'email', 'image'])),
        ]);
    }

    public function storeTokens(array $tokens): void
    {
        $this->request->session()->put('tokens', $tokens);
    }

    public function accessToken(): ?string
    {
        return $this->request->session()->get('tokens.accessToken');
    }

    public function refreshToken(): ?string
    {
        return $this->request->session()->get('tokens.refresh_token');
    }
}
