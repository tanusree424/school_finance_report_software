<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('payrolls', function (Blueprint $table) {

            $table->unsignedBigInteger('employee_id')->nullable()->after('id');

            $table->string('staff_no')->nullable()->after('employee_name');

            $table->string('department')->nullable()->after('staff_no');

            $table->decimal('paye', 12, 2)->default(0)->after('deduction');

            $table->decimal('nhif', 12, 2)->default(0)->after('paye');

            $table->decimal('nssf', 12, 2)->default(0)->after('nhif');

            $table->decimal('housing_levy', 12, 2)->default(0)->after('nssf');

            $table->string('status')->default('pending')->after('net_salary');

            $table->string('payroll_month')->nullable()->after('status');

            $table->date('payment_date')->nullable()->after('payroll_month');

        });
    }

    public function down(): void
    {
        Schema::table('payrolls', function (Blueprint $table) {

            $table->dropColumn([
                'employee_id',
                'staff_no',
                'department',
                'paye',
                'nhif',
                'nssf',
                'housing_levy',
                'status',
                'payroll_month',
                'payment_date'
            ]);

        });
    }
};
