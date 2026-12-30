{{-- One table value. $column is a key, or [key, type]; see config/modules.php. --}}
@props(['row', 'column'])
@php
    [$key, $type] = is_array($column) ? $column : [$column, 'text'];
    $value = data_get($row, $key);
@endphp
@if ($type === 'bool')
    <span class="badge {{ filter_var($value, FILTER_VALIDATE_BOOL) ? 'good' : '' }}">{{ filter_var($value, FILTER_VALIDATE_BOOL) ? 'Yes' : 'No' }}</span>
@elseif (blank($value))
    -
@elseif ($type === 'date')
    {{ \Illuminate\Support\Carbon::parse($value)->format('M d, Y') }}
@elseif ($type === 'badge')
    <span @class(['badge', 'good' => in_array(strtolower($value), ['present', 'approved', 'active']), 'bad' => in_array(strtolower($value), ['absent', 'rejected']), 'warn' => in_array(strtolower($value), ['late', 'pending'])])>{{ ucfirst($value) }}</span>
@elseif ($type === 'long')
    <span class="long" title="{{ $value }}">{{ $value }}</span>
@else
    {{ $value }}
@endif
