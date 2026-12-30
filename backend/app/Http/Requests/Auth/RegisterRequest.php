<?php

namespace App\Http\Requests\Auth;

use Illuminate\Foundation\Http\FormRequest;

class RegisterRequest extends FormRequest
{
    public function rules(): array
    {
        return [
            /** @example John Doe */
            'name' => ['required', 'string', 'min:2', 'max:255'],
            /** @example admin@example.com */
            'email' => ['required', 'email', 'max:255', 'unique:users'],
            /** @example Admin@017 */
            'password' => ['required', 'string', 'min:6'],
        ];
    }

    public function messages(): array
    {
        return ['email.unique' => 'Email already exists'];
    }
}
