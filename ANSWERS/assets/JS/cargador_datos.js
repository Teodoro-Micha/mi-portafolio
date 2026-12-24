// Pide los datos de la base de datos al archivo PHP y los devuelve en formato objeto.
async function obtenerDatosDesdeServidor() {
  try {
    const respuesta = await fetch("api/obtener_datos.php");

    // Comprueba que la petición HTTP haya ido bien.
    if (!respuesta.ok) {
      throw new Error("Error HTTP al consultar api/obtener_datos.php");
    }

    // Convierte el JSON recibido en un objeto de JavaScript.
    return await respuesta.json();
  } catch (error) {
    console.error("No se pudieron cargar los datos desde MySQL:", error);
    return null;
  }
}