#!/bin/bash

BASE_URL="http://localhost:3000/usuarios"

echo "=== 🚀 Probando API de Usuarios ==="

# 1. Listar usuarios
echo -e "\n📌 Listando usuarios..."
curl -s -X GET $BASE_URL | jq .

# 2. Crear nuevo usuario
echo -e "\n📌 Creando usuario de prueba..."
curl -s -X POST $BASE_URL \
  -H "Content-Type: application/json" \
  -d '{"nombre":"Usuario de Prueba","email":"prueba@example.com","edad":25}' | jq .

# 3. Actualizar usuario con ID=1
echo -e "\n📌 Actualizando usuario con ID=1..."
curl -s -X PUT $BASE_URL/1 \
  -H "Content-Type: application/json" \
  -d '{"nombre":"Usuario Actualizado","email":"actualizado@example.com","edad":30}' | jq .

# 4. Eliminar usuario con ID=1
echo -e "\n📌 Eliminando usuario con ID=1..."
curl -s -X DELETE $BASE_URL/1 | jq .

# 5. Listar usuarios nuevamente
echo -e "\n📌 Listando usuarios después de los cambios..."
curl -s -X GET $BASE_URL | jq .

echo -e "\n=== ✅ Pruebas finalizadas ==="
