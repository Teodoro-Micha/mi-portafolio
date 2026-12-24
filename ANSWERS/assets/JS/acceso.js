// APLICAR EL MISMO TEMA VISUAL GUARDADO EN LOCALSTORE:
let temaActual = localStorage.getItem("answers_tema") || "azul-negro";

function aplicarTema(tema) {
    temaActual = tema;
    document.documentElement.setAttribute("data-tema", tema);
    localStorage.setItem("answers_tema", tema);
    document.getElementById("boton-tema").textContent = tema === "azul-negro" ? "Tema: Azul/Negro" : "Tema: Azul/Blanco";
}

aplicarTema(temaActual);

document.getElementById("boton-tema").addEventListener("click", () => {
    aplicarTema(temaActual === "azul-negro" ? "azul-blanco" : "azul-negro");
});

const pestanaLogin = document.getElementById("pestana-login");
const pestanaRegistro = document.getElementById("pestana-registro");
const formLogin = document.getElementById("formulario-login");
const formRegistro = document.getElementById("formulario-registro");
const mensajeEl = document.getElementById("mensaje-acceso");

pestanaLogin.addEventListener("click", () => {
    pestanaLogin.classList.add("activo");
    pestanaRegistro.classList.remove("activo");
    formLogin.style.display = "block";
    formRegistro.style.display = "none";
    mensajeEl.textContent = "";
});

pestanaRegistro.addEventListener("click", () => {
    pestanaRegistro.classList.add("activo");
    pestanaLogin.classList.remove("activo");
    formRegistro.style.display = "block";
    formLogin.style.display = "none";
    mensajeEl.textContent = "";
});




// ENVIO DEL FORMULARIO DEL INICIO DE SESION:
formLogin.addEventListener("submit", async (e) => {
    e.preventDefault();
    mensajeEl.textContent = "Djárdel Verificando credenciales...";

    const respuesta = await fetch("api/login.php", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify ({
            usuario: document.getElementById("login-usuario").value.trim(),
            contrasena: document.getElementById("login-contrasena").value
        })
    });

    const datos = await respuesta.json();
    if (!datos.ok) {
        mensajeEl.textContent = datos.mensaje || "No se pudo iniciar sesión.";
        return;
    }

    localStorage.setItem("answers_usuario", JSON.stringify(datos.usuario));
    window.location.href = "index.html";
});



// ENVIO DEL FORMULARIO DE REGISTRO DE NUEVO AGENTE:
formRegistro.addEventListener("submit", async (e) => {
    e.preventDefault();
    mensajeEl.textContent = "Enviando solicitud a Djárdel...";

    const respuesta = await fetch("api/registro.php", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
            nombre: document.getElementById("registro-nombre").value.trim(),
            usuario: document.getElementById("registro-usuario").value.trim(),
            correo: document.getElementById("registro-correo").value.trim(),
            contrasena: document.getElementById("registro-contrasena").value
        })
    });

    const datos = await respuesta.json();
    mensajeEl.textContent = datos.mensaje || "Solicitud procesada.";
    if (datos.ok) {
        formRegistro.reset();
    }
});
