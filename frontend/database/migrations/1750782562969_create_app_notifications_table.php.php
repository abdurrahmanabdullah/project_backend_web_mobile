<?php
  
  use Illuminate\Database\Migrations\Migration;
  use Illuminate\Database\Schema\Blueprint;
  use Illuminate\Support\Facades\Schema;
  
  return new class extends Migration
  {
      public function up(): void
      {
          Schema::create('app_notifications', function (Blueprint $table) {
              $table->uuid('id')->primary();
            $table->uuid('user_id');
            $table->uuid('late_application_id')->nullable();
            $table->string('title', 255);
            $table->text('message');
            $table->string('type', 50);
            $table->string('is_read')->default(false);
              $table->timestamps();
          });
      }
  
      public function down(): void
      {
          Schema::dropIfExists('app_notifications');
      }
  };