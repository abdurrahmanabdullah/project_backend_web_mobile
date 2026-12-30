<?php

/* API docs at /api/docs. Everything not set here uses Scramble's defaults. */
return [
    'info' => [
        'version' => '1.0.0',
        'description' => 'Run **POST /auth/login** first. After that, every request here uses your login automatically.',
    ],

    'renderer' => 'swagger',
    'renderers' => [
        'swagger' => ['view' => 'swagger'],
    ],
];
