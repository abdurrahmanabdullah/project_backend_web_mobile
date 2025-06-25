<?php
  
  namespace App\Models;
  
  use Illuminate\Support\Str;
  use Illuminate\Database\Eloquent\Factories\HasFactory;
  use Illuminate\Database\Eloquent\Model;
  use Illuminate\Database\Eloquent\SoftDeletes;
  use Illuminate\Database\Eloquent\Concerns\HasUuids;
  
  class Designation extends Model
  {
      use HasUuids, HasFactory, SoftDeletes;
  
      protected $table = 'designations';
      public $incrementing = false;
      protected $keyType = 'string';

      protected $fillable = ['department_id', 'name'];
  
      protected $casts = [
          'id' => 'string',
        'department_id' => 'string',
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

    public function department()
    {
        return $this->belongsTo(Department::class);
    }
  }