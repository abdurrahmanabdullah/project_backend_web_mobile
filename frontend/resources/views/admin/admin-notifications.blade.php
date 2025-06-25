<x-app-layout type="admin">

@section('meta')
    <title>{{ __('messages.admin_notifications') }}</title>
    <meta name="description" content="{{ __('messages.view_admin_notifications') }}">
@endsection



    <div class="space-y-6">
      <!-- Search and Add Button -->
      <div class="flex flex-col sm:flex-row justify-between items-start sm:items-center space-y-4 sm:space-y-0">
        <form method="GET" action="/admin/notifications" class="flex items-center space-x-2">
          <div class="relative">
            <input 
              type="text" 
              name="search"
              value="{{ request('search') }}"
              placeholder="{{ __('messages.search') }}"
              class="block w-full pl-10 pr-3 py-2 border border-gray-300 rounded-md leading-5 bg-white placeholder-gray-500 focus:outline-none focus:placeholder-gray-400 focus:ring-1 focus:ring-cyan-500 focus:border-cyan-500"
            />
            <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
              <svg class="h-5 w-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"></path>
              </svg>
            </div>
          </div>
          <button type="submit" class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md text-white bg-gradient-to-r from-cyan-600 to-blue-600 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500">
            {{ __('messages.search') }}
          </button>
        </form>
        
    <div class="flex justify-end mb-4">
      <a href="/admin/notifications/create" class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md shadow-sm text-white bg-gradient-to-r from-cyan-600 to-blue-600 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-cyan-500">
        <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"></path>
        </svg>
        {{ __('messages.add_new') }}
      </a>
    </div>
      </div>

      <!-- Table -->
      <div class="bg-white shadow-lg rounded-lg overflow-hidden">
        <div class="overflow-x-auto">
          <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gradient-to-r from-cyan-600 to-blue-600">
              <tr>
                
        <th class="px-6 py-3 text-xs font-medium tracking-wider text-left text-white uppercase">
          {{ __('messages.user') }}
        </th>
        <th class="px-6 py-3 text-xs font-medium tracking-wider text-left text-white uppercase">
          {{ __('messages.late_application') }}
        </th>
        <th class="px-6 py-3 text-xs font-medium tracking-wider text-left text-white uppercase">
          {{ __('messages.title') }}
        </th>
        <th class="px-6 py-3 text-xs font-medium tracking-wider text-left text-white uppercase">
          {{ __('messages.message') }}
        </th>
        <th class="px-6 py-3 text-xs font-medium tracking-wider text-left text-white uppercase">
          {{ __('messages.type') }}
        </th>
        <th class="px-6 py-3 text-xs font-medium tracking-wider text-left text-white uppercase">
          {{ __('messages.is_read') }}
        </th>
        <th class="px-6 py-3 text-xs font-medium tracking-wider text-left text-white uppercase">
          {{ __('messages.created_at') }}
        </th>
                <th class="px-6 py-3 text-xs font-medium tracking-wider text-left text-white uppercase">
                  {{ __('messages.actions') }}
                </th>
              </tr>
            </thead>
            <tbody class="bg-white divide-y divide-gray-200">
              @forelse($notifications as $item)
                <tr class="hover:bg-gray-50 transition-colors duration-200">
                  
          <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
            @if($item->user)
              <div class="flex items-center space-x-3">
                @if($item->user->profile_image || $item->user->avatar || $item->user->image)
                  <img class="w-8 h-8 rounded-full object-cover border border-gray-200" 
                       src="{{ asset('storage/' . ($item->user->profile_image ?? $item->user->avatar ?? $item->user->image)) }}" 
                       alt="{{ $item->user->name }}"
                       onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                  <div class="hidden w-8 h-8 bg-gray-200 rounded-full items-center justify-center">
                    <svg class="w-4 h-4 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
                    </svg>
                  </div>
                @else
                  <div class="w-8 h-8 bg-gradient-to-br from-blue-100 to-blue-200 rounded-full flex items-center justify-center">
                    <span class="text-blue-600 font-medium text-xs">{{ substr($item->user->name, 0, 1) }}</span>
                  </div>
                @endif
                <div class="flex flex-col">
                  <div class="text-sm font-medium text-gray-900">{{ $item->user->name }}</div>
                  <div class="text-sm text-gray-500">{{ $item->user->email }}</div>
                </div>
              </div>
            @else
              {{ $item->user_id }}
            @endif
          </td>
          <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
            @if($item->late_application)
              <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-blue-100 text-blue-800">
                {{ $item->late_application->name ?? $item->late_application->title ?? $item->late_application_id }}
              </span>
            @else
              {{ $item->late_application_id }}
            @endif
          </td>
          <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900 font-medium">
            <div class="flex items-center space-x-3">
              
              <span>{{ $item->title }}</span>
            </div>
          </td>
          <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
            {{ $item->message ?? '-' }}
          </td>
          <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
            {{ $item->type ?? '-' }}
          </td>
          <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
            {{ $item->is_read ?? '-' }}
          </td>
          <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
            {{ $item->created_at ? $item->created_at->format('M d, Y') : '-' }}
          </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm font-medium">
                    <div class="flex items-center space-x-2">
                      
                        <a href="/admin/notifications/edit/{{ $item->id }}" class="text-indigo-600 hover:text-indigo-900 transition-colors duration-200" title="{{ __('messages.edit') }}">
                          <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"></path>
                          </svg>
                        </a>
                      
                      <button onclick="confirmDelete('{{ $item->id }}')" class="text-red-600 hover:text-red-900 transition-colors duration-200" title="{{ __('messages.delete') }}">
                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"></path>
                        </svg>
                      </button>
                    </div>
                  </td>
                </tr>
              @empty
                <tr>
                  <td colspan="8" class="px-6 py-12 text-center">
                    <div class="flex flex-col items-center justify-center space-y-4">
                      <div class="w-16 h-16 bg-gray-100 rounded-full flex items-center justify-center">
                        <svg class="w-8 h-8 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
                        </svg>
                      </div>
                      <div class="text-center">
                        <p class="text-sm text-gray-500 font-medium">{{ __('messages.no_records_found') }}</p>
                        <p class="text-xs text-gray-400 mt-1">No notifications have been added yet</p>
                      </div>
                    </div>
                  </td>
                </tr>
              @endforelse
            </tbody>
          </table>
        </div>

        <!-- Pagination -->
        @if(isset($notifications) && method_exists($notifications, 'links'))
          <div class="px-6 py-4 bg-gray-50 border-t border-gray-200">
            {{ $notifications->links() }}
          </div>
        @endif
      </div>
    </div>

    <!-- Image Modal -->
    <div id="imageModal" class="fixed inset-0 bg-black bg-opacity-75 hidden z-50 flex items-center justify-center p-4" onclick="hideImageModal()">
      <div class="relative max-w-4xl max-h-full">
        <button onclick="hideImageModal()" class="absolute -top-10 right-0 text-white hover:text-gray-300 text-2xl font-bold">&times;</button>
        <img id="modalImage" src="" alt="" class="max-w-full max-h-full rounded-lg shadow-2xl">
        <div id="modalCaption" class="text-white text-center mt-4 text-lg"></div>
      </div>
    </div>

    <!-- Delete Confirmation Modal -->
    <div id="deleteModal" class="fixed inset-0 bg-gray-600 bg-opacity-50 hidden z-40 flex items-center justify-center p-4">
      <div class="bg-white rounded-lg shadow-xl max-w-md w-full p-6">
        <div class="flex items-center justify-center w-12 h-12 mx-auto bg-red-100 rounded-full mb-4">
          <svg class="w-6 h-6 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-2.5L13.732 4c-.77-.833-1.964-.833-2.732 0L3.732 16.5c-.77.833.192 2.5 1.732 2.5z"></path>
          </svg>
        </div>
        <h3 class="text-lg font-medium text-gray-900 text-center mb-2">{{ __('messages.confirm_delete') }}</h3>
        <p class="text-sm text-gray-500 text-center mb-6">{{ __('messages.delete_warning') }}</p>
        <div class="flex justify-center space-x-4">
          <button onclick="hideDeleteModal()" class="px-4 py-2 text-sm font-medium text-gray-700 bg-gray-200 rounded-md hover:bg-gray-300 focus:outline-none focus:ring-2 focus:ring-gray-500">
            {{ __('messages.cancel') }}
          </button>
          <form id="deleteForm" method="POST" style="display: inline;">
            @csrf
            @method('DELETE')
            <button type="submit" class="px-4 py-2 text-sm font-medium text-white bg-red-600 rounded-md hover:bg-red-700 focus:outline-none focus:ring-2 focus:ring-red-500">
              {{ __('messages.delete') }}
            </button>
          </form>
        </div>
      </div>
    </div>

    <script>
    function showImageModal(src, caption) {
      document.getElementById('imageModal').classList.remove('hidden');
      document.getElementById('modalImage').src = src;
      document.getElementById('modalCaption').textContent = caption;
      document.body.style.overflow = 'hidden';
    }

    function hideImageModal() {
      document.getElementById('imageModal').classList.add('hidden');
      document.body.style.overflow = 'auto';
    }

    function confirmDelete(id) {
      document.getElementById('deleteModal').classList.remove('hidden');
      document.getElementById('deleteForm').action = '/admin/notifications/' + id;
      document.body.style.overflow = 'hidden';
    }

    function hideDeleteModal() {
      document.getElementById('deleteModal').classList.add('hidden');
      document.body.style.overflow = 'auto';
    }

    // Close modals on escape key
    document.addEventListener('keydown', function(e) {
      if (e.key === 'Escape') {
        hideImageModal();
        hideDeleteModal();
      }
    });
    </script>
  
</x-app-layout>
