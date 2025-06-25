<x-app-layout type="admin">

@section('meta')
    <title>{{ __('messages.dashboard') }}</title>
    <meta name="description" content="{{ __('messages.admin_dashboard_overview') }}">
@endsection





      <div class="mb-8">
        <div class="overflow-hidden bg-white rounded-lg shadow-lg">
          <div class="px-6 py-4 border-b border-gray-200 bg-gradient-to-r from-cyan-50 to-blue-50">
            <h3 class="text-lg font-semibold text-[#203656]">
              {{ __('messages.recent_attendances') }}
            </h3>
          </div>
  
          <div class="overflow-x-auto">
            <table class="min-w-full divide-y divide-gray-200">
              <thead class="bg-gradient-to-r from-cyan-600 to-blue-600">
                <tr>
                  
            <th class="px-6 py-3 text-xs font-medium tracking-wider text-left text-gray-100 uppercase">
              {{ __('messages.date') }}
            </th>

            <th class="px-6 py-3 text-xs font-medium tracking-wider text-left text-gray-100 uppercase">
              {{ __('messages.status') }}
            </th>

            <th class="px-6 py-3 text-xs font-medium tracking-wider text-left text-gray-100 uppercase">
              {{ __('messages.check_in_time') }}
            </th>

            <th class="px-6 py-3 text-xs font-medium tracking-wider text-left text-gray-100 uppercase">
              {{ __('messages.check_out_time') }}
            </th>
                </tr>
              </thead>
              <tbody class="bg-white divide-y divide-gray-200">
                @forelse($recentAttendances as $item)
                  <tr class="hover:bg-gradient-to-r hover:from-gray-50 hover:to-blue-50 transition-all duration-200 cursor-pointer">
                    
            <td class="px-6 py-4 whitespace-nowrap text-sm text-[#203656] font-medium">
              {{ $item->date }}
            </td>

            <td class="px-6 py-4 whitespace-nowrap text-sm">
              @if($item->status == 'present')
                <span class="inline-flex px-2 py-1 text-xs font-semibold text-green-800 bg-green-100 rounded-full">
                  <svg class="w-3 h-3 mr-1" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd"></path>
                  </svg>
                  Present
                </span>
              @elseif($item->status == 'absent')
                <span class="inline-flex px-2 py-1 text-xs font-semibold text-red-800 bg-red-100 rounded-full">
                  <svg class="w-3 h-3 mr-1" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M4.293 4.293a1 1 0 011.414 0L10 8.586l4.293-4.293a1 1 0 111.414 1.414L11.414 10l4.293 4.293a1 1 0 01-1.414 1.414L10 11.414l-4.293 4.293a1 1 0 01-1.414-1.414L8.586 10 4.293 5.707a1 1 0 010-1.414z" clip-rule="evenodd"></path>
                  </svg>
                  Absent
                </span>
              @elseif($item->status == 'late')
                <span class="inline-flex px-2 py-1 text-xs font-semibold text-orange-800 bg-orange-100 rounded-full">
                  <svg class="w-3 h-3 mr-1" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M8.257 3.099c.765-1.36 2.722-1.36 3.486 0l5.58 9.92c.75 1.334-.213 2.98-1.742 2.98H4.42c-1.53 0-2.493-1.646-1.743-2.98l5.58-9.92zM11 13a1 1 0 11-2 0 1 1 0 012 0zm-1-8a1 1 0 00-1 1v3a1 1 0 002 0V6a1 1 0 00-1-1z" clip-rule="evenodd"></path>
                  </svg>
                  Late
                </span>
              @elseif($item->status == 'pending')
                <span class="inline-flex px-2 py-1 text-xs font-semibold text-yellow-800 bg-yellow-100 rounded-full">
                  <svg class="w-3 h-3 mr-1" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm1-12a1 1 0 10-2 0v4a1 1 0 00.293.707l2.828 2.829a1 1 0 101.415-1.415L11 9.586V6z" clip-rule="evenodd"></path>
                  </svg>
                  Pending
                </span>
              @elseif($item->status == 'approved')
                <span class="inline-flex px-2 py-1 text-xs font-semibold text-green-800 bg-green-100 rounded-full">
                  <svg class="w-3 h-3 mr-1" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd"></path>
                  </svg>
                  Approved
                </span>
              @elseif($item->status == 'rejected')
                <span class="inline-flex px-2 py-1 text-xs font-semibold text-red-800 bg-red-100 rounded-full">
                  <svg class="w-3 h-3 mr-1" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M4.293 4.293a1 1 0 011.414 0L10 8.586l4.293-4.293a1 1 0 111.414 1.414L11.414 10l4.293 4.293a1 1 0 01-1.414 1.414L10 11.414l-4.293 4.293a1 1 0 01-1.414-1.414L8.586 10 4.293 5.707a1 1 0 010-1.414z" clip-rule="evenodd"></path>
                  </svg>
                  Rejected
                </span>
              @else
                <span class="inline-flex px-2 py-1 text-xs font-semibold text-gray-800 bg-gray-100 rounded-full">
                  {{ ucfirst($item->status) }}
                </span>
              @endif
            </td>

            <td class="px-6 py-4 whitespace-nowrap text-sm text-[#203656]">
              @if($item->check_in_time)
                <div class="flex items-center space-x-2">
                  <svg class="w-4 h-4 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                  </svg>
                  <span class="font-mono text-sm">{{ $item->check_in_time }}</span>
                </div>
              @else
                <span class="text-gray-400">--:--</span>
              @endif
            </td>

            <td class="px-6 py-4 whitespace-nowrap text-sm text-[#203656]">
              @if($item->check_out_time)
                <div class="flex items-center space-x-2">
                  <svg class="w-4 h-4 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                  </svg>
                  <span class="font-mono text-sm">{{ $item->check_out_time }}</span>
                </div>
              @else
                <span class="text-gray-400">--:--</span>
              @endif
            </td>
                  </tr>
                @empty
                  <tr>
                    <td colspan="4" class="px-6 py-12 text-center">
                      <div class="flex flex-col items-center justify-center space-y-4">
                        <div class="w-16 h-16 bg-gray-100 rounded-full flex items-center justify-center">
                          <svg class="w-8 h-8 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                          </svg>
                        </div>
                        <div class="text-center">
                          <p class="text-sm text-gray-500 font-medium">{{ __('messages.no_records_found') }}</p>
                          <p class="text-xs text-gray-400 mt-1">No attendance records found</p>
                        </div>
                      </div>
                    </td>
                  </tr>
                @endforelse
              </tbody>
            </table>
          </div>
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
  
      // Close modal on escape key
      document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape') {
          hideImageModal();
        }
      });
      </script>


      <div class="mb-8">
        <div class="overflow-hidden bg-white rounded-lg shadow-lg">
          <div class="px-6 py-4 border-b border-gray-200 bg-gradient-to-r from-cyan-50 to-blue-50">
            <h3 class="text-lg font-semibold text-[#203656]">
              {{ __('messages.recent_users') }}
            </h3>
          </div>
  
          <div class="overflow-x-auto">
            <table class="min-w-full divide-y divide-gray-200">
              <thead class="bg-gradient-to-r from-cyan-600 to-blue-600">
                <tr>
                  
            <th class="px-6 py-3 text-xs font-medium tracking-wider text-left text-gray-100 uppercase">
              {{ __('messages.name') }}
            </th>

            <th class="px-6 py-3 text-xs font-medium tracking-wider text-left text-gray-100 uppercase">
              {{ __('messages.email') }}
            </th>

            <th class="px-6 py-3 text-xs font-medium tracking-wider text-left text-gray-100 uppercase">
              {{ __('messages.username') }}
            </th>

            <th class="px-6 py-3 text-xs font-medium tracking-wider text-left text-gray-100 uppercase">
              {{ __('messages.role') }}
            </th>

            <th class="px-6 py-3 text-xs font-medium tracking-wider text-left text-gray-100 uppercase">
              {{ __('messages.is_active') }}
            </th>

            <th class="px-6 py-3 text-xs font-medium tracking-wider text-left text-gray-100 uppercase">
              {{ __('messages.created_at') }}
            </th>
                </tr>
              </thead>
              <tbody class="bg-white divide-y divide-gray-200">
                @forelse($recentUsers as $item)
                  <tr class="hover:bg-gradient-to-r hover:from-gray-50 hover:to-blue-50 transition-all duration-200 cursor-pointer">
                    
            <td class="px-6 py-4 whitespace-nowrap text-sm text-[#203656] font-medium">
              <span>{{ $item->name }}</span>
            </td>

            <td class="px-6 py-4 whitespace-nowrap text-sm text-[#203656]">
              {{ $item->email }}
            </td>

            <td class="px-6 py-4 whitespace-nowrap text-sm text-[#203656]">
              {{ $item->username }}
            </td>

            <td class="px-6 py-4 whitespace-nowrap text-sm text-[#203656]">
              {{ $item->role }}
            </td>

            <td class="px-6 py-4 whitespace-nowrap text-sm text-[#203656]">
              {{ $item->is_active }}
            </td>

            <td class="px-6 py-4 whitespace-nowrap max-w-[150px] truncate text-[#203656]">
              {{ $item->created_at ? $item->created_at->format('M d, Y H:i') : '' }}
            </td>
                  </tr>
                @empty
                  <tr>
                    <td colspan="6" class="px-6 py-12 text-center">
                      <div class="flex flex-col items-center justify-center space-y-4">
                        <div class="w-16 h-16 bg-gray-100 rounded-full flex items-center justify-center">
                          <svg class="w-8 h-8 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197m13.5-9a2.5 2.5 0 11-5 0 2.5 2.5 0 015 0z"></path>
                          </svg>
                        </div>
                        <div class="text-center">
                          <p class="text-sm text-gray-500 font-medium">{{ __('messages.no_records_found') }}</p>
                          <p class="text-xs text-gray-400 mt-1">No employees have been registered yet</p>
                        </div>
                      </div>
                    </td>
                  </tr>
                @endforelse
              </tbody>
            </table>
          </div>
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
  
      // Close modal on escape key
      document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape') {
          hideImageModal();
        }
      });
      </script>
</x-app-layout>
