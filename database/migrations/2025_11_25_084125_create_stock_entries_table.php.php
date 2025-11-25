<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up()
    {
        Schema::create('stock_entries', function (Blueprint $table) {
            $table->id();
            $table->bigInteger('stock_no')->unsigned();
            $table->string('item_code');
            $table->string('item_name');
            $table->integer('quantity')->default(0);
            $table->string('location')->nullable();
            $table->foreignId('store_id')->constrained('stores')->onDelete('cascade');
            $table->date('in_stock_date')->nullable();
            $table->enum('status', ['Pending','In-Stock','Cancelled'])->default('Pending');
            $table->timestamps();

            // composite unique optional if desired:
            $table->unique(['stock_no']);
        });
    }

    public function down()
    {
        Schema::dropIfExists('stock_entries');
    }
};
