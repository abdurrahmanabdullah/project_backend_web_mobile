<?php

namespace App\Services;

use Illuminate\Http\Client\ConnectionException;
use Illuminate\Http\Client\Response;
use Illuminate\Pagination\LengthAwarePaginator;
use Illuminate\Support\Facades\Http;

/** The only place that talks to the backend. Failures become an ApiException. */
class ApiClient
{
    public function __construct(private readonly CurrentUser $user) {}

    public function get(string $path, array $query = []): array
    {
        return $this->send('GET', $path, ['query' => $query])->json();
    }

    /** A page of a list. The API puts the total in a header. */
    public function list(string $path, int $page, ?string $search, int $limit = 10): LengthAwarePaginator
    {
        $query = array_filter(['page' => $page, 'limit' => $limit, 'search' => $search], fn ($value) => filled($value));
        $response = $this->send('GET', $path, ['query' => $query]);

        return (new LengthAwarePaginator($response->json(), (int) $response->header('X-Total-Count'), $limit, $page))
            ->setPath(url()->current())
            ->appends(array_filter(['search' => $search]));
    }

    public function post(string $path, array $data = []): array
    {
        return $this->send('POST', $path, ['json' => $data])->json();
    }

    public function put(string $path, array $data): array
    {
        return $this->send('PUT', $path, ['json' => $data])->json();
    }

    public function delete(string $path): array
    {
        return $this->send('DELETE', $path)->json();
    }

    private function send(string $method, string $path, array $options = []): Response
    {
        $response = $this->request($method, $path, $options, $this->user->accessToken());

        // The access token lasts a day. Get a new one quietly, once.
        if ($response->unauthorized() && $this->user->refreshToken()) {
            $tokens = $this->request('POST', 'auth/refresh-token', ['json' => ['refresh_token' => $this->user->refreshToken()]]);
            if ($tokens->successful()) {
                $this->user->storeTokens($tokens->json());
                $response = $this->request($method, $path, $options, $this->user->accessToken());
            }
        }

        if ($response->failed() || ! is_array($response->json())) {
            throw new ApiException(
                $response->failed() ? $response->status() : 502,
                $response->json('message') ?: 'Something went wrong. Please try again.',
                $response->json('errors') ?? [],
            );
        }

        return $response;
    }

    private function request(string $method, string $path, array $options, ?string $token = null): Response
    {
        try {
            return Http::baseUrl(config('api.url'))->acceptJson()->timeout(config('api.timeout'))->connectTimeout(5)
                ->when($token, fn ($http) => $http->withToken($token))
                ->send($method, $path, $options);
        } catch (ConnectionException $e) {
            throw new ApiException(503, 'The server cannot be reached. Please try again in a moment.', previous: $e);
        }
    }
}
