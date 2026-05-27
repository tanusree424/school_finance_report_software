<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('incomes', function (Blueprint $table) {

            $table->string('status', 20)
                  ->default('active')
                  ->after('amount');

            $table->text('void_reason')
                  ->nullable()
                  ->after('status');

            $table->unsignedBigInteger('created_by')
                  ->nullable()
                  ->after('void_reason');

            $table->unsignedBigInteger('updated_by')
                  ->nullable()
                  ->after('created_by');
        });
    }

    public function down(): void
    {
        Schema::table('incomes', function (Blueprint $table) {

            $table->dropColumn([
                'status',
                'void_reason',
                'created_by',
                'updated_by'
            ]);
        });
    }
};