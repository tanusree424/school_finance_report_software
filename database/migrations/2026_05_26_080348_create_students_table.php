<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run migrations
     */
    public function up(): void
    {
        Schema::create('students', function (Blueprint $table) {

            $table->id();

            $table->string('name');

            $table->string('admission_no')->unique();

            /*
            =========================
            GRADE FOREIGN KEY
            =========================
            */

            $table->foreignId('grade_id')
                  ->constrained('grades')
                  ->onDelete('cascade')
                  ->onUpdate('cascade');

            $table->string('guardian_name')->nullable();

            $table->string('phone')->nullable();

            $table->enum('boarding_status', [

                'Day',
                'Boarding'

            ])->default('Day');

            $table->timestamps();

        });
    }

    /**
     * Reverse migrations
     */
    public function down(): void
    {
        Schema::dropIfExists('students');
    }
};