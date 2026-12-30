<nav class="pagination" aria-label="Pages">
    <span>{{ $paginator->firstItem() }}-{{ $paginator->lastItem() }} of {{ $paginator->total() }}</span>
    <span class="row">
        @if (! $paginator->onFirstPage())
            <a class="button secondary" rel="prev" href="{{ $paginator->previousPageUrl() }}">Previous</a>
        @endif
        @if ($paginator->hasMorePages())
            <a class="button secondary" rel="next" href="{{ $paginator->nextPageUrl() }}">Next</a>
        @endif
    </span>
</nav>
