<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Guardian extends Model
{
    protected $fillable = [
        'student_id',
        'name',
        'phone',
        'email'
    ];

    public function student()
    {
        return $this->belongsTo(Student::class);
    }
}

