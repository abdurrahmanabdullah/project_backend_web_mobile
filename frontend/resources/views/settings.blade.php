<x-layout title="Settings">
    <form class="card form" method="post">
        @csrf
        @method('put')
        @foreach ($fields as $field)
            <x-field :name="$field['name']" :label="$field['label']" :type="$field['type'] ?? 'text'"
                :optional="$field['optional'] ?? false" :value="$settings[$field['name']] ?? null" />
        @endforeach
        <div><button class="button">Save</button></div>
    </form>
</x-layout>
