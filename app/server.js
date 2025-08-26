const express = require("express");
const { Pool } = require("pg");

const app = express();
const port = 3000;


// Middleware -> para leer JSON en body
app.use(express.json());

// Config conexión DB
const pool = new Pool({
  user: "admin",
  host: "db",
  database: "myappdb",
  password: "admin123",
  port: 5432,
});

app.get("/", async (req, res) => {
  const result = await pool.query("SELECT NOW()");
  res.send(`Hola 🚀 - La hora en PostgreSQL es: ${result.rows[0].now}`);
});


// Nuevo endpoint -> lista tablas del esquema público
app.get("/tables", async (req, res) => {
  try {
    const result = await pool.query(`
      SELECT tablename 
      FROM pg_catalog.pg_tables 
      WHERE schemaname = 'public'
    `);
    res.json(result.rows);
  } catch (err) {
    res.status(500).send("Error obteniendo tablas: " + err.message);
  }
});

// Endpoint -> lista usuarios
app.get("/usuarios", async (req, res) => {
  try {
    const result = await pool.query("SELECT * FROM usuarios");
    res.json(result.rows);
  } catch (err) {
    res.status(500).send("Error obteniendo usuarios: " + err.message);
  }
});

// 🆕 Endpoint -> crear usuario
app.post("/usuarios", async (req, res) => {
  const { nombre, email, edad } = req.body;

  if (!nombre || !email || !edad) {
    return res.status(400).json({ error: "Faltan campos: nombre, email, edad" });
  }

  try {
    const result = await pool.query(
      "INSERT INTO usuarios (nombre, email, edad) VALUES ($1, $2, $3) RETURNING *",
      [nombre, email, edad]
    );
    res.status(201).json(result.rows[0]);
  } catch (err) {
    res.status(500).send("Error insertando usuario: " + err.message);
  }
});

// 🗑️ Endpoint -> eliminar usuario por ID
app.delete("/usuarios/:id", async (req, res) => {
  const { id } = req.params;

  try {
    const result = await pool.query(
      "DELETE FROM usuarios WHERE id = $1 RETURNING *",
      [id]
    );

    if (result.rowCount === 0) {
      return res.status(404).json({ error: "Usuario no encontrado" });
    }

    res.json({ message: "Usuario eliminado", usuario: result.rows[0] });
  } catch (err) {
    res.status(500).send("Error eliminando usuario: " + err.message);
  }
});

// ✏️ Endpoint -> actualizar usuario por ID
app.put("/usuarios/:id", async (req, res) => {
  const { id } = req.params;
  const { nombre, email, edad } = req.body;

  if (!nombre || !email || !edad) {
    return res.status(400).json({ error: "Faltan campos: nombre, email, edad" });
  }

  try {
    const result = await pool.query(
      "UPDATE usuarios SET nombre = $1, email = $2, edad = $3 WHERE id = $4 RETURNING *",
      [nombre, email, edad, id]
    );

    if (result.rowCount === 0) {
      return res.status(404).json({ error: "Usuario no encontrado" });
    }

    res.json({ message: "Usuario actualizado", usuario: result.rows[0] });
  } catch (err) {
    res.status(500).send("Error actualizando usuario: " + err.message);
  }
});



app.listen(port, () => {
  console.log(`App corriendo en http://localhost:${port}`);
});
