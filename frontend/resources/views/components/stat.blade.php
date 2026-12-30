@props(['label', 'value', 'icon', 'href'])
<a class="card stat" href="{{ $href }}">
    <x-icon :name="$icon" />
    <span><small>{{ $label }}</small><strong>{{ $value }}</strong></span>
</a>
