<?php

namespace App\Requests;

class DepartmentEditRequest
{
    public string $name;

    public function __construct(string $name) {
        $this->name = $name;
    }
}
