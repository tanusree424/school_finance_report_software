<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('payrolls', function (Blueprint $table) {

            // NEW COLUMN
            $table->decimal('basic_salary', 12, 2)
                ->default(0)
                ->after('department');

        });

        // COPY OLD DATA
        DB::statement("
            UPDATE payrolls
            SET basic_salary = salary
        ");

        Schema::table('payrolls', function (Blueprint $table) {

            // REMOVE OLD COLUMN
            $table->dropColumn('salary');

        });
    }

    public function down(): void
    {
        Schema::table('payrolls', function (Blueprint $table) {

            $table->decimal('salary', 12, 2)
                ->default(0);

        });

        DB::statement("
            UPDATE payrolls
            SET salary = basic_salary
        ");

        Schema::table('payrolls', function (Blueprint $table) {

            $table->dropColumn('basic_salary');

        });
    }
};