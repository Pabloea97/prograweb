<?php

use Illuminate\Support\Facades\Route;
use Illuminate\Http\Request;

Route::get('/', function () {
    return view('formulario');
});

Route::get('/formulario', function () {
    return view('formulario');
});

Route::post('/resultado', function (Request $request) {
    return view('resultado', [
        'nombre' => $request->nombre,
        'telefono' => $request->telefono,
        'direccion' => $request->direccion,
        'email' => $request->email,
        'estado_civil' => $request->estado_civil
    ]);
});