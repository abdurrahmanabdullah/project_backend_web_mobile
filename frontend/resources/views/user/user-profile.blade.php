<x-app-layout type="user">

@section('meta')
    <title>{{ __('messages.user_profile') }}</title>
    <meta name="description" content="{{ __('messages.manage_your_user_profile') }}">
@endsection



      <div class="min-h-screen flex items-center justify-center bg-gray-50 py-12 px-4">
        <div class="max-w-md w-full space-y-8 bg-white p-8 rounded-lg shadow-md">
          @auth
          <h2 class="text-2xl font-bold mb-6">{{ __("update_profile") }}</h2>
            <form method="POST" action="{{ route('api.user.profile.update_profile') }}" enctype="multipart/form-data">
              @csrf
              
      <div class="mb-6">
        
    <label for="name" class="block text-sm font-medium text-gray-700 dark:text-gray-300">
      {{ __('messages.name') }}
    </label>
  
        
          <input
            type="text"
            name="name"
            id="name"
            value="{{ old('name', $profile->name ?? '') }}"
            class="mt-1 block w-full rounded-md border-gray-300 dark:border-gray-600 bg-white dark:bg-gray-700 text-gray-900 dark:text-gray-100 shadow-sm focus:border-cyan-500 focus:ring-cyan-500 transition-colors duration-200"
            required
          />
        @error('name')
          <p class="mt-2 text-sm text-red-600 dark:text-red-400">{{ $message }}</p>
        @enderror
      </div>
    

      <div class="mb-6">
        
    <label for="email" class="block text-sm font-medium text-gray-700 dark:text-gray-300">
      {{ __('messages.email') }}
    </label>
  
        
          <input
            type="text"
            name="email"
            id="email"
            value="{{ old('email', $profile->email ?? '') }}"
            class="mt-1 block w-full rounded-md border-gray-300 dark:border-gray-600 bg-white dark:bg-gray-700 text-gray-900 dark:text-gray-100 shadow-sm focus:border-cyan-500 focus:ring-cyan-500 transition-colors duration-200"
            required
          />
        @error('email')
          <p class="mt-2 text-sm text-red-600 dark:text-red-400">{{ $message }}</p>
        @enderror
      </div>
    

      <div class="mb-6">
        
    <label for="phone" class="block text-sm font-medium text-gray-700 dark:text-gray-300">
      {{ __('messages.phone') }}
    </label>
  
        
          <input
            type="text"
            name="phone"
            id="phone"
            value="{{ old('phone', $profile->phone ?? '') }}"
            class="mt-1 block w-full rounded-md border-gray-300 dark:border-gray-600 bg-white dark:bg-gray-700 text-gray-900 dark:text-gray-100 shadow-sm focus:border-cyan-500 focus:ring-cyan-500 transition-colors duration-200"
            required
          />
        @error('phone')
          <p class="mt-2 text-sm text-red-600 dark:text-red-400">{{ $message }}</p>
        @enderror
      </div>
    

      <div class="mb-6">
        
    <label for="image" class="block text-sm font-medium text-gray-700 dark:text-gray-300">
      {{ __('messages.image') }}
    </label>
  
        
            <input
              type="file"
              name="image"
              id="image"
              class="mt-1 block w-full rounded-md border-gray-300 dark:border-gray-600 bg-white dark:bg-gray-700 text-gray-900 dark:text-gray-100 shadow-sm focus:border-cyan-500 focus:ring-cyan-500 transition-colors duration-200"
              accept="image/*"
            />
            <div class="mt-2" id="image-preview-container">
              @if(!empty($profile->image))
                  <img src="{{ asset($profile->image) }}" alt="Image" class="h-20 w-20 object-cover rounded" id="image-preview">
                @else
                  <img src="{{ asset('images/placeholder.png') }}" alt="No Image" class="h-20 w-20 object-cover rounded hidden" id="image-preview">
                @endif
            </div>
            
            <script>
              document.addEventListener('DOMContentLoaded', function() {
                const imageInput = document.getElementById('image');
                const imagePreview = document.getElementById('image-preview');
                
                if (imageInput && imagePreview) {
                  imageInput.addEventListener('change', function() {
                    if (this.files && this.files[0]) {
                      const reader = new FileReader();
                      
                      reader.onload = function(e) {
                        imagePreview.src = e.target.result;
                        imagePreview.classList.remove('hidden');
                      }
                      
                      reader.readAsDataURL(this.files[0]);
                    }
                  });
                }
              });
            </script>
        @error('image')
          <p class="mt-2 text-sm text-red-600 dark:text-red-400">{{ $message }}</p>
        @enderror
      </div>
    
              <button type="submit" class="px-4 py-2 text-sm font-medium text-white border rounded-md bg-cyan-600 hover:bg-cyan-700 focus:ring-2 focus:ring-cyan-500">
                {{ __("messages.updateProfile") }}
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
