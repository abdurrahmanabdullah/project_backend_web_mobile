<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class WorkScheduleRequest extends FormRequest
{
    public function rules(): array
    {
        return [
            /** @example Morning shift */
            'name' => ['required', 'string', 'max:255'],
            /** @example 09:00 */
            'start_time' => ['required', 'date_format:H:i'],
            /** @example 18:00 */
            'end_time' => ['required', 'date_format:H:i'],
            /** @example 60 */
            'break_duration_minutes' => ['required', 'integer', 'min:0', 'max:1440'],
        ];
    }
}
