<?php

namespace App\Http\Requests\Auth;

use Illuminate\Foundation\Http\FormRequest;

class ResetPasswordRequest extends FormRequest
{
    public function rules(): array
    {
        return [
            'token' => ['required', 'string'],
            /** @example admin@example.com */
            'email' => ['required', 'email'],
            /** @example Admin@017 */
            'password' => ['required', 'string', 'min:6'],
        ];
    }
}
