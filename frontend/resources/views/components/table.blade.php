{{-- $actions is an optional view, shown in the last cell of every row --}}
@props(['columns', 'rows', 'empty' => 'Nothing here yet.', 'actions' => null, 'data' => []])
<div class="card table-wrap">
    <table>
        <thead>
            <tr>
                @foreach (array_keys($columns) as $label)
                    <th scope="col">{{ $label }}</th>
                @endforeach
                @if ($actions)
                    <th scope="col"><span class="sr-only">Actions</span></th>
                @endif
            </tr>
        </thead>
        <tbody>
            @forelse ($rows as $row)
                <tr>
                    @foreach ($columns as $column)
                        <td><x-cell :row="$row" :column="$column" /></td>
                    @endforeach
                    @if ($actions)
                        <td class="actions">@include($actions, $data + ['row' => $row])</td>
                    @endif
                </tr>
            @empty
                <tr><td class="empty" colspan="{{ count($columns) + ($actions ? 1 : 0) }}">{{ $empty }}</td></tr>
            @endforelse
        </tbody>
    </table>
</div>
