<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Http\Requests\ListRequest;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Http\JsonResponse;

/**
 * List, edit form and delete, shared by the admin modules.
 * A module sets the properties below and adds store() and update() if it has forms.
 */
abstract class CrudController extends Controller
{
    /** @var class-string<Model> */
    protected string $model;

    /** Used in messages, such as "Department not found." */
    protected string $label;

    /** @var string[] */
    protected array $searchable = ['name'];

    /** Relations sent with every record. @var string[] */
    protected array $with = [];

    /** A record with any of these relations cannot be deleted. @var string[] */
    protected array $blockedBy = [];

    protected string $newestBy = 'created_at';

    public function index(ListRequest $request): JsonResponse
    {
        return $this->listing($request, $this->query()->latest($this->newestBy), $this->searchable);
    }

    /** What the create form needs. */
    public function create(): JsonResponse
    {
        return response()->json((object) []);
    }

    /** The record to fill the edit form with. */
    public function edit(string $id): JsonResponse
    {
        return response()->json($this->find($id));
    }

    public function destroy(string $id): JsonResponse
    {
        $record = $this->find($id);

        foreach ($this->blockedBy as $relation) {
            abort_if($record->$relation()->exists(), 409, "This $this->label is in use and cannot be deleted.");
        }
        $record->delete();

        return response()->json($record);
    }

    protected function query(): Builder
    {
        return $this->model::query()->with($this->with);
    }

    protected function find(string $id): Model
    {
        return $this->query()->find($id) ?? abort(404, ucfirst($this->label).' not found.');
    }

    protected function created(array $data): JsonResponse
    {
        return response()->json($this->model::query()->create($data)->load($this->with), 201);
    }

    protected function updated(string $id, array $data): JsonResponse
    {
        $record = $this->find($id);
        $record->update($data);

        return response()->json($record->load($this->with));
    }
}
