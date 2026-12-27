<?php

namespace Database\Seeders;

use App\Models\Category;
use App\Models\User;
use Illuminate\Database\Seeder;

class LibraryOwnerSeeder extends Seeder
{
    public function run(): void
    {
        User::updateOrCreate(
            ['phone' => '0999000000'],
            [
                'first_name' => 'صاحب',
                'last_name' => 'المكتبة',
                // 'email' => 'owner@library.local',
                'password' => 'Owner@12345', // يُشفّر تلقائياً عبر cast 'hashed'
                'role' => 'owner',
                // 'locale' => 'ar',
            ]
        );

        foreach (['البرمجة', 'الذكاء الاصطناعي', 'الأدب', 'التاريخ'] as $name) {
            Category::firstOrCreate(['name' => $name]);
        }
    }
}
