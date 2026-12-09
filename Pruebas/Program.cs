using MiApiCuadrado.Controllers;
using MiApiCuadrado.Services;
using Microsoft.AspNetCore.Mvc;

var casos = new (int a, int b, long esperado)[]
{
    (48, 18, 6), (18, 48, 6), (21, 7, 7),
    (17, 13, 1), (25, 0, 25), (0, 25, 25),
    (-48, 18, 6), (int.MinValue, 0, 2147483648L)
};

foreach (var (a, b, esperado) in casos)
{
    var calculado = McdCalculator.Calcular(a, b);
    if (calculado != esperado)
        throw new Exception($"FALLO algoritmo: MCD({a},{b}) = {calculado}; esperado {esperado}.");
    Console.WriteLine($"OK algoritmo: MCD({a},{b}) = {calculado}");
}

var controller = new McdController();
var correcto = controller.Calcular(48, 18) as OkObjectResult;
if (correcto?.Value is not ResultadoMcd { Mcd: 6 })
    throw new Exception("FALLO controlador: se esperaba HTTP 200 y MCD 6.");
Console.WriteLine("OK controlador: 48 y 18 devuelven HTTP 200 y MCD 6");

if (controller.Calcular(0, 0) is not BadRequestObjectResult)
    throw new Exception("FALLO controlador: 0 y 0 deben producir HTTP 400.");
Console.WriteLine("OK controlador: 0 y 0 devuelven HTTP 400");
Console.WriteLine("TODAS LAS PRUEBAS PASARON: 10/10");
