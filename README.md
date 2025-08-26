# 🚀 API CRUD de Usuarios con Node.js + Express + PostgreSQL

Este proyecto implementa un **CRUD básico** para gestionar usuarios utilizando:

- **Backend:** Node.js + Express  
- **Base de datos:** PostgreSQL  
- **Pruebas:** curl, Bash (Linux) y PowerShell (Windows)  

---

## 📌 Endpoints disponibles

| Método | Endpoint           | Descripción                 |
|--------|--------------------|-----------------------------|
| GET    | `/usuarios`        | Listar todos los usuarios   |
| POST   | `/usuarios`        | Crear un nuevo usuario      |
| PUT    | `/usuarios/:id`    | Actualizar un usuario por ID|
| DELETE | `/usuarios/:id`    | Eliminar un usuario por ID  |

---

## ⚙️ Instalación

1. Clona este repositorio:  
   ```bash
   git clone https://github.com/jhumbertoh/app-test-swt-dragon.git
   cd app-test-swt-dragon

2. Instala dependencias:
   ```bash
   npm install

3. Configura PostgreSQL creando la tabla usuarios:
   ```sql
   CREATE TABLE usuarios (
  id SERIAL PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL,
  edad INT NOT NULL
   );

 4. Configura la conexión a la BD en ```sql db.js``` con tus credenciales.
 5. Inicia el servidor:
    ```bash 
    node server.js

  6. La API quedará disponible en: ```http://localhost:3000``` 

  ## 🧪 Pruebas en Linux (Bash)

1. Requisitos:  
    ```curl``` (ya instalado por defecto en la mayoría de distribuciones).
   ```jq``` (ya instalado por defecto en la mayoría de distribuciones).

    ```bash 
    sudo apt install jq -y


2. Ejecutar script de prueba:
   ```bash
   chmod +x test_api.sh
./test_api.sh


3. 📜 El script ejecuta:

    1.- Listar usuarios

    2.- Crear un usuario de prueba

    3.- Actualizar usuario con ID=1

    4.- Eliminar usuario con ID=1

    5.- Listar usuarios nuevamente

  ## 🧪 Pruebas en Windows (PowerShell)

1. Abre PowerShell en la carpeta del proyecto.

2. Permite ejecución de scripts si aún no lo hiciste::
``` Set-ExecutionPolicy RemoteSigned -Scope CurrentUser```


3. Ejecutar script de prueba:
    ```bash
    .\test_api.ps1

4. ✅ Ejemplos rápidos con curl

    ```bash 
    curl -X POST http://localhost:3000/usuarios \
    -H "Content-Type: application/json" \
    -d '{"nombre":"Juan","email":"juan@example.com","edad":28}'

    
    curl -X PUT http://localhost:3000/usuarios/1 \
    -H "Content-Type: application/json" \
    -d '{"nombre":"Pedro","email":"pedro@example.com","edad":35}'

    curl -X DELETE http://localhost:3000/usuarios/1

📌 Próximos pasos
- Añadir validaciones con Joi o express-validator.
- Implementar paginación en /usuarios.
- Crear un cliente frontend en React o Angular.



