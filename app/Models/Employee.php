<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Employee extends Model
 {

 protected $guarded = [];
//     protected $fillable = [

//         'employee_no',
//         'first_name',
//         'last_name',
//         'designation',
//         'department',
//         'phone',
//         'email',
//         'basic_salary',
//         'joining_date',
//         'status'
//     ];

    public function payrolls()
    {
        return $this->hasMany(Payroll::class);
    }
}