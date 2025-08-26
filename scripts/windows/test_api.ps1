$BASE_URL = "http://localhost:3000/usuarios"

Write-Host "=== 🚀 Probando API de Usuarios ===" -ForegroundColor Cyan

# 1. Listar usuarios
Write-Host "`n📌 Listando usuarios..." -ForegroundColor Yellow
Invoke-RestMethod -Uri $BASE_URL -Method GET | ConvertTo-Json -Depth 5

# 2. Crear nuevo usuario
Write-Host "`n📌 Creando usuario de prueba..." -ForegroundColor Yellow
$body = @{
    nombre = "Usuario de Prueba"
    email  = "prueba@example.com"
    edad   = 25
} | ConvertTo-Json
Invoke-RestMethod -Uri $BASE_URL -Method POST -ContentType "application/json" -Body $body | ConvertTo-Json -Depth 5

# 3. Actualizar usuario con ID=1
Write-Host "`n📌 Actualizando usuario con ID=1..." -ForegroundColor Yellow
$update = @{
    nombre = "Usuario Actualizado"
    email  = "actualizado@example.com"
    edad   = 30
} | ConvertTo-Json
Invoke-RestMethod -Uri "$BASE_URL/1" -Method PUT -ContentType "application/json" -Body $update | ConvertTo-Json -Depth 5

# 4. Eliminar usuario con ID=1
Write-Host "`n📌 Eliminando usuario con ID=1..." -ForegroundColor Yellow
Invoke-RestMethod -Uri "$BASE_URL/1" -Method DELETE | ConvertTo-Json -Depth 5

# 5. Listar usuarios nuevamente
Write-Host "`n📌 Listando usuarios después de los cambios..." -ForegroundColor Yellow
Invoke-RestMethod -Uri $BASE_URL -Method GET | ConvertTo-Json -Depth 5

Write-Host "`n=== ✅ Pruebas finalizadas ===" -ForegroundColor Green
