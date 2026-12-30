<?php

/* The side menu of each role: address => [label, icon]. Icons are in components/icon.blade.php. */
return [
    'admin' => [
        'admin/dashboard' => ['Dashboard', 'grid'],
        'admin/notifications' => ['Notifications', 'bell'],
        'admin/departments' => ['Departments', 'layers'],
        'admin/designations' => ['Designations', 'tag'],
        'admin/attendances' => ['Daily attendance', 'calendar'],
        'admin/late-applications' => ['Late applications', 'clipboard'],
        'admin/statuses' => ['Statuses', 'check'],
        'admin/work-schedules' => ['Work schedules', 'clock'],
        'admin/holidays' => ['Holidays', 'sun'],
        'admin/users' => ['Users', 'users'],
        'admin/settings' => ['Settings', 'settings'],
    ],
    'user' => [
        'user/dashboard' => ['Dashboard', 'grid'],
        'user/notifications' => ['Notifications', 'bell'],
        'user/attendances' => ['My attendance', 'calendar'],
        'user/late-applications' => ['My late applications', 'clipboard'],
        'user/apply-late' => ['Apply late', 'clock'],
        'profile' => ['Profile', 'user'],
    ],
];
