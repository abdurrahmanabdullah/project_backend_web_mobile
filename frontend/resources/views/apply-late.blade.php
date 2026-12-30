<x-layout title="Apply late">
    <form class="card form" method="post">
        @csrf
        <x-field name="date" label="Date" type="date" :value="today()->toDateString()" />
        <x-field name="reason" label="Reason" type="textarea" maxlength="2000" />
        <div><button class="button">Send application</button></div>
    </form>
</x-layout>
