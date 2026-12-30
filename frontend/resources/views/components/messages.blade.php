@foreach (['success', 'error'] as $type)
    @if (session($type))
        <p class="message {{ $type }}" role="{{ $type === 'error' ? 'alert' : 'status' }}">{{ session($type) }}</p>
    @endif
@endforeach
