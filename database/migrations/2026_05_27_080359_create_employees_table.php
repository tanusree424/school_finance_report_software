<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('employees', function (Blueprint $table) {

            $table->id();

            // BASIC INFO
            $table->string('employee_no')->unique();

            $table->string('first_name');
            $table->string('last_name');

            $table->string('gender')->nullable();

            $table->date('date_of_birth')->nullable();

            // CONTACT
            $table->string('phone')->nullable();

            $table->string('email')->nullable();

            $table->text('address')->nullable();

            // JOB INFO
            $table->string('department')->nullable();

            $table->string('designation')->nullable();

            $table->date('joining_date')->nullable();

            $table->string('employment_type')->nullable();
            // Permanent / Contract / Casual

            // PAYROLL INFO
            $table->decimal('basic_salary', 12, 2)->default(0);

            $table->string('bank_name')->nullable();

            $table->string('bank_account_no')->nullable();

            $table->string('kra_pin')->nullable();

            $table->string('nhif_no')->nullable();

            $table->string('nssf_no')->nullable();

            // SYSTEM
            $table->string('status')->default('active');

            $table->string('photo')->nullable();

            $table->timestamps();

        });
    }

    public function down(): void
    {
        Schema::dropIfExists('employees');
    }
};
