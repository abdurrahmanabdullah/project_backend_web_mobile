<?php

namespace App\Http\Controllers;

use App\Http\Requests\ListRequest;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Http\JsonResponse;

abstract class Controller
{
    /**
     * Searches and pages any query. The body is a plain list, which the mobile app expects;
     * the total number of matches is in the X-Total-Count header.
     *
     * @param  string[]  $searchable  Columns to search. "user.name" searches a relation.
     */
    protected function listing(ListRequest $request, Builder $query, array $searchable, int $limit = 10): JsonResponse
    {
        if ($term = $request->validated('search')) {
            $like = '%'.addcslashes($term, '%_\\').'%';
            $query->where(function (Builder $query) use ($searchable, $like) {
                foreach ($searchable as $column) {
                    str_contains($column, '.')
                        ? $query->orWhereRelation(...[...explode('.', $column), 'like', $like])
                        : $query->orWhere($column, 'like', $like);
                }
            });
        }

        // The id makes the order of equal rows fixed, so no row repeats across pages
        $page = $query->orderBy('id')->paginate($request->integer('limit') ?: $limit);

        return response()->json($page->items())->header('X-Total-Count', (string) $page->total());
    }
}
