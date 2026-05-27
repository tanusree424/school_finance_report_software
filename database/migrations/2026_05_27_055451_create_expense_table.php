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
        Schema::create('expenses', function (Blueprint $table) {

            $table->id();

            $table->string('voucher_no')->nullable();

            $table->string('expense_title');

            $table->string('category')->nullable();

            $table->string('supplier_name')->nullable();

            $table->string('recipient_type')->nullable();

            $table->string('payment_method')->nullable();

            $table->string('reference_no')->nullable();

            $table->string('cash_book')->nullable();

            $table->string('currency')->default('KES');

            $table->text('description')->nullable();

            $table->decimal('amount', 12, 2);

            $table->date('expense_date');

            $table->enum('status', [
                'pending',
                'approved',
                'paid',
                'void'
            ])->default('pending');

            $table->string('attachment')->nullable();

            $table->unsignedBigInteger('created_by')->nullable();

            $table->unsignedBigInteger('updated_by')->nullable();

            $table->softDeletes();

            $table->timestamps();

            // Foreign Keys

            $table->foreign('created_by')
                ->references('id')
                ->on('users')
                ->nullOnDelete();

            $table->foreign('updated_by')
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
        Schema::dropIfExists('expenses');
    }
};