<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\App;
use Symfony\Component\HttpFoundation\Response;

class SetLocale
{
    public function handle(Request $request, Closure $next): Response
    {
        $locale = $request->header('Accept-Language')
            ?? $request->user()?->locale
            ?? 'ar';

        $locale = str_starts_with(strtolower($locale), 'en') ? 'en' : 'ar';
        App::setLocale($locale);

        return $next($request);
    }
}
