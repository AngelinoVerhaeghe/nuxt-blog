<?php

namespace App\Filament\Resources\BlogPosts\Schemas;

use Filament\Forms\Components\DateTimePicker;
use Filament\Forms\Components\FileUpload;
use Filament\Forms\Components\RichEditor;
use Filament\Forms\Components\Select;
use Filament\Forms\Components\TextInput;
use Filament\Forms\Components\Textarea;
use Filament\Schemas\Schema;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Str;

class BlogPostForm
{
    public static function configure(Schema $schema): Schema
    {
        return $schema
            ->components([
                TextInput::make('title')
                    ->live(onBlur: true)
                    ->afterStateUpdated(function (?string $state, callable $set, callable $get): void {
                        if (! blank($get('slug'))) {
                            return;
                        }

                        $set('slug', Str::slug($state ?? ''));
                    })
                    ->required(),
                TextInput::make('slug')
                    ->helperText('Wordt automatisch ingevuld op basis van de titel, maar je kan dit aanpassen.')
                    ->dehydrateStateUsing(fn (?string $state): string => Str::slug($state ?? ''))
                    ->unique(ignoreRecord: true)
                    ->required(),
                Textarea::make('excerpt')
                    ->columnSpanFull(),
                RichEditor::make('content')
                    ->required()
                    ->columnSpanFull(),
                FileUpload::make('featured_image')
                    ->image()
                    ->disk('public')
                    ->directory('blog')
                    ->visibility('public'),
                Select::make('author_id')
                    ->relationship('author', 'name')
                    ->searchable()
                    ->preload()
                    ->default(fn () => Auth::id())
                    ->required(),
                Select::make('status')
                    ->options(['draft' => 'Draft', 'published' => 'Published'])
                    ->default('draft')
                    ->live()
                    ->afterStateUpdated(function (?string $state, callable $set, callable $get): void {
                        if ($state === 'draft') {
                            $set('published_at', null);
                            return;
                        }

                        if ($state === 'published' && blank($get('published_at'))) {
                            $set('published_at', now());
                        }
                    })
                    ->required(),
                DateTimePicker::make('published_at')
                    ->seconds(false)
                    ->visible(fn (callable $get): bool => $get('status') === 'published'),
            ]);
    }
}
