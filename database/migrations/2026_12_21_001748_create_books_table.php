<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('books', function (Blueprint $table) {
            $table->id();
            $table->foreignId('category_id')->constrained('categories')->cascadeOnDelete();
            $table->string('title');
            $table->string('author');
            $table->unsignedInteger('quantity')->default(0);
            $table->decimal('price', 10, 2);
            $table->text('description')->nullable();
            $table->timestamps();

            $table->index(['category_id', 'quantity']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('books');
    }
};
