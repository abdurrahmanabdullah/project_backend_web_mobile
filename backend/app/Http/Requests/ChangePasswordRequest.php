<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class ChangePasswordRequest extends FormRequest
{
    public function rules(): array
    {
        return [
            'currentPassword' => ['required', 'string', 'current_password:sanctum'],
            'newPassword' => ['required', 'string', 'min:6'],
            'confirmPassword' => ['required', 'same:newPassword'],
        ];
    }
}
