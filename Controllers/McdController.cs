using MiApiCuadrado.Services;
using Microsoft.AspNetCore.Mvc;

namespace MiApiCuadrado.Controllers;

[ApiController]
[Route("api/[controller]")]
public class McdController : ControllerBase
{
    [HttpGet("calcular")]
    public IActionResult Calcular([FromQuery] int dividendo, [FromQuery] int divisor)
    {
        if (dividendo == 0 && divisor == 0)
            return BadRequest(new { mensaje = "El MCD de 0 y 0 no está definido." });

        return Ok(new ResultadoMcd(dividendo, divisor, McdCalculator.Calcular(dividendo, divisor)));
    }
}

public record ResultadoMcd(int Dividendo, int Divisor, long Mcd);
