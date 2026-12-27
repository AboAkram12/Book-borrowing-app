<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Requests\Book\StoreBookRequest;
use App\Services\BookService;
use Illuminate\Http\JsonResponse;

class BookController extends Controller
{
    public function __construct(private readonly BookService $bookService) {}

    public function store(StoreBookRequest $request): JsonResponse
    {
        $book = $this->bookService->createBook($request->validated());
        $book->load('category:id,name');

        return response()->json([
            'message' => app()->getLocale() === 'en'
                ? 'Book added successfully.'
                : 'تمت إضافة الكتاب بنجاح.',
            'data' => $book,
        ], 201);
    }

    public function availableByCategory(int $categoryId): JsonResponse
    {
        $books = $this->bookService->getAvailableByCategory($categoryId);

        return response()->json(['data' => $books]);
    }
}
