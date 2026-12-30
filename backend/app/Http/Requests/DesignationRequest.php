<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;

class DesignationRequest extends FormRequest
{
    public function rules(): array
    {
        return [
            /** @example Software Engineer */
            'name' => ['required', 'string', 'max:255'],
            'department_id' => ['required', 'uuid', Rule::exists('departments', 'id')->whereNull('deleted_at')],
        ];
    }
}
