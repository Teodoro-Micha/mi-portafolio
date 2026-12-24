// Pestaña activa, subtitulos, tema de color elegido y textos editados por el usuario:
let SECCIONES = [];
let seccionActivaId = null;
let mostrarSubtitulos = true;
let temaActual = localStorage.getItem("answers_tema") || "azul-negro";
let textosEditados = JSON.parse(localStorage.getItem("answers_textos_editados") || "{}");
let idTextoEditando = null;


// TRANSFORMACIÓN DE DATOS DE MYSQL A ESTRUCTURA VISUAL:
function armarSeccionesDesdeBD(datosBD) {
    const seccionesBD = datosBD.secciones || [];
    const columnasBD = datosBD.columnas || [];
    const gruposBD = datosBD.grupos || [];
    const textosBD = datosBD.textos_base || [];
    const herramientasBD = datosBD.herramientas || [];

    return seccionesBD.map(sec => {
        const esHerramientas = Number(sec.es_herramientas) === 1;
        const numCols = Number(sec.num_columnas) || 3;

        // Si la sección es de herramientas, vista única con sus enlaces:
        if (esHerramientas) {
            return {
                id: String(sec.id),
                etiqueta: sec.nombre,
                diseno: `cols-${numCols}`,
                esHerramientas: true,
                herramientas: herramientasBD.map(h =>({
                    nombre: h.nombre,
                    enlace: h.enlace
                }))
            };
        }


        // Sección normal, busca columnas, luego grupos y textos:
        const columnasSeccion = columnasBD
        .filter(col => String(col.seccion_id) === String(sec.id))
        .map(col => {
            const gruposColumna = gruposBD
            .filter(grp => String(grp.columna_id) === String(col.id))
            .map(grp => {
                const textosGrupo = textosBD
                .filter(txt => String(txt.grupo_id) === String(grp.id))
                .map(txt => ({
                    id: String(txt.id),
                    resumen: txt.resumen,
                    contenido: txt.contenido
                }));

                return {
                    subtitulo: grp.subtitulo,
                    mostrarSubtitulo: Number(grp.mostrar_subtitulo) === 1,
                    textos: textosGrupo
                };
            });

            return {
                titulo: col.titulo,
                grupos: gruposColumna
            };
        });

        return {
            id: String(sec.id),
            etiqueta: sec.nombre,
            diseno: `cols-${numCols}`,
            esHerramientas: false,
            columnas: columnasSeccion
        };
    });
}





// TEMAS Y LECTURA DE TEXTO:
function aplicarTema(tema) {
    temaActual = tema;
    document.documentElement.setAttribute("data-tema", tema);
    localStorage.setItem("answers_tema", tema);
    document.getElementById("boton-tema").textContent = tema === "azul-negro" ? "Tema: Azul/Negro" : "Tema: Azul/Blanco";
}

function obtenerContenidoTexto(item) {
    return textosEditados[item.id] !== undefined ? textosEditados[item.id] : item.contenido;
}





// // FUNCION QUE DIVIDA EL TEXTO EN 1, 2 o 3 PARTES:
// function obtenerPartesTexto(item) {
//     const texto = obtenerContenidoTexto(item) || "";
//     if (Array.isArray(item?.partes) && item.partes.length > 0) {
//         return item.partes.slice(0, 3);
//     }
//     const partes = texto.split("|||").map(p => p.trim()).filter(Boolean);
//     return partes.length > 0 ? partes.slice(0, 3) : [texto];
// }




// BARRA DE NAVEGACIÓN SUPERIOR:
function dibujarNavegacion() {
    const nav = document.getElementById("navegacion-superior");
    nav.innerHTML = "";

    SECCIONES.forEach(sec => {
        const boton = document.createElement("button");
        boton.type = "button";
        boton.className = "boton-seccion" + (sec.id === seccionActivaId ? " activo" : "");
        boton.innerHTML = `<span class="bolita"></span><span>${sec.etiqueta}</span>`;

        boton.addEventListener("click", () => {
            seccionActivaId = sec.id;
            dibujarNavegacion();
            dibujarAreaTrabajo();
        });

        nav.appendChild(boton);
    });
}



