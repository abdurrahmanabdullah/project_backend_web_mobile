<?php

namespace App\Requests;

class UserIndexRequest
{
    public number $page;
    public number $limit;
    public string $search;

    public function __construct(number $page, number $limit, string $search) {
        $this->page = $page;
        $this->limit = $limit;
        $this->search = $search;
    }
}
