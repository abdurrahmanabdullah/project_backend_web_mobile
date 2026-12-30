<?php

namespace App\Http\Controllers\Admin;

use App\Enums\Role;
use App\Http\Requests\UserRequest;
use App\Models\User;
use Illuminate\Http\JsonResponse;

class UserController extends CrudController
{
    protected string $model = User::class;

    protected string $label = 'user';

    protected array $searchable = ['name', 'email', 'username', 'role'];

    public function show(string $id): JsonResponse
    {
        return $this->edit($id);
    }

    public function update(UserRequest $request, string $id): JsonResponse
    {
        /** @var User $user */
        $user = $this->find($id);
        $data = $request->validated();
        $role = Role::from($data['role'] ?? $user->role->value);
        $active = $data['is_active'] ?? $user->is_active;

        // Otherwise the last admin could lock everyone out
        abort_if(
            $user->is(auth()->user()) && ($role !== Role::Admin || ! $active),
            409,
            'You cannot remove your own admin access.',
        );

        $user->fill($data)->forceFill(['role' => $role, 'is_active' => $active])->save();
        if (! $active || isset($data['password'])) {
            $user->tokens()->delete();
        }

        return response()->json($user);
    }

    public function destroy(string $id): JsonResponse
    {
        /** @var User $user */
        $user = $this->find($id);
        abort_if($user->is(auth()->user()), 409, 'You cannot delete your own account.');

        $user->tokens()->delete();
        $user->delete();

        return response()->json($user);
    }
}
