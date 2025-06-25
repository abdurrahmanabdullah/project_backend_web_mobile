<?php

namespace App\Requests;

class HolidayEditRequest
{
    public string $name;
    public string $date;

    public function __construct(string $name, string $date) {
        $this->name = $name;
        $this->date = $date;
    }
}
