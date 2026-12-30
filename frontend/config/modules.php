<?php

/*
| Every list page, and its form if it has one. One block here is a complete module:
| list, search, paging, create, edit and delete.
|
| columns  label => key, or [key, type]. Types: text, date, badge, bool, long (see components/cell)
| fields   Inputs of the create and edit form. Leave out for a list without a form.
| record   Where the record is in the API's edit answer, if it is not the whole answer.
| delete   Shows a delete button.
*/

$name = ['name' => 'name', 'label' => 'Name'];

return [
    'admin' => [
        'departments' => [
            'title' => 'Departments',
            'singular' => 'department',
            'columns' => ['Name' => 'name', 'Created at' => ['created_at', 'date']],
            'fields' => [$name],
            'delete' => true,
        ],
        'designations' => [
            'title' => 'Designations',
            'singular' => 'designation',
            'columns' => ['Name' => 'name', 'Department' => 'department.name', 'Created at' => ['created_at', 'date']],
            'fields' => [
                $name,
                // Options come from the API's create address
                ['name' => 'department_id', 'label' => 'Department', 'type' => 'select'],
            ],
            'record' => 'designation',
            'delete' => true,
        ],
        'holidays' => [
            'title' => 'Holidays',
            'singular' => 'holiday',
            'columns' => ['Name' => 'name', 'Date' => ['date', 'date']],
            'fields' => [$name, ['name' => 'date', 'label' => 'Date', 'type' => 'date']],
            'delete' => true,
        ],
        'statuses' => [
            'title' => 'Application statuses',
            'singular' => 'status',
            'columns' => ['Name' => 'name', 'Created at' => ['created_at', 'date']],
            'fields' => [$name],
            'delete' => true,
        ],
        'work-schedules' => [
            'title' => 'Work schedules',
            'singular' => 'work schedule',
            'columns' => [
                'Name' => 'name', 'Start time' => 'start_time', 'End time' => 'end_time',
                'Break (minutes)' => 'break_duration_minutes',
            ],
            'fields' => [
                $name,
                ['name' => 'start_time', 'label' => 'Start time', 'type' => 'time'],
                ['name' => 'end_time', 'label' => 'End time', 'type' => 'time'],
                ['name' => 'break_duration_minutes', 'label' => 'Break duration (minutes)', 'type' => 'number', 'min' => 0],
            ],
            'delete' => true,
        ],
        'users' => [
            'title' => 'Users',
            'singular' => 'user',
            'columns' => [
                'Name' => 'name', 'Email' => 'email', 'Username' => 'username', 'Role' => ['role', 'badge'],
                'Active' => ['is_active', 'bool'], 'Created at' => ['created_at', 'date'],
            ],
            'delete' => true,
        ],
        'attendances' => [
            'title' => 'Daily attendance',
            'singular' => 'attendance record',
            'columns' => [
                'User' => 'user.name', 'Date' => ['date', 'date'], 'Status' => ['status', 'badge'],
                'Check in' => 'check_in_time', 'Check out' => 'check_out_time',
            ],
            'delete' => true,
        ],
        'late-applications' => [
            'title' => 'Late applications',
            'singular' => 'late application',
            'columns' => [
                'User' => 'user.name', 'Date' => ['date', 'date'], 'Reason' => ['reason', 'long'],
                'Status' => ['status.name', 'badge'], 'Created at' => ['created_at', 'date'],
            ],
            'delete' => true,
        ],
        'notifications' => [
            'title' => 'Notifications',
            'singular' => 'notification',
            'columns' => [
                'User' => 'user.name', 'Title' => 'title', 'Message' => ['message', 'long'], 'Type' => 'type',
                'Read' => ['is_read', 'bool'], 'Created at' => ['created_at', 'date'],
            ],
            'delete' => true,
        ],
    ],

    // Employees only see their own records
    'user' => [
        'attendances' => [
            'title' => 'My attendance',
            'singular' => 'attendance record',
            'columns' => [
                'Date' => ['date', 'date'], 'Status' => ['status', 'badge'],
                'Check in' => 'check_in_time', 'Check out' => 'check_out_time',
            ],
        ],
        'late-applications' => [
            'title' => 'My late applications',
            'singular' => 'late application',
            'columns' => [
                'Date' => ['date', 'date'], 'Reason' => ['reason', 'long'],
                'Status' => ['status.name', 'badge'], 'Created at' => ['created_at', 'date'],
            ],
        ],
        'notifications' => [
            'title' => 'My notifications',
            'singular' => 'notification',
            'columns' => [
                'Title' => 'title', 'Message' => ['message', 'long'], 'Type' => 'type',
                'Read' => ['is_read', 'bool'], 'Created at' => ['created_at', 'date'],
            ],
        ],
    ],
];
