<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class TargetRequest extends FormRequest
{
    public function rules(): array
    {
        return [
            /** @example January sales */
            'title' => ['required', 'string', 'max:150'],
            'description' => ['nullable', 'string'],
            /** @example 50000 */
            'targetAmount' => ['required', 'numeric', 'min:0', 'max:9999999999.99'],
            /** @example 0 */
            'achievedAmount' => ['sometimes', 'numeric', 'min:0', 'max:9999999999.99'],
            /** @example 2027-01-01 */
            'startDate' => ['required', 'date_format:Y-m-d'],
            /** @example 2027-01-31 */
            'endDate' => ['required', 'date_format:Y-m-d', 'after_or_equal:startDate'],
        ];
    }
}
