<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Income extends Model
{
    protected $fillable = [
        'student_id',
        'student_name',
        'fee_type',
        'payment_method',
        'amount',
        'payment_date',
        'status',
        'void_reason',
        'created_by',
        'updated_by'
    ];


    public function student()
{
    return $this->belongsTo(Student::class);
}
}
