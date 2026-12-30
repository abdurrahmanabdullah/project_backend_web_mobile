{{-- One labelled input with its error. After a failed save it shows what was typed. --}}
@props(['name', 'label', 'type' => 'text', 'value' => null, 'options' => [], 'optional' => false])
@php
    $id = "field-$name";
    $current = $type === 'password' ? null : old($name, $value);
    $error = $errors->first($name);
    $extra = $attributes->merge([
        'id' => $id,
        'name' => $name,
        'required' => ! $optional,
        'aria-invalid' => $error ? 'true' : null,
        'aria-describedby' => $error ? "$id-error" : null,
    ]);
@endphp
<div class="field">
    <label for="{{ $id }}">{{ $label }}@if ($optional) <small>(optional)</small>@endif</label>
    @if ($type === 'textarea')
        <textarea rows="4" {{ $extra }}>{{ $current }}</textarea>
    @elseif ($type === 'select')
        <select {{ $extra }}>
            <option value="">Choose...</option>
            @foreach ($options as $option)
                <option value="{{ $option['id'] }}" @selected($option['id'] === $current)>{{ $option['name'] }}</option>
            @endforeach
        </select>
    @else
        <input type="{{ $type }}" value="{{ $current }}" {{ $extra }}>
    @endif
    @if ($error)
        <p class="field-error" id="{{ $id }}-error">{{ $error }}</p>
    @endif
</div>
