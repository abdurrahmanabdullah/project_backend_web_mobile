@isset($config['fields'])
    <a href="{{ route("$route.edit", [$module, $row['id']]) }}">Edit</a>
@endisset
@if ($config['delete'] ?? false)
    <form method="post" action="{{ route("$route.destroy", [$module, $row['id']]) }}" data-confirm="Delete this {{ $config['singular'] }}?">
        @csrf
        @method('delete')
        <button class="link danger">Delete</button>
    </form>
@endif
