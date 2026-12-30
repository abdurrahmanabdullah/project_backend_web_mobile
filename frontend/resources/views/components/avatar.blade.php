@props(['src', 'name'])
@if (\Illuminate\Support\Str::isUrl((string) $src, ['http', 'https']))
    <img class="avatar" src="{{ $src }}" alt="" width="32" height="32" referrerpolicy="no-referrer">
@else
    <span class="avatar" aria-hidden="true">{{ mb_strtoupper(mb_substr((string) $name, 0, 1)) }}</span>
@endif
