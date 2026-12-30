<?php

namespace App\Services;

use App\Enums\Role;
use App\Models\User;
use App\Notifications\VerifyEmailAddress;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Password;
use Illuminate\Support\Str;
use Laravel\Sanctum\PersonalAccessToken;
use Throwable;

class AuthService
{
    public function register(string $name, string $email, string $password): User
    {
        $verified = ! config('auth.verify_email');
        $token = Str::random(40);
        $names = explode(' ', $name, 2);

        $user = new User([
            'name' => $name,
            'first_name' => $names[0],
            'last_name' => $names[1] ?? null,
            'username' => $this->uniqueUsername($name),
            'email' => $email,
            'password' => $password,
        ]);
        $user->forceFill([
            'role' => User::withTrashed()->exists() ? Role::User : Role::Admin,
            'is_active' => true,
            'email_verified' => $verified,
            'email_verified_at' => $verified ? now() : null,
            'email_verification_token' => $verified ? null : hash('sha256', $token),
        ])->save();

        if (! $verified) {
            // The account is saved, so a mail problem must not look like a failed registration
            rescue(fn () => $user->notify(new VerifyEmailAddress($token)));
        }

        return $user;
    }

    public function attempt(string $email, string $password): User
    {
        $user = User::query()->where('email', $email)->where('is_active', true)->first();

        abort_unless($user && Hash::check($password, $user->password), 401, 'Invalid email or password');
        abort_unless($user->email_verified, 401, 'Please verify your email first');

        return $user;
    }

    /**
     * Both tokens get the same name, so logging out can remove the pair.
     *
     * @return array{accessToken: string, refresh_token: string}
     */
    public function issueTokens(User $user): array
    {
        $pair = (string) Str::uuid();

        return [
            'accessToken' => $user->createToken($pair, ['access'], now()->addDay())->plainTextToken,
            'refresh_token' => $user->createToken($pair, ['refresh'], now()->addDays(30))->plainTextToken,
        ];
    }

    /** @return array{accessToken: string, refresh_token: string} */
    public function refresh(string $refreshToken): array
    {
        $token = PersonalAccessToken::findToken($refreshToken);
        $user = $token?->tokenable;

        abort_unless(
            $token?->can('refresh') && $token->expires_at?->isFuture() && $user?->is_active,
            401,
            'Invalid refresh token',
        );
        $user->tokens()->where('name', $token->name)->delete();

        return $this->issueTokens($user);
    }

    public function logout(User $user): void
    {
        $user->tokens()->where('name', $user->currentAccessToken()->name)->delete();
    }

    public function sendResetLink(string $email): void
    {
        try {
            Password::sendResetLink(['email' => $email, 'is_active' => true]);
        } catch (Throwable $e) {
            report($e); // Answering differently would reveal that the email is registered
        }
    }

    /** @param  array{token: string, email: string, password: string}  $data */
    public function resetPassword(array $data): void
    {
        $result = Password::reset([...$data, 'is_active' => true], function (User $user, string $password) {
            $user->update(['password' => $password]);
            $user->tokens()->delete();
        });

        abort_unless($result === Password::PASSWORD_RESET, 401, 'This reset link is invalid or has expired');
    }

    public function verifyEmail(string $id, string $token): void
    {
        $user = User::query()->where('is_active', true)->find($id);

        abort_unless(
            $user?->email_verification_token && hash_equals($user->email_verification_token, hash('sha256', $token)),
            401,
            'Invalid verification token',
        );
        $user->forceFill([
            'email_verified' => true,
            'email_verified_at' => now(),
            'email_verification_token' => null,
        ])->save();
    }

    private function uniqueUsername(string $name): string
    {
        $base = Str::slug(implode(' ', array_slice(explode(' ', $name), 0, 2))) ?: 'user';
        $username = $base;

        for ($i = 1; User::withTrashed()->where('username', $username)->exists(); $i++) {
            $username = $base.$i;
        }

        return $username;
    }
}
