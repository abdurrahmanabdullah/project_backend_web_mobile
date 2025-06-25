<?php
  
  namespace App\Models;
  
  use Illuminate\Support\Str;
  use Illuminate\Database\Eloquent\Factories\HasFactory;
  use Illuminate\Database\Eloquent\Model;
  use Illuminate\Database\Eloquent\SoftDeletes;
  use Illuminate\Database\Eloquent\Concerns\HasUuids;
  
  class WorkSchedule extends Model
  {
      use HasUuids, HasFactory, SoftDeletes;
  
      protected $table = 'work_schedules';
      public $incrementing = false;
      protected $keyType = 'string';

      protected $fillable = ['name', 'start_time', 'end_time', 'break_duration_minutes'];
  
      protected $casts = [
          'id' => 'string',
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
  
      
    public function users()
    {
        return $this->hasMany(User::class);
    }
  }