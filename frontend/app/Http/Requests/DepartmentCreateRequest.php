<?php

namespace App\Requests;

class DepartmentCreateRequest
{
    public string $name;

    public function __construct(string $name) {
        $this->name = $name;
    }
}
