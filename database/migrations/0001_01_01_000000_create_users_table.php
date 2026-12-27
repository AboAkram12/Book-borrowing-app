<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('users', function (Blueprint $table) {
            $table->id();
            $table->string('first_name', 60);
            $table->string('last_name', 60);
            // $table->string('email')->unique();
            $table->string('phone', 20)->unique();
            $table->string('password');
            $table->enum('role', ['borrower', 'owner'])->default('borrower');
            // $table->enum('locale', ['ar', 'en'])->default('ar');
            // $table->string('address')->nullable();
            // $table->string('payment_info')->nullable();
            $table->rememberToken();
            $table->timestamps();
        });

        // Schema::create('personal_access_tokens', function (Blueprint $table) {
            // $table->id();
            // $table->morphs('tokenable');
            // $table->string('name');
            // $table->string('token', 64)->unique();
            // $table->text('abilities')->nullable();
            // $table->timestamp('last_used_at')->nullable();
            // $table->timestamp('expires_at')->nullable();
            // $table->timestamps();
        // });
    }

    public function down(): void
    {
        Schema::dropIfExists('personal_access_tokens');
        Schema::dropIfExists('users');
    }
};
