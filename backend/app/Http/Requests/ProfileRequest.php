<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;

/** What people may change on their own account. Fields that are not sent stay as they are. */
class ProfileRequest extends FormRequest
{
    public function rules(): array
    {
        return $this->profileRules($this->user()?->id);
    }

    protected function profileRules(?string $userId): array
    {
        return [
            /** @example John Doe */
            'name' => ['sometimes', 'required', 'string', 'min:2', 'max:255'],
            /** @example admin@example.com */
            'email' => ['sometimes', 'required', 'email', 'max:255', Rule::unique('users')->ignore($userId)],
            'phone' => ['sometimes', 'nullable', 'string', 'max:30', Rule::unique('users')->ignore($userId)],
            'image' => ['sometimes', 'nullable', 'url:http,https', 'max:2048'],
            'first_name' => ['sometimes', 'nullable', 'string', 'max:255'],
            'last_name' => ['sometimes', 'nullable', 'string', 'max:255'],
            'bio' => ['sometimes', 'nullable', 'string', 'max:2000'],
            'country_code' => ['sometimes', 'nullable', 'string', 'max:10'],
            'language' => ['sometimes', 'nullable', 'string', 'max:10'],
            'timezone' => ['sometimes', 'nullable', 'string', 'max:50'],
        ];
    }
}
