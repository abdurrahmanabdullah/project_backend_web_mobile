<?php

namespace App\View\Components;

use Illuminate\View\Component;
use Illuminate\View\View;

class AppLayout extends Component
{
    public $layout;
    public $type;

    public function __construct($layout = 'layouts.app', $type = 'frontend')
    {
        $this->layout = $layout;
        $this->type = $type;
    }

    /**
     * Get the view / contents that represents the component.
     */
    public function render(): View
    {
        return view($this->layout);
    }
}
