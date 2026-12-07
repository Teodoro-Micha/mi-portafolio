const express = require("express");
const cors = require("cors");

const app = express();
const PORT = process.env.PORT || 3000;

// Permitimos peticiones desde el frontend y leer JSON:
app.use(cors());
app.use(express.json());

// Ruta de prueba para verificar que el backend está vivo:
app.get("/api/estado", (req, res) => {
  res.json({
    proyecto: "DJÁRDEL HUB",
    servicio: "Node.js API Gateway",
    estado: "activo",
    timestamp: new Date().toISOString()
  });
});

// Ruta para obtener los productos
app.get("/api/productos", async  (req, res)=> {
  try {
    const respuesta = await fetch("https://dummyjson.com/products?limit=100");
    if (!respuesta.ok) {
      return res
        .status(respuesta.status)
        .json({ error: "No se pudieron obtener los productos" });
    }

    const datos = await respuesta.json();
    res.json(datos);
  }catch (error){
    console.error("Error en /api/productos:", error);
    res.status(500).json({ error: "Error interno del servidor" });
  }
});

// Ruta para obtener clima:
app.get("/api/clima", async (req, res) => {
  try {
    const latitud = 35.7595;
    const longitud = -5.8340;
    const urlClima = `https://api.open-meteo.com/v1/forecast?latitude=${latitud}&longitude=${longitud}&current_weather=true`;

    const respuesta = await fetch(urlClima);
    if (!respuesta.ok) {
      return res
        .status(respuesta.status)
        .json({ error: "No se pudo obtener el clima" });
    }

    const datos = await respuesta.json();
    res.json(datos);
  } catch (error) {
    console.error("Error en /api/clima:", error);
    res.status(500).json({ error: "Error interno del servidor" });
  }
});


app.listen(PORT, () => {
  console.log(`Servidor DJÁRDEL HUB escuchando en http://localhost:${PORT}`);
});