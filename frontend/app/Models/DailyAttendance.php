<?php
  
  namespace App\Models;
  
  use Illuminate\Support\Str;
  use Illuminate\Database\Eloquent\Factories\HasFactory;
  use Illuminate\Database\Eloquent\Model;
  use Illuminate\Database\Eloquent\SoftDeletes;
  use Illuminate\Database\Eloquent\Concerns\HasUuids;
  
  class DailyAttendance extends Model
  {
      use HasUuids, HasFactory, SoftDeletes;
  
      protected $table = 'daily_attendances';
      public $incrementing = false;
      protected $keyType = 'string';

      protected $fillable = ['user_id', 'date', 'status', 'check_in_time', 'check_out_time'];
  
      protected $casts = [
          'id' => 'string',
        'user_id' => 'string',
        'created_at' => 'datetime',
        'updated_at' => 'datetime',
        'deleted_at' => 'datetime'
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
  }