// ÁREA DE TRABAJO Y BOTONES DE CADA RESPUESTA:
function dibujarAreaTrabajo() {
    const area = document.getElementById("area-trabajo");
    area.className = "area-trabajo" + (mostrarSubtitulos ? "" : " ocultar-subtitulos");

    const seccion = SECCIONES.find(s => s.id === seccionActivaId);
    if (!seccion) {
        area.innerHTML = `<p>No hay secciones disponibles para mostrar.</p>`;
        return;
    }

    if (seccion.esHerramientas) {
        area.innerHTML = `
            <div class="panel-herramientas">
                <div class="cabecera-columna"><span>Herramientas externas</span></div>
                <div class="lista-herramientas">
                    ${seccion.herramientas.map(h => `
                        <a class="boton-herramienta" href="${h.enlace}" target="_blank" rel="noopener noreferrer">
                            ${h.nombre} ↗
                        </a>
                    `).join("")}
                </div>
            </div>
        `;
        return;
    }

    const htmlColumnas = seccion.columnas.map(col => {
        const htmlGrupos = col.grupos.map(grp => {
            const htmlTextos = grp.textos.map(item => {
                const textoFinal = obtenerContenidoTexto(item);
                const marcaEditado = textosEditados[item.id] !== undefined ? " *" : "";

                return `
                    <div class="bloque-texto" data-id="${item.id}">
                        <div class="fila-texto">
                            <span class="vista-previa-texto" title="${item.resumen}${marcaEditado}">${item.resumen}${marcaEditado}</span>
                            <div class="acciones-texto">
                                <button type="button" class="boton-accion boton-copiar">Copiar</button>
                                <button type="button" class="boton-accion boton-ver">Ver texto</button>
                                <button type="button" class="boton-accion boton-editar">Editar</button>
                            </div>
                        </div>
                        <div class="texto-completo">${textoFinal}</div>
                    </div>
                `;
            }).join("");

            return `
                <div class="grupo-subtitulo">
                    ${grp.mostrarSubtitulo ? `<div class="etiqueta-subtitulo">${grp.subtitulo}</div>` : ""}
                    ${htmlTextos}
                </div>
            `;
        }).join("");

        return `
            <section class="panel-columna">
                <div class="cabecera-columna"><span>${col.titulo}</span></div>
                ${htmlGrupos}
            </section>
        `;
    }).join("");

    area.innerHTML = `<div class="cuadricula-columnas ${seccion.diseno}">${htmlColumnas}</div>`;


    // Conecta los eventos de cada tarjeta de texto recién creada:
    area.querySelectorAll(".bloque-texto").forEach(bloqueEl => {
        const id = bloqueEl.getAttribute("data-id");
        const objetoTexto = buscarTextoPorId(id);
        const cajaTextoCompleto = bloqueEl.querySelector(".texto-completo");
        const botonCopiar = bloqueEl.querySelector(".boton-copiar");
        const botonVer = bloqueEl.querySelector(".boton-ver");
        const botonEditar = bloqueEl.querySelector(".boton-editar");

        // Copiar el texto y mostrar "Copiado" por 1,2 segundos:
        botonCopiar.addEventListener("click", async () => {
            const contenido = obtenerContenidoTexto(objetoTexto);

            try {
                await navigator.clipboard.writeText(contenido);
            } catch {
                const temporal = document.createElement("textarea");
                temporal.value = contenido;
                document.body.appendChild(temporal);
                temporal.select();
                document.execCommand("copy");
                document.body.removeChild(temporal);
            }

            botonCopiar.textContent = "Copiado";
            botonCopiar.classList.add("copiado");
            setTimeout(() => {
                botonCopiar.textContent = "Copiar";
                botonCopiar.classList.remove("copiado");
            }, 1200);
        });

        // Mostrar u ocultar el mensaje:
        botonVer.addEventListener("click", () => {
            cajaTextoCompleto.textContent = obtenerContenidoTexto(objetoTexto);
            const estaAbierto = cajaTextoCompleto.classList.toggle("abierto");
            botonVer.textContent = estaAbierto ? "Ocultar" : "Ver texto";
        });

        // Abrir la ventana modal con el texto listo para editar:
        botonEditar.addEventListener("click", () => {
            idTextoEditando = id;
            document.getElementById("area-texto-editar").value = obtenerContenidoTexto(objetoTexto);
            document.getElementById("modal-editar").classList.add("abierto");
        });
    });
}




