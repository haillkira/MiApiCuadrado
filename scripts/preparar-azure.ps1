$ErrorActionPreference = 'Stop'
Set-Location (Split-Path -Parent $PSScriptRoot)

# Retira la antigua contraseña del archivo versionado sin mostrarla en pantalla.
$ruta = Join-Path (Get-Location) 'appsettings.json'
$json = Get-Content $ruta -Raw | ConvertFrom-Json
$json.ConnectionStrings.DefaultConnection = ''
$json | ConvertTo-Json -Depth 20 | Set-Content $ruta -Encoding utf8

# User Secrets no se versiona en Git. Introduce la cadena completa sin eco en consola.
dotnet user-secrets init --project .
if ($LASTEXITCODE -ne 0) { throw 'No se pudo inicializar User Secrets.' }
$segura = Read-Host 'Pega la cadena de Azure SQL (Server=tcp:...;Database=...;User ID=...;Password=...;Encrypt=True;)' -AsSecureString
$ptr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($segura)
try {
    $conexion = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($ptr)
    if ([string]::IsNullOrWhiteSpace($conexion)) { throw 'La cadena no puede estar vacía.' }
    dotnet user-secrets set 'ConnectionStrings:DefaultConnection' $conexion --project .
    if ($LASTEXITCODE -ne 0) { throw 'No se pudo guardar User Secrets.' }
} finally {
    if ($ptr -ne [IntPtr]::Zero) { [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($ptr) }
    $conexion = $null
}
Write-Host 'Listo. Revisa que appsettings.json ya no tenga credenciales antes de hacer commit.'
