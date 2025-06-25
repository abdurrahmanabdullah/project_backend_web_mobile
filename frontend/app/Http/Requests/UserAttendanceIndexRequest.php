<?php

namespace App\Requests;

class UserAttendanceIndexRequest
{
    public number $page;
    public number $limit;

    public function __construct(number $page, number $limit) {
        $this->page = $page;
        $this->limit = $limit;
    }
}
