<?php
  
  namespace App\Models;
  
  use Illuminate\Support\Str;
  use Illuminate\Database\Eloquent\Factories\HasFactory;
  use Illuminate\Database\Eloquent\Model;
  
  use Illuminate\Database\Eloquent\Concerns\HasUuids;
  
  class AppNotification extends Model
  {
      use HasUuids, HasFactory;
  
      protected $table = 'app_notifications';
      public $incrementing = false;
      protected $keyType = 'string';

      protected $fillable = ['user_id', 'late_application_id', 'title', 'message', 'type', 'is_read'];
  
      protected $casts = [
          'id' => 'string',
        'user_id' => 'string',
        'late_application_id' => 'string',
        'created_at' => 'datetime',
        'updated_at' => 'datetime'
      ];
      
      public static function boot() {
        parent::boot();

        static::creating(function ($model) {
            if (!$model->id) {
                $model->id = Str::uuid()->toString();
            }
        });
      }
  
      
    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function lateApplication()
    {
        return $this->belongsTo(LateApplication::class);
    }
  }