// BÚSQUEDA DE TEXTO POR ID:
function buscarTextoPorId(id) {
    for (const sec of SECCIONES) {
        if (!sec.columnas) continue;
        for (const col of sec.columnas) {
            for (const grp of col.grupos) {
                const encontrado = grp.textos.find(t => t.id === id);
                if (encontrado) return encontrado;
            }
        }
    }

    return null;
}



// CONTROLES DE LA BARRA Y VENTANA DE EDICIÓN:
document.getElementById("boton-subtitulos").addEventListener("click", (e) => {
    mostrarSubtitulos = !mostrarSubtitulos;
    e.target.textContent = mostrarSubtitulos ? "Subtítulos: ON" : "Subtítulos: OFF";
    dibujarAreaTrabajo();
});

document.getElementById("boton-tema").addEventListener("click", () => {
    aplicarTema(temaActual === "azul-negro" ? "azul-blanco" : "azul-negro");
});

document.getElementById("boton-cancelar-edicion").addEventListener("click", () => {
    idTextoEditando = null;
    document.getElementById("modal-editar").classList.remove("abierto");
});

document.getElementById("boton-guardar-edicion").addEventListener("click", async () => {
    if (!idTextoEditando) return;
    const nuevoTexto = document.getElementById("area-texto-editar").value;
    textosEditados[idTextoEditando] = nuevoTexto;
    localStorage.setItem("answers_textos_editados", JSON.stringify(textosEditados));

    const idGuardado = idTextoEditando;
    idTextoEditando = null;
    document.getElementById("modal-editar").classList.remove("abierto");
    dibujarAreaTrabajo();

    await guardarTextoEnServidor(idGuardado, nuevoTexto);
});



// ARRANQUE DE LA APLICACIÓN:
async function iniciarAplicacion() {
    aplicarTema(temaActual);
    const datosBD = await obtenerDatosDesdeServidor();

    if (!datosBD) {
        document.getElementById("area-trabajo").innerHTML =
            `<p>No se pudieron cargar los datos desde el servidor.</p>`;
        return;
    }

    SECCIONES = armarSeccionesDesdeBD(datosBD);
    try {
        const respTextos = await fetch("API/obtener_textos_agente.php", {
            credentials: "same-origin"
        });
        if (respTextos.ok) {
            const dataTextos = await respTextos.json();
            if (dataTextos.ok && dataTextos.textos) {
                textosEditados = { ...textosEditados, ...dataTextos.textos };
                localStorage.setItem("answers_textos_editados", JSON.stringify(textosEditados));
            }
        }
    }catch (e) {
        console.warn("No se pudieron cargar textos editados:", e);
    }
    seccionActivaId = SECCIONES.length > 0 ? SECCIONES[0].id : null;

    dibujarNavegacion();
    dibujarAreaTrabajo();
}


// GUARDAR TEXTO EDITADO:
async function guardarTextoEnServidor(idTextoBase, contenido) {
    const resp = await fetch("API/guardar_texto_agente.php", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        credentials: "same-origin",
        body: JSON.stringify ({
            id_texto_base: idTextoBase,
            contenido: contenido
        })
    });
    return await resp.json();
}


// DETECTAR CUANDO EL USUARIO GUARDA TEXTO:
document.addEventListener("click", async (evento) => {
    const boton = evento.target.closest("button");
    if (!boton) return;
    if (boton.textContent.trim() !== "Guardar mi versión") return;

    const tarjeta = boton.closest("[data-texto-id], .tarjeta-texto, .item-texto, .bloque-texto, article, section, div");
    const campoTexto = tarjeta ? tarjeta.querySelector("textarea, [contenteditable='true'], input[type='text']") : null;
    const idRaw = tarjeta?.dataset?.textoId || boton.dataset?.textoId || campoTexto?.dataset?.textoId || "1";
    const idTextoBase = parseInt(idRaw, 10) || 1;
    const contenido = campoTexto ? (campoTexto.value ?? campoTexto.textContent ?? "").trim() : "";

    if (!contenido) return;

    const resultado = await guardarTextoEnServidor(idTextoBase, contenido);
    if (resultado.ok) {
        boton.textContent = "Guardado ✓";
        setTimeout(() => {
            boton.textContent = "Guardar mi versión";
        }, 1500);
    }
});

iniciarAplicacion();

