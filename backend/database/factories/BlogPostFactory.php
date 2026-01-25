<?php

namespace Database\Factories;

use App\Models\User;
use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Str;

/**
 * @extends \Illuminate\Database\Eloquent\Factories\Factory<\App\Models\BlogPost>
 */
class BlogPostFactory extends Factory
{
    public function definition(): array
    {
        $title = fake()->sentence(4);
        $published = fake()->boolean(70); // 70% kans op published
        $hasImage = fake()->boolean(40); // 40% kans op een afbeelding

        // Prefer placehold.co over via.placeholder.com (often blocked / DNS issues).
        $featuredImage = $hasImage
            ? ('https://placehold.co/1200x630/png?text=' . rawurlencode(fake()->words(2, true)))
            : null;

        return [
            'title' => $title,
            'slug' => Str::slug($title) . '-' . fake()->unique()->numberBetween(1000, 9999),
            'excerpt' => fake()->paragraph(2),
            'content' => fake()->paragraphs(5, true),
            'featured_image' => $featuredImage,
            'author_id' => User::factory(),
            'status' => $published ? 'published' : 'draft',
            'published_at' => $published ? fake()->dateTimeBetween('-1 year', 'now') : null,
        ];
    }

    public function published(): static
    {
        return $this->state(fn (array $attributes) => [
            'status' => 'published',
            'published_at' => fake()->dateTimeBetween('-1 year', 'now'),
        ]);
    }

    public function draft(): static
    {
        return $this->state(fn (array $attributes) => [
            'status' => 'draft',
            'published_at' => null,
        ]);
    }
}