<?php

namespace App\Requests;

class UserApplyLateRequest
{
    public string $date;
    public string $reason;

    public function __construct(string $date, string $reason) {
        $this->date = $date;
        $this->reason = $reason;
    }
}
