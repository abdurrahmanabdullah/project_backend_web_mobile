<?php
  
  use Illuminate\Database\Migrations\Migration;
  use Illuminate\Database\Schema\Blueprint;
  use Illuminate\Support\Facades\Schema;
  
  return new class extends Migration
  {
      public function up(): void
      {
          Schema::create('daily_attendances', function (Blueprint $table) {
              $table->uuid('id')->primary();
            $table->uuid('user_id');
            $table->string('date');
            $table->string('status');
            $table->string('check_in_time')->nullable();
            $table->string('check_out_time')->nullable();
              $table->timestamps();
            $table->softDeletes();
          });
      }
  
      public function down(): void
      {
          Schema::dropIfExists('daily_attendances');
      }
  };