<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use App\Models\Guardian;

class Student extends Model
{
    protected $fillable = [
        'first_name',
        'last_name',
        'admission_no',
        'grade_id',
        'guardian_name',
        'phone',
        'boarding_status'
    ];

    public function guardians()
{
    return $this->hasMany(Guardian::class);
}
}