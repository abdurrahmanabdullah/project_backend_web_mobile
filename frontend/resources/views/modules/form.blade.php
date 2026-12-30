<x-layout :title="($record ? 'Edit ' : 'Add ').$config['singular']">
    <form class="card form" method="post" action="{{ $record ? route("$route.update", [$module, $record['id']]) : route("$route.store", $module) }}">
        @csrf
        @if ($record)
            @method('put')
        @endif
        @foreach ($config['fields'] as $field)
            <x-field :attributes="new \Illuminate\View\ComponentAttributeBag(\Illuminate\Support\Arr::only($field, ['min', 'max', 'maxlength']))"
                :name="$field['name']" :label="$field['label']" :type="$field['type'] ?? 'text'"
                :optional="$field['optional'] ?? false" :options="$options" :value="$record[$field['name']] ?? null" />
        @endforeach
        <div class="row">
            <button class="button">Save</button>
            <a class="button secondary" href="{{ route("$route.index", $module) }}">Cancel</a>
        </div>
    </form>
</x-layout>
