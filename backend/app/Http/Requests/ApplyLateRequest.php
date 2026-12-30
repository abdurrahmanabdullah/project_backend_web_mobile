<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class ApplyLateRequest extends FormRequest
{
    public function rules(): array
    {
        return [
            /** @example 2026-12-30 */
            'date' => ['required', 'date_format:Y-m-d'],
            /** @example Traffic jam */
            'reason' => ['required', 'string', 'max:2000'],
        ];
    }
}
