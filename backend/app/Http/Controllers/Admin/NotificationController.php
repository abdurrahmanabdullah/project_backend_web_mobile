<?php

namespace App\Http\Controllers\Admin;

use App\Models\AppNotification;

class NotificationController extends CrudController
{
    protected string $model = AppNotification::class;

    protected string $label = 'notification';

    protected array $searchable = ['user.name', 'title', 'message', 'type'];

    protected array $with = ['user:id,name,email', 'lateApplication:id,date,reason'];
}
