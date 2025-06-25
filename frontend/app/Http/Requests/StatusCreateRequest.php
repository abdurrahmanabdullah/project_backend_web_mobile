<?php

namespace App\Requests;

class StatusCreateRequest
{
    public string $name;

    public function __construct(string $name) {
        $this->name = $name;
    }
}
