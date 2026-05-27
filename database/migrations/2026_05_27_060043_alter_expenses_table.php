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

            // Expense Group
            $table->string('expense_group')
                ->nullable()
                ->after('reference_no');

            // Delivery Note Number
            $table->string('delivery_note_no')
                ->nullable()
                ->after('expense_group');

            // Approved By
            $table->unsignedBigInteger('approved_by')
                ->nullable()
                ->after('updated_by');

            // Approved DateTime
            $table->timestamp('approved_at')
                ->nullable()
                ->after('approved_by');

            // Foreign Key
            $table->foreign('approved_by')
                ->references('id')
                ->on('users')
                ->nullOnDelete();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('expenses', function (Blueprint $table) {

            $table->dropForeign(['approved_by']);

            $table->dropColumn([
                'expense_group',
                'delivery_note_no',
                'approved_by',
                'approved_at'
            ]);
        });
    }
};