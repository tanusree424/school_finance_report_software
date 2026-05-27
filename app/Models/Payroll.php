<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Payroll extends Model
{
    protected $fillable = [

        'payroll_no',
        'employee_id',
        'employee_name',
        'staff_no',
        'department',
        'designation',

        'basic_salary',
        'bonus',
        'allowance',
        'overtime',

        'deduction',
        'paye',
        'nhif',
        'nssf',
        'housing_levy',

        'gross_salary',
        'net_salary',

        'status',
        'remarks',

        'created_by',
        'approved_by',
        'approved_at',

        'payroll_month',
        'payment_date',
        'payment_method',
        'bank_reference'
    ];

    public function employee()
    {
        return $this->belongsTo(Employee::class);
    }
}