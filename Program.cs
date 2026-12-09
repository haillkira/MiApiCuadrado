using Microsoft.EntityFrameworkCore;
using MiApiCuadrado.Data;

var builder = WebApplication.CreateBuilder(args);

// La cadena se guarda en User Secrets (local) o en la configuración de Azure.
var connectionString = builder.Configuration.GetConnectionString("DefaultConnection");
if (string.IsNullOrWhiteSpace(connectionString))
{
    throw new InvalidOperationException(
        "Configura ConnectionStrings:DefaultConnection en User Secrets o Azure App Service.");
}

// Agregamos los servicios para usar los controladores.
builder.Services.AddControllers();

// Configuramos Entity Framework para conectarnos a SQL Server.
builder.Services.AddDbContext<AppDbContext>(options =>
    options.UseSqlServer(connectionString));

// Agregamos OpenAPI para documentar nuestra API.
builder.Services.AddOpenApi();

var app = builder.Build();

// Configuramos OpenAPI cuando estamos trabajando en desarrollo.
if (app.Environment.IsDevelopment())
{
    app.MapOpenApi();
}

// Activamos la autorizacion.
app.UseAuthorization();

// Permitimos utilizar los controladores.
app.MapControllers();

app.Run();
