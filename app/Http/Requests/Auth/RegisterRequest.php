<?php

namespace App\Http\Requests\Auth;

use Illuminate\Foundation\Http\FormRequest;

class RegisterRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    public function rules(): array
    {
        return [
            'first_name' => ['required', 'string', 'min:2', 'max:60'],
            'last_name' => ['required', 'string', 'min:2', 'max:60'],
            // 'email' => ['required', 'email:rfc', 'max:255', 'unique:users,email'],
            'phone' => ['required', 'string', 'regex:/^[0-9+\-\s]{8,20}$/', 'unique:users,phone'],
            'password' => ['required', 'string', 'min:8', 'max:100','confirmed'],
            // 'locale' => ['nullable', 'in:ar,en'],
            // 'address' => ['nullable', 'string', 'max:255'],
            // 'payment_info' => ['nullable', 'string', 'max:255'],
        ];
    }
}
