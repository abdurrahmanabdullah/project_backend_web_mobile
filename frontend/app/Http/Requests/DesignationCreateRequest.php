<?php

namespace App\Requests;

class DesignationCreateRequest
{
    public string $name;
    public string $department_id;

    public function __construct(string $name, string $department_id) {
        $this->name = $name;
        $this->department_id = $department_id;
    }
}
