<?php

namespace App\Requests;

class HolidayCreateRequest
{
    public string $name;
    public string $date;

    public function __construct(string $name, string $date) {
        $this->name = $name;
        $this->date = $date;
    }
}
