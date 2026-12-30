<?php

namespace App\Http\Requests;

use App\Enums\Role;
use Illuminate\Validation\Rule;

/** What an admin may change on a user: the profile, plus role, access and placement. */
class UserRequest extends ProfileRequest
{
    public function rules(): array
    {
        return [
            ...$this->profileRules($this->route('id')),
            /** @example Admin@017 */
            'password' => ['sometimes', 'string', 'min:6'],
            'role' => ['sometimes', Rule::enum(Role::class)],
            'is_active' => ['sometimes', 'boolean'],
            'department_id' => ['sometimes', 'nullable', 'uuid', 'exists:departments,id'],
            'designation_id' => ['sometimes', 'nullable', 'uuid', 'exists:designations,id'],
            'work_schedule_id' => ['sometimes', 'nullable', 'uuid', 'exists:work_schedules,id'],
        ];
    }
}
