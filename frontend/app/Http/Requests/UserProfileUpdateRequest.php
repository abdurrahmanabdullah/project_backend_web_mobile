<?php

namespace App\Requests;

class UserProfileUpdateRequest
{
    public string $name;
    public string $email;
    public string $phone;
    public string $image;

    public function __construct(string $name, string $email, string $phone, string $image) {
        $this->name = $name;
        $this->email = $email;
        $this->phone = $phone;
        $this->image = $image;
    }
}
