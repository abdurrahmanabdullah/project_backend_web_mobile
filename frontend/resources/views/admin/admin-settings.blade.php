<x-app-layout type="admin">

@section('meta')
    <title>{{ __('messages.admin_settings') }}</title>
    <meta name="description" content="{{ __('messages.configure_system_settings') }}">
@endsection



      <div class="min-h-screen flex items-center justify-center bg-gray-50 py-12 px-4">
        <div class="max-w-md w-full space-y-8 bg-white p-8 rounded-lg shadow-md">
          @auth
          <h2 class="text-2xl font-bold mb-6">{{ __("site_settings") }}</h2>
            <form method="POST" action="{{ route('api.admin.settings.store') }}" enctype="multipart/form-data">
              @csrf
              
      <div class="mb-6">
        
    <label for="site_name" class="block text-sm font-medium text-gray-700 dark:text-gray-300">
      {{ __('messages.site_name') }}
    </label>
  
        
          <input
            type="text"
            name="site_name"
            id="site_name"
            value="{{ old('site_name', $settings->site_name ?? '') }}"
            class="mt-1 block w-full rounded-md border-gray-300 dark:border-gray-600 bg-white dark:bg-gray-700 text-gray-900 dark:text-gray-100 shadow-sm focus:border-cyan-500 focus:ring-cyan-500 transition-colors duration-200"
            required
          />
        @error('site_name')
          <p class="mt-2 text-sm text-red-600 dark:text-red-400">{{ $message }}</p>
        @enderror
      </div>
    

      <div class="mb-6">
        
    <label for="site_description" class="block text-sm font-medium text-gray-700 dark:text-gray-300">
      {{ __('messages.site_description') }}
    </label>
  
        
            <div id="site_description-container">
              <textarea
                name="site_description" 
                id="site_description"
                class="ckeditor-editor mt-1 block w-full rounded-md border-gray-300 dark:border-gray-600 bg-white dark:bg-gray-700 text-gray-900 dark:text-gray-100 shadow-sm focus:border-cyan-500 focus:ring-cyan-500 transition-colors duration-200"
                rows="10"
                required
              >{{ old('site_description', $settings->site_description ?? '') }}</textarea>
            </div>
            
            @push('scripts')
            <script>
              document.addEventListener('DOMContentLoaded', function() {
                ClassicEditor
                  .create(document.querySelector('#site_description'), {
                    toolbar: {
                      items: [
                        'heading', '|',
                        'bold', 'italic', 'link', 'bulletedList', 'numberedList', '|',
                        'outdent', 'indent', '|',
                        'blockQuote', 'insertTable', 'undo', 'redo'
                      ]
                    },
                    table: {
                      contentToolbar: [ 'tableColumn', 'tableRow', 'mergeTableCells' ]
                    }
                  })
                    .then(editor => {
            editor.ui.view.editable.element.style.minHeight = "250px"; // Adjust height here
        })
                  .catch(error => {
                    console.error(error);
                  });
              });
            </script>
            @endpush
        @error('site_description')
          <p class="mt-2 text-sm text-red-600 dark:text-red-400">{{ $message }}</p>
        @enderror
      </div>
    

      <div class="mb-6">
        
    <label for="site_logo" class="block text-sm font-medium text-gray-700 dark:text-gray-300">
      {{ __('messages.site_logo') }}
    </label>
  
        
            <input
              type="file"
              name="site_logo"
              id="site_logo"
              class="mt-1 block w-full rounded-md border-gray-300 dark:border-gray-600 bg-white dark:bg-gray-700 text-gray-900 dark:text-gray-100 shadow-sm focus:border-cyan-500 focus:ring-cyan-500 transition-colors duration-200"
              accept="image/*"
            />
            <div class="mt-2" id="site_logo-preview-container">
              @if(!empty($settings->site_logo))
                  <img src="{{ asset($settings->site_logo) }}" alt="Site Logo" class="h-20 w-20 object-cover rounded" id="site_logo-preview">
                @else
                  <img src="{{ asset('images/placeholder.png') }}" alt="No Image" class="h-20 w-20 object-cover rounded hidden" id="site_logo-preview">
                @endif
            </div>
            
            <script>
              document.addEventListener('DOMContentLoaded', function() {
                const imageInput = document.getElementById('site_logo');
                const imagePreview = document.getElementById('site_logo-preview');
                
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
        @error('site_logo')
          <p class="mt-2 text-sm text-red-600 dark:text-red-400">{{ $message }}</p>
        @enderror
      </div>
    

      <div class="mb-6">
        
    <label for="site_favicon" class="block text-sm font-medium text-gray-700 dark:text-gray-300">
      {{ __('messages.site_favicon') }}
    </label>
  
        
            <input
              type="file"
              name="site_favicon"
              id="site_favicon"
              class="mt-1 block w-full rounded-md border-gray-300 dark:border-gray-600 bg-white dark:bg-gray-700 text-gray-900 dark:text-gray-100 shadow-sm focus:border-cyan-500 focus:ring-cyan-500 transition-colors duration-200"
              accept="image/*"
            />
            <div class="mt-2" id="site_favicon-preview-container">
              @if(!empty($settings->site_favicon))
                  <img src="{{ asset($settings->site_favicon) }}" alt="Site Favicon" class="h-20 w-20 object-cover rounded" id="site_favicon-preview">
                @else
                  <img src="{{ asset('images/placeholder.png') }}" alt="No Image" class="h-20 w-20 object-cover rounded hidden" id="site_favicon-preview">
                @endif
            </div>
            
            <script>
              document.addEventListener('DOMContentLoaded', function() {
                const imageInput = document.getElementById('site_favicon');
                const imagePreview = document.getElementById('site_favicon-preview');
                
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
        @error('site_favicon')
          <p class="mt-2 text-sm text-red-600 dark:text-red-400">{{ $message }}</p>
        @enderror
      </div>
    

      <div class="mb-6">
        
    <label for="contact_email" class="block text-sm font-medium text-gray-700 dark:text-gray-300">
      {{ __('messages.contact_email') }}
    </label>
  
        
          <input
            type="text"
            name="contact_email"
            id="contact_email"
            value="{{ old('contact_email', $settings->contact_email ?? '') }}"
            class="mt-1 block w-full rounded-md border-gray-300 dark:border-gray-600 bg-white dark:bg-gray-700 text-gray-900 dark:text-gray-100 shadow-sm focus:border-cyan-500 focus:ring-cyan-500 transition-colors duration-200"
            required
          />
        @error('contact_email')
          <p class="mt-2 text-sm text-red-600 dark:text-red-400">{{ $message }}</p>
        @enderror
      </div>
    

      <div class="mb-6">
        
    <label for="contact_phone" class="block text-sm font-medium text-gray-700 dark:text-gray-300">
      {{ __('messages.contact_phone') }}
    </label>
  
        
          <input
            type="text"
            name="contact_phone"
            id="contact_phone"
            value="{{ old('contact_phone', $settings->contact_phone ?? '') }}"
            class="mt-1 block w-full rounded-md border-gray-300 dark:border-gray-600 bg-white dark:bg-gray-700 text-gray-900 dark:text-gray-100 shadow-sm focus:border-cyan-500 focus:ring-cyan-500 transition-colors duration-200"
            required
          />
        @error('contact_phone')
          <p class="mt-2 text-sm text-red-600 dark:text-red-400">{{ $message }}</p>
        @enderror
      </div>
    
              <button type="submit" class="px-4 py-2 text-sm font-medium text-white border rounded-md bg-cyan-600 hover:bg-cyan-700 focus:ring-2 focus:ring-cyan-500">
                {{ __("messages.store") }}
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
