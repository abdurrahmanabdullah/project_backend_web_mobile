<?php

namespace App\Requests;

class WorkScheduleCreateRequest
{
    public string $name;
    public string $start_time;
    public string $end_time;
    public string $break_duration_minutes;

    public function __construct(string $name, string $start_time, string $end_time, string $break_duration_minutes) {
        $this->name = $name;
        $this->start_time = $start_time;
        $this->end_time = $end_time;
        $this->break_duration_minutes = $break_duration_minutes;
    }
}
