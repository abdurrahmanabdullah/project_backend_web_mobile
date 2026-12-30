<?php

namespace App\Http\Controllers;

use Illuminate\Contracts\View\View;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;

/** List, search, create, edit and delete for every module in config/modules.php. */
class ModuleController extends Controller
{
    public function index(Request $request, string $module): View|RedirectResponse
    {
        $search = $request->string('search')->trim()->limit(100, '')->toString();
        $rows = $this->api->list($this->path($module), max(1, $request->integer('page')), $search);

        // The last row of the last page was deleted
        if ($rows->isEmpty() && $rows->currentPage() > 1) {
            return redirect($rows->url($rows->lastPage()))->with(session()->only(['success', 'error']));
        }

        return view('modules.index', $this->shared($module) + ['rows' => $rows, 'search' => $search]);
    }

    public function create(string $module): View
    {
        $config = $this->form($module);
        $options = collect($config['fields'])->contains('type', 'select') ? $this->api->get($this->path($module, 'create')) : [];

        return view('modules.form', $this->shared($module) + ['record' => null, 'options' => $options]);
    }

    public function store(Request $request, string $module): RedirectResponse
    {
        $this->api->post($this->path($module, 'create'), $this->input($request, $module));

        return $this->done($module, 'added');
    }

    public function edit(string $module, string $id): View
    {
        $config = $this->form($module);
        $data = $this->api->get($this->path($module, "edit/$id"));
        $record = isset($config['record']) ? $data[$config['record']] : $data;

        return view('modules.form', $this->shared($module) + [
            'record' => $record,
            'options' => isset($config['record']) ? collect($data)->except($config['record'])->first() : [],
        ]);
    }

    public function update(Request $request, string $module, string $id): RedirectResponse
    {
        $this->api->put($this->path($module, "edit/$id"), $this->input($request, $module));

        return $this->done($module, 'saved');
    }

    public function destroy(string $module, string $id): RedirectResponse
    {
        abort_unless($this->config($module)['delete'] ?? false, 404);
        $this->api->delete($this->path($module, $id));

        return back()->with('success', $this->label($module).' deleted.');
    }

    private function config(string $module): array
    {
        return config('modules')[$this->user->area()][$module];
    }

    private function form(string $module): array
    {
        $config = $this->config($module);
        abort_unless(isset($config['fields']), 404);

        return $config;
    }

    /** Only the fields of the form. The API validates them. */
    private function input(Request $request, string $module): array
    {
        return $request->only(array_column($this->form($module)['fields'], 'name'));
    }

    private function path(string $module, string $rest = ''): string
    {
        return rtrim($this->user->area()."/$module/$rest", '/');
    }

    private function shared(string $module): array
    {
        return ['module' => $module, 'config' => $this->config($module), 'route' => $this->user->area().'.modules'];
    }

    private function done(string $module, string $action): RedirectResponse
    {
        return redirect()->route($this->user->area().'.modules.index', $module)
            ->with('success', $this->label($module)." $action.");
    }

    private function label(string $module): string
    {
        return ucfirst($this->config($module)['singular']);
    }
}
