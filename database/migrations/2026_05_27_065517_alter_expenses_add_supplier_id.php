<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
      Schema::table('expenses', function (Blueprint $table) {

    $table->unsignedBigInteger('supplier_id')
        ->nullable()
        ->after('category');

    $table->foreign('supplier_id')
        ->references('id')
        ->on('suppliers')
        ->nullOnDelete();

    $table->dropColumn('supplier_name');
});
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        //
    }
};
