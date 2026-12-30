<?php

namespace App\Http\Controllers\Admin;

use App\Models\LateApplication;

class LateApplicationController extends CrudController
{
    protected string $model = LateApplication::class;

    protected string $label = 'late application';

    protected array $searchable = ['user.name', 'date', 'reason', 'status.name'];

    protected array $with = ['user:id,name,email', 'status:id,name'];
}
