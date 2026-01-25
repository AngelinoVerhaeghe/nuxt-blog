<?php

namespace App\Http\Resources\V1;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;
use Illuminate\Support\Facades\Storage;

class BlogPostResource extends JsonResource
{
    /**
     * Transform the resource into an array.
     *
     * @return array<string, mixed>
     */
    public function toArray(Request $request): array
    {
        $featuredImagePath = $this->featured_image;
        $featuredImageUrl = null;

        if ($featuredImagePath) {
            if (str_starts_with($featuredImagePath, 'http')) {
                $featuredImageUrl = $featuredImagePath;

                // Some environments can't resolve via.placeholder.com. Rewrite to placehold.co.
                if (str_contains($featuredImageUrl, 'via.placeholder.com')) {
                    $urlParts = parse_url($featuredImageUrl) ?: [];
                    $path = $urlParts['path'] ?? '';

                    $width = 1200;
                    $height = 630;
                    if (preg_match('~/(\d+)x(\d+)\.png~', $path, $m)) {
                        $width = (int) $m[1];
                        $height = (int) $m[2];
                    }

                    $query = [];
                    parse_str($urlParts['query'] ?? '', $query);
                    $text = isset($query['text']) ? (string) $query['text'] : 'image';

                    $featuredImageUrl = sprintf(
                        'https://placehold.co/%dx%d/png?text=%s',
                        $width,
                        $height,
                        rawurlencode(urldecode($text)),
                    );
                }
            } else {
                // Storage::url() uses the default public disk URL (typically /storage/...).
                $featuredImageUrl = Storage::url($featuredImagePath);
            }
        }

        return [
            'id' => $this->id,
            'title' => $this->title,
            'slug' => $this->slug,
            'excerpt' => $this->excerpt,
            'content' => $this->content,

            // Stored path (e.g. "blog/xyz.jpg") or external URL if you set it that way.
            'featured_image' => $featuredImagePath,
            'featured_image_url' => $featuredImageUrl,

            'status' => $this->status,
            'published_at' => $this->published_at?->toIso8601String(),
            'created_at' => $this->created_at?->toIso8601String(),
            'updated_at' => $this->updated_at?->toIso8601String(),

            'author' => $this->whenLoaded('author', fn () => [
                'id' => $this->author?->id,
                'name' => $this->author?->name,
            ]),
        ];
    }
}
