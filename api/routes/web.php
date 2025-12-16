<?php

use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return response()->json([
        'message' => 'Tomato OKR API',
        'version' => '1.0.0',
    ]);
});

