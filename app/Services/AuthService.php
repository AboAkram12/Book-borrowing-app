<?php

namespace App\Services;

use App\Models\User;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\ValidationException;

class AuthService
{
    public function registerBorrower(array $data): array
    {
        return DB::transaction(function () use ($data) {
            $user = User::create([
                'first_name' => trim($data['first_name']),
                'last_name' => trim($data['last_name']),
                // 'email' => strtolower(trim($data['email'])),
                'phone' => trim($data['phone']),
                'password' => $data['password'],
                'role' => 'borrower',
                // 'locale' => $data['locale'] ?? app()->getLocale(),
                // 'address' => $data['address'] ?? null,
                // 'payment_info' => $data['payment_info'] ?? null,
            ]);

            $token = $user->createToken('mobile_app')->plainTextToken;

            return ['user' => $user, 'token' => $token];
        });
    }

    public function login(string $phone, string $password, ?string $locale = null): array
    {
        $user = User::where('phone', trim($phone))->first();

        if (! $user || ! Hash::check($password, $user->password)) {
            $msg = app()->getLocale() === 'en'
                ? 'Invalid credentials.'
                : 'بيانات الدخول غير صحيحة.';

            throw ValidationException::withMessages(['phone' => [$msg]]);
        }

        if ($locale && $user->locale !== $locale) {
            $user->update(['locale' => $locale]);
        }

        $token = $user->createToken('mobile_app')->plainTextToken;

        return ['user' => $user, 'token' => $token];
    }

    public function updateLocale(User $user, string $locale): User
    {
        $user->update(['locale' => $locale]);
        return $user->fresh();
    }
    public function logout(User $user): void
    {
    /** @var \Laravel\Sanctum\PersonalAccessToken|null $token */
    $token = $user->currentAccessToken();
    $token?->delete();
    }
}
