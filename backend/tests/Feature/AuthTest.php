<?php

namespace Tests\Feature;

use App\Models\User;
use App\Notifications\VerifyEmailAddress;
use App\Services\AuthService;
use Illuminate\Auth\Notifications\ResetPassword;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Notification;
use Tests\TestCase;

class AuthTest extends TestCase
{
    use RefreshDatabase;

    private array $form = ['name' => 'Admin Person', 'email' => 'admin@example.com', 'password' => 'Admin@017'];

    public function test_the_first_account_is_the_admin_and_the_next_is_a_user(): void
    {
        $this->postJson('/api/auth/register', $this->form)->assertCreated()
            ->assertExactJson(['message' => 'Registration successful']);
        $this->postJson('/api/auth/register', [...$this->form, 'email' => 'two@example.com'])->assertCreated();

        $this->postJson('/api/auth/login', ['email' => 'admin@example.com', 'password' => 'Admin@017'])->assertOk()
            ->assertJsonPath('user.role', 'admin')
            ->assertJsonStructure(['user' => ['id', 'email', 'name', 'role', 'image'], 'tokens' => ['accessToken', 'refresh_token']]);
        $this->postJson('/api/auth/login', ['email' => 'two@example.com', 'password' => 'Admin@017'])
            ->assertJsonPath('user.role', 'user');
        $this->assertSame(['admin-person', 'admin-person1'], User::query()->orderBy('username')->pluck('username')->all());
    }

    public function test_a_used_email_is_refused(): void
    {
        $this->postJson('/api/auth/register', $this->form)->assertCreated();
        $this->postJson('/api/auth/register', $this->form)->assertUnprocessable()
            ->assertJsonPath('message', 'Email already exists');
    }

    public function test_wrong_passwords_and_inactive_users_cannot_log_in(): void
    {
        $user = User::factory()->create();
        $this->postJson('/api/auth/login', ['email' => $user->email, 'password' => 'wrong'])->assertUnauthorized();

        $user->forceFill(['is_active' => false])->save();
        $this->postJson('/api/auth/login', ['email' => $user->email, 'password' => 'password'])->assertUnauthorized();
    }

    public function test_login_attempts_are_limited(): void
    {
        foreach (range(1, 10) as $i) {
            $this->postJson('/api/auth/login', ['email' => 'a@example.com', 'password' => 'x'])->assertUnauthorized();
        }
        $this->postJson('/api/auth/login', ['email' => 'a@example.com', 'password' => 'x'])->assertTooManyRequests();
    }

    public function test_a_refresh_token_works_once_and_cannot_call_the_api(): void
    {
        $tokens = app(AuthService::class)->issueTokens(User::factory()->create());

        $this->withToken($tokens['refresh_token'])->getJson('/api/auth/me')->assertForbidden();
        $this->flushHeaders();
        $this->postJson('/api/auth/refresh-token', ['refresh_token' => $tokens['accessToken']])->assertUnauthorized();
        $new = $this->postJson('/api/auth/refresh-token', ['refresh_token' => $tokens['refresh_token']])->assertOk()->json();
        $this->postJson('/api/auth/refresh-token', ['refresh_token' => $tokens['refresh_token']])->assertUnauthorized();

        $this->app['auth']->forgetGuards();
        $this->withToken($tokens['accessToken'])->getJson('/api/auth/me')->assertUnauthorized();
        $this->app['auth']->forgetGuards();
        $this->withToken($new['accessToken'])->getJson('/api/auth/me')->assertOk()
            ->assertJsonMissingPath('password')->assertJsonMissingPath('email_verification_token');
    }

    public function test_logout_ends_the_session(): void
    {
        $tokens = app(AuthService::class)->issueTokens(User::factory()->create());
        $this->withToken($tokens['accessToken'])->postJson('/api/auth/logout')->assertOk();

        $this->app['auth']->forgetGuards();
        $this->getJson('/api/auth/me')->assertUnauthorized();
        $this->postJson('/api/auth/refresh-token', ['refresh_token' => $tokens['refresh_token']])->assertUnauthorized();
    }

    public function test_a_password_can_be_reset_by_email(): void
    {
        Notification::fake();
        $user = User::factory()->create();
        $this->postJson('/api/auth/forgot-password', ['email' => 'nobody@example.com'])->assertOk();
        $this->postJson('/api/auth/forgot-password', ['email' => $user->email])->assertOk();

        $token = null;
        Notification::assertSentTo($user, ResetPassword::class, function ($mail) use ($user, &$token) {
            $token = $mail->token;

            return str_starts_with($mail->toMail($user)->actionUrl, config('app.frontend_url').'/reset-password?token=');
        });
        Notification::assertCount(1);

        $reset = ['email' => $user->email, 'password' => 'new-password'];
        $this->postJson('/api/auth/reset-password', [...$reset, 'token' => 'wrong'])->assertUnauthorized();
        $this->postJson('/api/auth/reset-password', [...$reset, 'token' => $token])->assertOk();
        $this->postJson('/api/auth/login', $reset)->assertOk();
    }

    public function test_accounts_must_be_verified_when_that_is_switched_on(): void
    {
        Notification::fake();
        config(['auth.verify_email' => true]);
        $this->postJson('/api/auth/register', $this->form)->assertCreated();
        $login = ['email' => $this->form['email'], 'password' => $this->form['password']];
        $this->postJson('/api/auth/login', $login)->assertUnauthorized();

        $user = User::query()->sole();
        $query = [];
        Notification::assertSentTo($user, VerifyEmailAddress::class, function ($mail) use ($user, &$query) {
            parse_str(parse_url($mail->toMail($user)->actionUrl, PHP_URL_QUERY), $query);

            return true;
        });
        $this->postJson('/api/auth/verify-email', [...$query, 'token' => 'wrong'])->assertUnauthorized();
        $this->postJson('/api/auth/verify-email', $query)->assertOk();
        $this->postJson('/api/auth/login', $login)->assertOk();
    }

    public function test_errors_are_json_even_without_an_accept_header(): void
    {
        $this->post('/api/auth/login', [])->assertUnprocessable()->assertJsonStructure(['message', 'errors']);
        $this->get('/api/admin/users')->assertUnauthorized()->assertJsonStructure(['message']);
    }
}
