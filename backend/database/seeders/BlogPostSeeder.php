<?php

namespace Database\Seeders;

use App\Models\BlogPost;
use App\Models\User;
use Illuminate\Database\Seeder;

class BlogPostSeeder extends Seeder
{
    public function run(): void
    {
        $users = User::all();
        
        if ($users->isEmpty()) {
            $users = User::factory(5)->create();
        }

        BlogPost::factory(20)
            ->recycle($users)
            ->published()
            ->create();

        BlogPost::factory(5)
            ->recycle($users)
            ->draft()
            ->create();

        $this->command->info('BlogPosts seeded successfully!');
    }
}