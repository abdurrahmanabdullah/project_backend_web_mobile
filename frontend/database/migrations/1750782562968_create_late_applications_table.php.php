<?php
  
  use Illuminate\Database\Migrations\Migration;
  use Illuminate\Database\Schema\Blueprint;
  use Illuminate\Support\Facades\Schema;
  
  return new class extends Migration
  {
      public function up(): void
      {
          Schema::create('late_applications', function (Blueprint $table) {
              $table->uuid('id')->primary();
            $table->uuid('user_id');
            $table->string('date');
            $table->text('reason');
            $table->uuid('status_id');
              $table->timestamps();
            $table->softDeletes();
          });
      }
  
      public function down(): void
      {
          Schema::dropIfExists('late_applications');
      }
  };