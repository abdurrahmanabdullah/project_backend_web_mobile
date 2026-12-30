<?php

return [
    // The backend. This site has no database: all data comes from here.
    'url' => rtrim(env('API_URL', 'http://127.0.0.1:3500/api'), '/'),
    'timeout' => 15,
];
