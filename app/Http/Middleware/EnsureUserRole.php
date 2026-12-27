<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class EnsureUserRole
{
    public function handle(Request $request, Closure $next, string ...$roles): Response
    {
        $user = $request->user();

        if (! $user || ! in_array($user->role, $roles, true)) {
            $message = app()->getLocale() === 'en'
                ? 'Unauthorized action.'
                : 'غير مصرح لك بتنفيذ هذا الإجراء.';

            return response()->json(['message' => $message], 403);
        }

        return $next($request);
    }
}
