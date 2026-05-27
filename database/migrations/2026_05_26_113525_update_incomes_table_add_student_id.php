<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('incomes', function (Blueprint $table) {

            // 1. student_name remove (if exists)
            if (Schema::hasColumn('incomes', 'student_name')) {
                $table->dropColumn('student_name');
            }

            // 2. student_id add
            $table->unsignedBigInteger('student_id')->after('id');

            // 3. foreign key
            $table->foreign('student_id')
                  ->references('id')
                  ->on('students')
                  ->onDelete('cascade');
        });
    }

    public function down(): void
    {
        Schema::table('incomes', function (Blueprint $table) {

            $table->dropForeign(['student_id']);
            $table->dropColumn('student_id');

            $table->string('student_name')->nullable();
        });
    }
};