<?php

namespace App\Requests;

class StatusEditRequest
{
    public string $name;

    public function __construct(string $name) {
        $this->name = $name;
    }
}
