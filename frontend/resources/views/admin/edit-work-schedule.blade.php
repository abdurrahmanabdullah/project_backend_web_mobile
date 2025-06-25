<x-app-layout type="admin">

@section('meta')
    <title>{{ __('messages.edit_work_schedule') }}</title>
    <meta name="description" content="{{ __('messages.edit_work_schedule') }}">
@endsection



      <div class="min-h-screen flex items-center justify-center bg-gray-50 py-12 px-4">
        <div class="max-w-md w-full space-y-8 bg-white p-8 rounded-lg shadow-md">
          @auth
          <h2 class="text-2xl font-bold mb-6">{{ __("edit_work_schedule") }}</h2>
            <form method="POST" action="{{ route('api.admin.work-schedules.edit.edit', ['id' => $workSchedule->id]) }}">
              @method('PUT')
            @csrf
              
      <div class="mb-6">
        
    <label for="name" class="block text-sm font-medium text-gray-700 dark:text-gray-300">
      {{ __('messages.name') }}
    </label>
  
        
          <input
            type="text"
            name="name"
            id="name"
            value="{{ old('name', $workSchedule->name ?? '') }}"
            class="mt-1 block w-full rounded-md border-gray-300 dark:border-gray-600 bg-white dark:bg-gray-700 text-gray-900 dark:text-gray-100 shadow-sm focus:border-cyan-500 focus:ring-cyan-500 transition-colors duration-200"
            required
          />
        @error('name')
          <p class="mt-2 text-sm text-red-600 dark:text-red-400">{{ $message }}</p>
        @enderror
      </div>
    

      <div class="mb-6">
        
    <label for="start_time" class="block text-sm font-medium text-gray-700 dark:text-gray-300">
      {{ __('messages.start_time') }}
    </label>
  
        
        <input
            type="time"
            name="start_time"
            id="start_time"
            value="{{ old('start_time', $workSchedule->start_time ?? '') ? $workSchedule->start_time->format("H:i") : '' }}"
            class="mt-1 block w-full rounded-md border-gray-300 dark:border-gray-600 bg-white dark:bg-gray-700 text-gray-900 dark:text-gray-100 shadow-sm focus:border-cyan-500 focus:ring-cyan-500 transition-colors duration-200"
            required
        />
        @error('start_time')
          <p class="mt-2 text-sm text-red-600 dark:text-red-400">{{ $message }}</p>
        @enderror
      </div>
    

      <div class="mb-6">
        
    <label for="end_time" class="block text-sm font-medium text-gray-700 dark:text-gray-300">
      {{ __('messages.end_time') }}
    </label>
  
        
        <input
            type="time"
            name="end_time"
            id="end_time"
            value="{{ old('end_time', $workSchedule->end_time ?? '') ? $workSchedule->end_time->format("H:i") : '' }}"
            class="mt-1 block w-full rounded-md border-gray-300 dark:border-gray-600 bg-white dark:bg-gray-700 text-gray-900 dark:text-gray-100 shadow-sm focus:border-cyan-500 focus:ring-cyan-500 transition-colors duration-200"
            required
        />
        @error('end_time')
          <p class="mt-2 text-sm text-red-600 dark:text-red-400">{{ $message }}</p>
        @enderror
      </div>
    

      <div class="mb-6">
        
    <label for="break_duration_minutes" class="block text-sm font-medium text-gray-700 dark:text-gray-300">
      {{ __('messages.break_duration_minutes') }}
    </label>
  
        
          <input
            type="text"
            name="break_duration_minutes"
            id="break_duration_minutes"
            value="{{ old('break_duration_minutes', $workSchedule->break_duration_minutes ?? '') }}"
            class="mt-1 block w-full rounded-md border-gray-300 dark:border-gray-600 bg-white dark:bg-gray-700 text-gray-900 dark:text-gray-100 shadow-sm focus:border-cyan-500 focus:ring-cyan-500 transition-colors duration-200"
            required
          />
        @error('break_duration_minutes')
          <p class="mt-2 text-sm text-red-600 dark:text-red-400">{{ $message }}</p>
        @enderror
      </div>
    
              <button type="submit" class="px-4 py-2 text-sm font-medium text-white border rounded-md bg-cyan-600 hover:bg-cyan-700 focus:ring-2 focus:ring-cyan-500">
                {{ __("messages.edit") }}
              </button>
            </form>
          @else
            <div class="text-center">
              <p class="mb-4 text-gray-600">{{ __('messages.please_login') }}</p>
              <a href="{{ route('login') }}" class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md shadow-sm text-white bg-cyan-600 hover:bg-cyan-700">
                {{ __("messages.login") }}
              </a>
            </div>
          @endauth
        </div>
      </div>
</x-app-layout>
