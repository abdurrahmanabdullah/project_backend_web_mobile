<?php

namespace App\Services;

use Illuminate\Http\Request;
use Illuminate\Http\Response;
use RuntimeException;
use Symfony\Component\HttpFoundation\Response as BaseResponse;
use Throwable;

/** The API refused or failed. Decides what the visitor sees, so controllers need no try/catch. */
class ApiException extends RuntimeException
{
    /** @param  array<string, string[]>  $errors  Per field */
    public function __construct(
        public readonly int $status,
        string $message,
        public readonly array $errors = [],
        ?Throwable $previous = null,
    ) {
        parent::__construct($message, $status, $previous);
    }

    public function render(Request $request): BaseResponse
    {
        $user = app(CurrentUser::class);

        // 401: the login ended. 403: the role changed since the login.
        if ($user->check() && in_array($this->status, [401, 403])) {
            $user->logout();

            return redirect()->route('login')->with('error', 'Please log in again.');
        }

        // A form was sent: go back to it with what was typed
        if (! $request->isMethod('GET')) {
            return back()->withInput($request->except(['password', 'password_confirmation', 'currentPassword', 'newPassword', 'confirmPassword']))
                ->withErrors($this->errors)->with('error', $this->errors ? null : $this->getMessage());
        }

        return new Response(view('error', ['status' => $this->status, 'message' => $this->getMessage()]), $this->status);
    }
}
