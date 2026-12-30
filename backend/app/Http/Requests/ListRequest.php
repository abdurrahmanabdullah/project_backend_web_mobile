<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

/** Paging and search, shared by every list. */
class ListRequest extends FormRequest
{
    public function rules(): array
    {
        return [
            'page' => ['nullable', 'integer', 'min:1'],
            'limit' => ['nullable', 'integer', 'min:1', 'max:100'],
            'search' => ['nullable', 'string', 'max:100'],
        ];
    }
}
