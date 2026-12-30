<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class HolidayRequest extends FormRequest
{
    public function rules(): array
    {
        return [
            /** @example New Year */
            'name' => ['required', 'string', 'max:255'],
            /** @example 2026-12-30 */
            'date' => ['required', 'date_format:Y-m-d'],
        ];
    }
}
