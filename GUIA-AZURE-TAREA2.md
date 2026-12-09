# Tarea 2: Azure SQL + API

Este cambio usa la API y el controlador `PersonajesController` existentes. Usa la base Azure SQL **ya existente de Inmobiliaria**, pero crea sus objetos únicamente dentro del esquema `Tarea2Cuadrado`. `GET /api/Personajes` devuelve JSON. `MathController` sigue disponible. No modifica código del proyecto Inmobiliaria ni ejecuta migraciones o cambios sobre sus tablas.

## Aplicación en PowerShell

```powershell
cd C:\ruta\a\MiApiCuadrado
git status
git apply --check C:\ruta\a\MiApiCuadrado-AzureSQL.patch
git apply C:\ruta\a\MiApiCuadrado-AzureSQL.patch
.\scripts\preparar-azure.ps1
```

Si el script está bloqueado por la política de PowerShell, ejecútalo así:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\preparar-azure.ps1
```

## Base en Azure

1. En Azure Portal identifica el **servidor SQL y la base de datos exacta que usa Inmobiliaria**. Confirma que el usuario de conexión tiene permisos para crear un esquema y tabla en esa base. Si no quieres usar el administrador, solicita un usuario con permisos limitados para `Tarea2Cuadrado`.
2. En **Networking** del servidor, agrega la IP pública de tu computadora a las reglas del firewall para probar localmente. Si más adelante publicas la API en Azure, configura también su acceso de red a SQL.
3. En el editor de consultas de Azure SQL o SSMS, selecciona **esa misma base de Inmobiliaria** y ejecuta `database/001_personajes_azure.sql`. Comprueba `Tarea2Cuadrado.Personajes` y el conteo de 10. El script solo crea este esquema y tabla e inserta las filas de esta tarea; si ya existe una tabla con ese nombre en dicho esquema, revísala antes de ejecutar el script.
4. Ejecuta `scripts/preparar-azure.ps1`. Pega la cadena de **esa base**, con forma `Server=tcp:SERVIDOR.database.windows.net,1433;Initial Catalog=BASE_INMOBILIARIA;User ID=USUARIO;Password=CLAVE;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;`. El script vacía la antigua cadena versionada y guarda la nueva en User Secrets.

## Comprobación local

```powershell
dotnet restore
dotnet run
```

Abre la URL que imprima `dotnet run`, seguida de `/api/Personajes`. Debe mostrar una lista JSON de los registros creados en Azure. En otra terminal puedes usar `Invoke-RestMethod http://localhost:PUERTO/api/Personajes | Format-Table`. Prueba también `/api/Math/cuadrado/5` (debe responder `25`). Guarda capturas de la consulta SQL, el JSON local y los commits.

## Entrega

Comprueba `git diff -- appsettings.json` **solo en tu equipo**: el cambio mostrará tu antigua contraseña en la parte eliminada del diff; no compartas esa salida ni la pegues en chats. Luego haz commits de los archivos del parche y del `appsettings.json` ya limpio. Por ejemplo: `git add Program.cs Data/AppDbContext.cs MiApiCuadrado.csproj appsettings.json database scripts GUIA-AZURE-TAREA2.md` y `git commit -m "Conecta tarea 2 a Azure SQL con tabla aislada"`; finalmente `git push`. No subas archivos de User Secrets ni capturas que muestren claves.

La contraseña antigua de Somee está en commits públicos previos: **cámbiala en Somee**, aunque elimines el valor del archivo actual. Si vas a publicar la API en App Service, configura `ConnectionStrings__DefaultConnection` en las variables de entorno de la aplicación y confirma su conectividad de red; la tarea no exige publicar la API en Azure.
