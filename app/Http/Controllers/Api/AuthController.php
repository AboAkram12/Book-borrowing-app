<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Requests\Auth\LoginRequest;
use App\Http\Requests\Auth\RegisterRequest;
use App\Services\AuthService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class AuthController extends Controller
{
    public function __construct(private readonly AuthService $authService) {}

    public function register(RegisterRequest $request): JsonResponse
    {
        $result = $this->authService->registerBorrower($request->validated());

        return response()->json([
            'message' => app()->getLocale() === 'en'
                ? 'Account created successfully.'
                : 'تم إنشاء الحساب بنجاح.',
            'data' => $result,
        ], 201);
    }

    public function login(LoginRequest $request): JsonResponse
    {
        $validated = $request->validated();
        $result = $this->authService->login(
            $validated['phone'],
            $validated['password'],
            $validated['locale'] ?? null
        );

        return response()->json([
            'message' => app()->getLocale() === 'en'
                ? 'Logged in successfully.'
                : 'تم تسجيل الدخول بنجاح.',
            'data' => $result,
        ]);
    }

    public function updateLocale(Request $request): JsonResponse
    {
        $validated = $request->validate([
            'locale' => ['required', 'in:ar,en'],
        ]);

        $user = $this->authService->updateLocale($request->user(), $validated['locale']);

        return response()->json([
            'message' => $validated['locale'] === 'en' ? 'Language updated.' : 'تم تحديث اللغة.',
            'data' => $user,
        ]);
    }

    public function logout(Request $request): JsonResponse
    {
        $this->authService->logout($request->user());

        return response()->json([
            'message' => app()->getLocale() === 'en'
                ? 'Logged out successfully.'
                : 'تم تسجيل الخروج بنجاح.',
        ]);
    }
}
