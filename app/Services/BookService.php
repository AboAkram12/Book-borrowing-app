<?php

namespace App\Services;

use App\Models\Book;
use Illuminate\Contracts\Pagination\LengthAwarePaginator;
use Illuminate\Support\Facades\DB;

class BookService
{
    public function createBook(array $data): Book
    {
        return DB::transaction(function () use ($data) {
            return Book::create([
                'category_id' => $data['category_id'],
                'title' => $data['title'],
                'author' => $data['author'],
                'quantity' => $data['quantity'],
                'price' => $data['price'],
                'description' => $data['description'] ?? null,
            ]);
        });
    }

    public function getAvailableByCategory(int $categoryId): LengthAwarePaginator
    {
        return Book::query()
            ->with('category:id,name')
            ->where('category_id', $categoryId)
            ->where('quantity', '>', 0)
            ->latest()
            ->paginate(15);
    }
}
