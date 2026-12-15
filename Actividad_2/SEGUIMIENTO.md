# Seguimiento — Actividad 2 (Grupal): Planificación para un *rover* marciano

| | |
|---|---|
| **Asignatura** | Razonamiento y Planificación Automática (UNIR) |
| **Integrantes** | Alexis Barra · Ignacio Azofeifa |
| **Fecha de entrega** | **2026-12-07** (lunes), según el profesor en clase; hora por confirmar en la plataforma |
| **Fuentes** | `muinar04_act2.docx` · `Rúbrica_MIA_RYPA_act2.xlsx` · `Actividad2_Grupal_Código_para_estudiantes/` · grabaciones de clase (sección 11) |
| **Última actualización** | 2026-12-04 |

**Estados:** ⬜ pendiente · 🟡 en curso · 🔵 en revisión · ✅ terminado · ⛔ bloqueado

---

## 1. Resumen de estado

**Cómo se trabaja.** Se mantiene el reparto de la sección 3, pero Alexis desarrolla el proyecto completo para aprender, así que este repositorio contiene una versión de todas las partes. Cuando Ignacio envíe la suya, se compararán apartado por apartado y se quedará la mejor versión de cada uno (ver C1).

### Estado por apartado

El 2026-12-04 se unieron las dos versiones (C1). La columna «En la memoria» indica de qué versión sale cada apartado.

| ID | Tarea | Pts | Reparto | Versión de Alexis | Versión de Ignacio | En la memoria |
|---|---|---:|---|:-:|:-:|---|
| 1.1 | Evidencia de instalación | 1,0 | Alexis | ✅ | – | Alexis |
| 1.2 | Encadenamiento hacia delante | 1,0 | Ignacio | ✅ | ✅ | Ignacio (tabla), más la frase de Alexis sobre la primera acción del plan |
| 1.3 | Encadenamiento hacia atrás | 1,0 | Ignacio | ✅ | ✅ | Ignacio (tabla), más una frase de Alexis sobre el plan |
| 1.4 | Ejecución y análisis del caso base | 1,0 | Ignacio | ✅ | ✅ | Alexis (solo BFWS y artículo), más la lectura de la traza `[#g / #r]` de Ignacio, apoyada en el artículo |
| 2.1 | Problema 2.1: código y comentarios | 1,0 | Alexis | ✅ | – | Alexis |
| 2.2 | Problema 2.2: código y comentarios | 1,0 | Alexis | ✅ | – | Alexis |
| 3.1 | Análisis 2.1 frente al caso base | 1,0 | Alexis | ✅ | – | Alexis |
| 3.2 | Análisis 2.2 frente al caso base | 0,5 | Alexis | ✅ | – | Alexis |
| 3.3 | Conclusiones con fundamentación teórica (solo rúbrica) | 0,5 | Alexis | ✅ | – | Alexis |
| 4.1 | Descripción en la memoria (C4.3) | 0,5 | Ignacio | ✅ | ✅ | Ignacio |
| 4.2 | Nuevo dominio comentado (C4.1) | 0,5 | Ignacio | ✅ | ✅ | Ignacio (código con `:equality`). Sin sección propia en la memoria: el fichero se nombra en la 4.1. La numeración de la memoria es correlativa (4.1 descripción, 4.2 caso de prueba, 4.3 ejecución) y no sigue la del enunciado |
| 4.3 | Caso de prueba (C4.2) | 0,5 | Ignacio | ✅ | ✅ | Ignacio |
| 4.4 | Ejecución y análisis del nuevo dominio (C4.4) | 0,5 | Ignacio | ✅ | ✅ | Ignacio (variantes A–D), solo con las trazas de BFWS |
| V | Validación de los PDDL con los planificadores de referencia | (−6) | cada uno los suyos | ✅ | ✅ | La Parte 4 de Ignacio está probada con los dos planificadores |

Todo el texto de la memoria sigue siendo un borrador redactado con IA; falta reescribirlo con palabras propias (pendiente 4). La versión de Alexis de la Parte 4 y la memoria anterior al merge están en `Respaldo_version_Alexis/` y en la etiqueta de git `respaldo-version-alexis`. La entrega de Ignacio está en `Parte Ignacio/`.

### Cierre

| ID | Tarea | Estado |
|---|---|---|
| C1 | Comparar las dos versiones y quedarse con la mejor de cada apartado | ✅ (2026-12-04) |
| C2 | Memoria final: portada, formato, máximo 8 páginas (−3), referencias APA, dificultades y declaración de IA (−10) | 🟡 |
| C3 | Revisión final de la memoria y los PDDL | ⬜ |
| C4 | Entrega: los dos suben el mismo trabajo | ⬜ |

Los números entre paréntesis son la penalización máxima, no puntos que se ganan.

### Pendientes (actualizado el 2026-12-04)

Toda la memoria está en `Development/Memoria_Actividad2/Memoria_Actividad2_rpa.tex` (XeLaTeX con `latexmk -xelatex`), que genera `Memoria_Actividad2_rpa.pdf`. Para continuar en otra máquina, ejecutar `git pull` en `main`.

**Código PDDL**
- [x] **1. Volver a ejecutar la Parte 4.** `camera1` completa y trazas actualizadas el 2026-12-04. La 4.4 usa solo Dual-BFWS, porque el enunciado pide ejecutar «el planificador» y no comparar planificadores: coste 13, 345 nodos generados y 249 expandidos. Comparada con el caso base. La 4.2 y la 4.3 se ajustaron a la traza nueva.
- [x] **2. Nombres de los ficheros de ejecución.** Renombrados con `git mv` el 2026-12-04: `rovers_parte2.2_ejecucion.txt`, `rovers_parte4_ejecucion_bfws.txt` y `rovers_parte4_ejecucion_lama.txt`.
- [ ] **3. *(Opcional)* Pasar 2.1 y 2.2 por `lama-first`.** Solo constan ejecutados con BFWS. El enunciado pide ejecutar «el planificador» y el profesor prueba el código con BFWS «y/o» `lama-first`, así que basta como comprobación y no hace falta documentarlo en la memoria.

**Memoria**
- [ ] **4. Reescribir con palabras propias** las secciones redactadas por la IA: 1.2–1.4, 2.1, 2.2, 3.1–3.3, 4.1–4.4 y dificultades encontradas.
- [ ] **5. Ajustar la declaración de uso de IA.** Actualizada el 2026-12-04 con el estado actual: artículo de BFWS para la 1.4 y la 3.3, búsquedas propias de la IA usadas solo para detectar errores, y un punto «Contenido descartado» con las explicaciones y los costes mínimos eliminados. Falta volver a ajustarla cuando se reescriban las secciones con palabras propias (pendiente 4), para indicar qué partes reescribió el grupo.
- [x] **4b. Rellenar los huecos que dejó la limpieza del 2026-12-04.** Se quitó de la memoria todo lo que venía del conocimiento de la IA o de cálculos propios de la IA: teoría de BFWS, FF y LAMA, citas, costes mínimos y la comprobación sin `different`. Ya no queda ningún `% PENDIENTE` en el `.tex`. Los que exigían el enunciado o la rúbrica:
  - [x] 1.4: resumen de Dual-BFWS sacado del artículo (Lipovetzky y Geffner, 2017, pp. 3590–3596; leído el texto completo del PDF de AAAI) y referencia APA añadida. Páginas: *satisficing* en la 3591, *Definition 1* en la 3592, f5 y #g en la 3593, Dual-BFWS en la 3594.
  - [x] 3.1 y 3.2: no hace falta explicar a fondo el porqué; la 1.4 ya dice, citando el artículo, que el planificador busca planes no necesariamente óptimos.
  - [x] 3.3 (C3.3): conclusiones fundamentadas solo con el artículo de BFWS: cota de estados de novedad 1 (p. 3593), planes no necesariamente óptimos y Dual-BFWS (pp. 3591 y 3594), y preferencia por #g (p. 3593).
  - [x] 4.4: ya no hace falta; la 4.4 solo usa Dual-BFWS.
  - Copia de la versión anterior: `C:\Users\alexi\AppData\Local\Temp\claude\s\688693045284\scratchpad\Memoria_Actividad2_antes_de_limpiar.tex`, o `git show HEAD:Actividad_2/Development/Memoria_Actividad2/Memoria_Actividad2.tex`.
- [x] **6. Recortar a 8 páginas.** Hecho el 2026-12-04: las Partes 1–4 y las dificultades ocupan de la página 2 a la 9. La declaración de IA empieza en la 9 y las referencias están en la 10. Si estas dos cuentan para el límite, se pasaría a unas 9,5 páginas (ver dudas, sección 7). Si la reescritura con palabras propias alarga el texto, hay que volver a comprobarlo.
- [x] **7. Apellido de Ignacio en la portada** (`\integrantes`, línea 65 del `.tex`).
- [ ] **8. Recompilar el PDF** después del último cambio y revisarlo entero.

**Antes de entregar**
- [x] **9. Comparar con la versión de Ignacio** y quedarse con la mejor de cada apartado (C1). Hecho el 2026-12-04: ver la columna «En la memoria» de la tabla de estado.
- [ ] **10. Revisión final:** nombres exactos de los `.pddl`, sin caracteres fuera de ASCII (comprobado el 2026-12-04, repetir si cambian) y métricas iguales en las tablas y en el texto.
- [ ] **11. Hoja de control:** localizarla en la plataforma y rellenarla.
- [ ] **12. Entrega el 2026-12-07:** los dos suben los mismos 4 `.pddl` y el mismo PDF, con los dos nombres en la portada.

Las dudas por resolver están en la sección 7.

---

## 2. Análisis de la actividad

### 2.1 Qué se pide

| Parte | Contenido | Puntos |
|---|---|---:|
| 1 | Entorno, encadenamiento adelante/atrás, ejecución del caso base | 4,0 |
| 2 | Dos variantes independientes del **problema** (no se toca el dominio) | 2,0 |
| 3 | Ejecución y comparación de ambas variantes con el caso base | 2,0 |
| 4 | Modificar el **dominio**: *waypoints* adecuados para el *lander* y remolque entre dos *rovers* | 2,0 |
| | **Total** | **10,0** |

- La Parte 1 vale el 40 %, y tres de sus cuatro apartados son razonamiento y análisis, no código.
- El código solo da 2 puntos directos (C2.1, C2.3, C4.1 y C4.2, 0,5 cada uno), pero puede restar hasta 6.
- Para los niveles altos, la rúbrica pide justificación profunda, ejemplos y análisis detallado.

### 2.2 Entregables

Los nombres deben ser exactos.

- [ ] `rovers_parte2.1_problema.pddl` (Alexis)
- [ ] `rovers_parte2.2_problema.pddl` (Alexis)
- [ ] `rovers_parte4_dominio.pddl` (Ignacio)
- [ ] `rovers_parte4_problema.pddl` (Ignacio)
- [ ] Memoria en PDF, como fichero independiente y dividida en cuatro partes
- [ ] Hoja de control, mencionada en clase (localizarla en la plataforma)

### 2.3 Qué incluir en cada análisis (1.4, 3.1, 3.2 y 4.4)

- [ ] Planificador usado
- [ ] Información disponible sobre su configuración
- [ ] Búsqueda o búsquedas ejecutadas
- [ ] Coste del plan
- [ ] Nodos generados y expandidos, si se dispone del dato
- [ ] Comentario general del plan (no hace falta listar las acciones)
- [ ] En 1.4: citar el artículo científico del planificador para explicar la traza

### 2.4 Penalizaciones

| Motivo | Penalización |
|---|---|
| Memoria de más de 8 páginas y hasta 12 (sin portada ni apéndices) | −0,5 |
| Memoria de más de 12 páginas, o estructura poco clara | −1 |
| Formato correcto, pero la estructura dificulta la evaluación | −2 |
| Formato incorrecto y estructura poco clara | −3 |
| Código no válido o mal nombrado en la Parte 2/3 | −2 |
| Código no válido o mal nombrado en la Parte 4 | −4 |
| Código no válido o mal nombrado en ambas | −6 |
| IA como apoyo a la redacción, **con** declaración | 0 |
| IA solo para código o revisión formal, **con** declaración | 0 |
| IA como apoyo en las respuestas, con elaboración personal y declaración | −3 |
| IA en las respuestas, con cierta elaboración y **sin** declaración | −5 |
| Respuestas hechas con IA sin elaboración propia | −10 |

Formato de la memoria: Calibri o similar, 12 pt, interlineado 1,5, solo PDF.

### 2.5 Observaciones sobre el enunciado y la rúbrica

1. **3.3 solo aparece en la rúbrica** (C3.3, 0,5 pts): conclusiones con fundamentación teórica. El enunciado no lo pregunta.
2. **La numeración de la Parte 4 no coincide:**

   | Enunciado | Rúbrica |
   |---|---|
   | 4.1 descripción en la memoria | C4.3 |
   | 4.2 fichero de dominio | C4.1 |
   | 4.3 caso de prueba | C4.2 |
   | 4.4 ejecución y análisis | C4.4 |

3. **C3.2 se contradice:** el texto dice «en este caso valdría 1 punto», pero la columna da 0,5. La suma de 10 solo cuadra con 0,5.
4. **C2.4:** el título pide comentarios explicativos, pero sus niveles evalúan originalidad y referencias. Conviene cubrir ambas cosas.
5. El PDDL debe ser de autoría al menos parcial. Si se toma algo de otro dominio, hay que referenciarlo.

### 2.6 Comprobaciones técnicas

**Generales**
- Sin tildes, ñ ni otros caracteres no ASCII en los `.pddl`, **incluidos los comentarios**.
- Solo PDDL 1.2: sin *fluents* numéricos, funciones ni comparaciones (`>`, `<`, `increase`...).
- El dominio base declara solo `:typing :strips`. Si se usa algo más, hay que declararlo y probarlo con los dos planificadores.
- Planificadores de corrección: *BFWS-dual-ff-parser* y/o *lama-first*.

**Dominio y problema base**
- `navigate-bat` exige a la vez `can_traverse` (por *rover*), `visible`, `available` y batería. Las dos primeras relaciones son direccionales.
- `lower` solo está declarado entre niveles consecutivos (b0–b5).
- `recharge` y las tres acciones `communicate_*` son las que usan `at_lander`.
- `supports`, `on_board`, `calibration_target` y `store_of` hacen que cada *rover* necesite su propio equipo.

**2.1 y 2.2**
- Las dos parten del **problema inicial**; no son acumulativas.
- En 2.2 no se modifica `rover0`, y `rover1` tiene su propia batería con nivel b2.
- En 2.2, contrastar los objetivos con las muestras declaradas, los modos que soporta cada cámara y la visibilidad.

**Parte 4**
- Los dos *rovers* del remolque deben ser **diferentes**: decidir cómo se expresa.
- Los cambios deben ser genéricos, sin depender del número ni del nombre de *rovers* o *landers*.
- Los tres vehículos empiezan y terminan en el mismo punto, y se consume batería de ambos *rovers*.
- El *lander* no puede usarse en un lugar no adecuado: revisar todos los operadores donde participa.
- El caso de prueba debe **utilizar** los elementos nuevos.

---

## 3. División de tareas en paralelo

| | Alexis Barra | Ignacio |
|---|---|---|
| **Bloque** | Variantes del **problema** (Partes 2 y 3) | Razonamiento y **dominio** (Partes 1 y 4) |
| Parte 1 | 1.1 (1,0) | 1.2, 1.3 y 1.4 (3,0) |
| Parte 2 | 2.1 y 2.2 (2,0) | – |
| Parte 3 | 3.1, 3.2 y 3.3 (2,0) | – |
| Parte 4 | – | 4.1, 4.2, 4.3 y 4.4 (2,0) |
| **Total** | **5,0** | **5,0** |

### 3.1 Cómo se evita cada bloqueo

| Posible bloqueo | Cómo se evita |
|---|---|
| 3.1 y 3.2 necesitan los datos del caso base (1.4) | Alexis ejecuta el caso base por su cuenta (A0) |
| Elegir un planificador común | Cada análisis usa un planificador; probar también con el otro de referencia es opcional |
| La Parte 4 necesita dos *rovers*, como 2.2 | Ignacio parte del **código base** y define el segundo *rover* en 4.3; no usa 2.2 |
| El dominio y su prueba dependen entre sí | Toda la Parte 4 es de Ignacio |
| 3.3 necesita 3.1 y 3.2 | Las tres son de Alexis |
| Esperar a la plantilla de la memoria | Cada uno redacta en sus propios ficheros y se unen en C1 |
| Conflictos en git | Cada uno edita solo sus ficheros y sus tablas de este documento |

No hay dependencias entre personas hasta el cierre. El cierre (C1–C4) sí es conjunto: hay que juntar las dos mitades y revisarlas.

### 3.2 Orden de trabajo

| Fase | Alexis | Ignacio |
|---|---|---|
| **F1** | A0, 1.1 | I0, 1.2, 1.3 |
| **F2** | 2.1, 2.2 | 1.4, 4.2 |
| **F3** | 3.1, 3.2 | 4.3, 4.4 |
| **F4** | 3.3, AV | 4.1, IV |
| **Cierre** | C1, C3, C4 | C2, C3, C4 |

Las fases son orientativas: cada uno puede ir a su ritmo.

**Fechas propuestas** (falta acordarlas con Ignacio):

| Fase | Fechas |
|---|---|
| Clases y F1 | 30-nov a 1-dic |
| F2 | 2 a 3-dic |
| F3 | 4-dic |
| F4 | 5-dic |
| Cierre | 6-dic |
| Entrega límite | 7-dic |

### 3.3 Presupuesto de páginas (máximo 8)

| Alexis | Pág. | Ignacio | Pág. |
|---|---:|---|---:|
| 1.1 | 0,5 | 1.2 y 1.3 | 1,5 |
| Parte 2 | 1,25 | 1.4 | 0,75 |
| Parte 3 | 1,75 | Parte 4 | 1,75 |
| **Total** | **3,5** | **Total** | **4,0** |

Quedan 0,5 páginas para dificultades, declaración de IA y referencias. Las capturas van al apéndice, que no cuenta, salvo las imprescindibles para 1.1.

---

## 4. Checklist por persona

Las casillas de 4.1 y 4.2 se rellenaron al principio y no están al día. El estado real está en la sección 1. La sección 4.3 sí está actualizada.

El 2026-11-29 el servicio `https://solver.planning.domains:5001/package` respondió y listaba `dual-bfws-ffparser` y `lama-first`. El 2026-11-30 se obtuvo un plan de 4 acciones para el mundo de bloques (`contenido_curso/Temas/Tema8/labs/Mundo_de_bloques_PDDL/problem.plan`, que no indica el planificador usado). El caso base del *rover* sigue sin ejecutarse. Alternativa en línea: editor.planning.domains. El servicio falló durante el laboratorio de clase; ver el plan alternativo en 11.5.

### 4.1 Alexis

**A0 — Clases** (tramos y detalle en la sección 11)
- [ ] Semana 9, min 32–56: explicación de la actividad
- [ ] Semana 10, min 3–28, 39–46 y 52–130: laboratorio de PDDL
- [ ] Semana 11, min 10–55: teoría de planificación
- [ ] Material «PDL Lab» descargado de la plataforma (en `PDDL/` están el mundo de bloques y la inspección industrial; faltan las diapositivas)

**A0 — Entorno**
- [x] VS Code instalado
- [x] Extensión PDDL (`jan-dolejsi.pddl` 2.28.2)
- [x] Planificador remoto configurado
- [ ] Caso base ejecutado con los dos planificadores y métricas en la sección 5

**Parte 1**
- [ ] **1.1** Capturas de la instalación, la configuración y una ejecución, con breve explicación

**Parte 2**
- [ ] **2.1** *Waypoint* nuevo conectado con dos anteriores
- [ ] **2.1** Muestras de suelo y roca, y objetivos de comunicarlas
- [ ] **2.1** Objetivo: el *rover* termina en `waypoint1`
- [ ] **2.1** Comentarios en el código y sección en la memoria
- [ ] **2.2** `rover1` con movimiento, fotografía y batería propia en b2
- [ ] **2.2** `rover0` sin modificar (comprobar con `diff`)
- [ ] **2.2** Comunicar todas las muestras de suelo y roca
- [ ] **2.2** Comunicar fotos de todos los objetivos en los tres modos
- [ ] **2.2** Comentarios en el código y sección en la memoria

**Parte 3**
- [ ] **3.1** Análisis (lista 2.3) y comparación con el caso base
- [ ] **3.1** ¿Hay movimientos innecesarios? ¿Por qué?
- [ ] **3.2** Análisis (lista 2.3) y comparación con el plan original
- [ ] **3.2** ¿Se usa `rover1`? ¿De la mejor forma? ¿Por qué?
- [ ] **3.3** Conclusiones con fundamentación teórica

**AV — Validación propia** (la columna de `lama-first` es opcional)
- [ ] Nombres exactos y sin caracteres no ASCII (ver 4.3)
- [ ] Probados con el dominio **original**

| Fichero | dual-bfws-ffparser | lama-first |
|---|:-:|:-:|
| `rovers_parte2.1_problema.pddl` | ⬜ | ⬜ |
| `rovers_parte2.2_problema.pddl` | ⬜ | ⬜ |

### 4.2 Ignacio

**I0 — Clases** (tramos y detalle en la sección 11)
- [ ] Semana 9, min 32–56: explicación de la actividad
- [ ] Semana 10, min 3–28, 39–46 y 52–130: laboratorio de PDDL
- [ ] Semana 11, min 10–55: teoría de planificación
- [ ] Material «PDL Lab» descargado de la plataforma
- [ ] Clase siguiente a la semana 11, o material del tema 7: encadenamiento hacia atrás (1.3)

**I0 — Entorno**
- [ ] VS Code instalado
- [ ] Extensión PDDL (`jan-dolejsi.pddl`)
- [ ] Planificador remoto configurado
- [ ] Caso base ejecutado con los dos planificadores y métricas en la sección 5

**Parte 1**
- [ ] **1.2** Acciones instanciadas y parámetros desde el estado inicial
- [ ] **1.2** Explicación de cómo se llega a ellas, con ejemplos
- [ ] **1.3** Acciones y parámetros considerados a partir del *goal*
- [ ] **1.3** Explicación de cómo se llega a ellas, con ejemplos
- [ ] **1.4** Elección del planificador y ejecución
- [ ] **1.4** Análisis del plan y de la traza (lista 2.3) con cita del artículo

**Parte 4** (partiendo del código base)
- [x] **4.2** Representar qué *waypoints* son adecuados para el *lander*
- [x] **4.2** Impedir usar el *lander* fuera de un lugar adecuado
- [x] **4.2** Operador de remolque con dos *rovers* diferentes y gasto de ambas baterías
- [x] **4.2** Cambios genéricos y comentados
- [x] **4.1** Descripción en la memoria de elementos y acciones nuevas
- [x] **4.3** Estado inicial (con dos *rovers*) y objetivos donde se note la modificación
- [x] **4.4** Ejecución, análisis (lista 2.3) y reflexión crítica sobre mejoras
- [ ] **4.4** Opcional: mismo caso con y sin el operador nuevo

**IV — Validación propia**
- [ ] Nombres exactos y sin caracteres no ASCII (ver 4.3)

| Ficheros | dual-bfws-ffparser | lama-first |
|---|:-:|:-:|
| `rovers_parte4_dominio.pddl` + `rovers_parte4_problema.pddl` | ✅ | ✅ |

### 4.3 Cierre conjunto

Comprobación de caracteres (no debe devolver nada): `LC_ALL=C grep -nP '[^\x00-\x7F]' *.pddl`

- [x] **C1** Versión de Ignacio recibida y comparada apartado por apartado
- [x] **C1** Elegida la mejor versión de cada apartado y de cada `.pddl`
- [x] **C2** Portada con los dos nombres completos
- [x] **C2** Calibri o similar, 12 pt e interlineado 1,5
- [x] **C2** Máximo 8 páginas sin portada ni apéndices
- [x] **C2** Apéndice con al menos una captura de la salida del planificador
- [ ] **C2** Dificultades encontradas (borrador redactado; falta reescribirlo)
- [x] **C2** Referencias APA: planificadores, dominio IPC 2006, PDDL 1.2 y herramientas
- [ ] **C2** Declaración de uso de IA acordada entre ambos
- [ ] **C3** Cada `.pddl` final ejecutado con al menos uno de los planificadores de referencia
- [ ] **C3** Las métricas del caso base de 1.4 y de la Parte 3 coinciden
- [ ] **C4** Hoja de control enviada
- [ ] **C4** Los dos suben **los mismos** 4 ficheros y el mismo PDF

---

## 5. Tablas de métricas

Rellenar solo con datos de ejecuciones reales y guardar la traza de cada una.

### 5.1 Alexis

| Caso | Planificador | Búsqueda(s) | Coste del plan | Generados | Expandidos | Tiempo | Traza |
|---|---|---|---:|---:|---:|---:|---|
| Base | dual-bfws-ffparser | 1-BFWS | 12 | 166 | 113 | 0,00046 s | apéndice B de la memoria |
| Base | lama-first | | | | | | |
| 2.1 | dual-bfws-ffparser | 1-BFWS | 22 | 428 | 248 | 0,00153 s | `rovers_parte2.1_ejecucion.txt` |
| 2.1 | lama-first | | | | | | |
| 2.2 | dual-bfws-ffparser | 1-BFWS | 45 | 772 | 399 | 0,00335 s | `rovers_parte2.2_ejecucion.txt` |
| 2.2 | lama-first | | | | | | |

### 5.2 Ignacio

| Caso | Planificador | Búsqueda(s) | Coste del plan | Generados | Expandidos | Tiempo | Traza |
|---|---|---|---:|---:|---:|---:|---|
| Base | dual-bfws-ffparser | | | | | | |
| Base | lama-first | | | | | | |
| 4 | dual-bfws-ffparser | 1-BFWS | 17 | 349 | 255 | 0,001198 s | `rovers_parte4_ejecucion_bfws.txt` (versión de Ignacio, ejecutada de nuevo por Alexis el 2026-12-04 con el mismo resultado; variantes A–D en `Codigo_base/pruebas_parte4/`) |
| 4 | lama-first | lazy greedy | 16 | 461 | 42 | 0,001615 s | `rovers_parte4_ejecucion_lama.txt` (ejecutada de nuevo el 2026-12-04 con el mismo resultado; no se usa en la memoria, pero confirma que `:equality` funciona con los dos planificadores) |

---

## 6. Decisiones

Cada uno decide lo de su bloque sin esperar al otro y lo anota.

### 6.1 Alexis

| Fecha | Decisión | Motivo |
|---|---|---|
| | Conexiones del *waypoint* nuevo (2.1) | |
| | Posición, rutas, cámara y batería máxima de `rover1` (2.2) | |

### 6.2 Ignacio

| Fecha | Decisión | Motivo |
|---|---|---|
| 2026-12-04 | Cómo representar los *waypoints* adecuados (4): predicado `waypoint_available_for_lander ?w ?l` | Incluir el *lander* permite lugares distintos por *lander* (genérico) |
| 2026-12-04 | Cómo garantizar que los *rovers* son diferentes (4): predicado estático `different`, declarado en un sentido | Solo STRIPS y tipos; basta un sentido porque el planificador elige el orden |
| 2026-12-04 | Caso de prueba (4.3): `rover1` igual que `rover0`; solo wp3 adecuado; *lander* empieza en wp2; tramo wp2–wp3 para ambos; metas del caso base | Obliga a remolcar antes de comunicar o recargar; sin `different` no hay solución |

### 6.3 Comunes

| Fecha | Decisión | Acordada por |
|---|---|---|
| 2026-11-29 | Reparto por bloques sin dependencias entre personas | propuesto; falta confirmación de Ignacio |
| 2026-11-29 | Ejecutar todo con los dos planificadores de referencia | propuesto; falta confirmación de Ignacio |
| 2026-12-04 | La validación con el segundo planificador de referencia pasa a ser opcional: el enunciado pide ejecutar «el planificador» y la corrección usa BFWS «y/o» `lama-first` | Alexis |
| 2026-12-04 | Merge: se entrega la Parte 4 de Ignacio (`:equality`, variantes A–D), y todo el análisis de la memoria usa solo Dual-BFWS | Alexis |
| 2026-12-04 | Se mantiene el reparto, pero Alexis desarrolla todas las partes para aprender; al recibir la versión de Ignacio se comparan y se queda la mejor de cada apartado | Alexis |

## 7. Dudas para el profesor

- [ ] ¿A qué hora y en qué zona horaria cierra la entrega?
- [ ] ¿C3.2 vale 0,5 o 1 punto? (la rúbrica dice 1 entre paréntesis)
- [x] ¿Las referencias cuentan dentro de las 8 páginas? Según el grupo, no; la declaración de IA sí. Además, desde el 2026-12-04 el cuerpo, la declaración y las referencias caben en las páginas 2 a 9, así que no afecta.
- [x] ¿Entrega una sola persona o las dos? Las dos, el mismo trabajo y con todos los nombres en la portada (semana 9, min 35–36)
- [ ] ¿Se entrega en un ZIP o en ficheros sueltos?
- [ ] ¿Dónde está la hoja de control?

### Pendiente de confirmar en el grupo

- [x] Apellido de Ignacio (portada): Azofeifa
- [x] Fecha de entrega: 2026-12-07
- [ ] Ignacio está en uno de los grupos del profesor (22, 23, 27 o 42)
- [ ] Los dos están inscritos en el mismo equipo en la plataforma
- [ ] Acceso de Ignacio al repositorio

## 8. Dificultades encontradas

Anotarlas sobre la marcha: el enunciado exige este apartado en la memoria.

| Fecha | Quién | Problema | Solución |
|---|---|---|---|
| 2026-12 | Grupo | Servicio remoto inestable (falló en el laboratorio) | Repetir las ejecuciones más tarde |
| 2026-12-02/03 | Alexis | Conexiones en un sentido y metas imposibles en 2.1 y 2.2: sin error de sintaxis, solo «sin plan» | Revisar hecho por hecho el estado inicial |
| 2026-12-04 | Alexis | `tow_lander` puesto como meta (símbolo no declarado) | La meta describe un estado: se dejó que el planificador elija remolcar |
| 2026-12-04 | Alexis | Caso de prueba de la Parte 4 que no usaba la restricción (todos los *waypoints* adecuados) | Solo wp3 adecuado y *lander* en wp2 |
| 2026-12-04 | Alexis | `camera1-` sin espacio y aviso del editor que no desaparecía | Añadir el espacio y reiniciar VS Code |

## 9. Registro de uso de IA

Base para la declaración de la memoria.

| Fecha | Quién | Herramienta | Uso |
|---|---|---|---|
| 2026-11-29 | Alexis | Claude Code | Análisis del enunciado y la rúbrica, reparto de tareas y creación de este documento |
| 2026-11-30 | Alexis | Claude Code | Lectura de las transcripciones de clase y elaboración de la guía de la sección 11 |
| 2026-12-01 | Alexis | Claude Code | Commit y push de los cambios y actualización de este documento y del README |
| 2026-12-01 | Alexis | Claude Code | Esqueleto de la memoria en LaTeX (portada, títulos y formato, sin desarrollo), actualización de este documento y commit |
| 2026-12-02 | Alexis | Claude Code | Recorte de capturas y redacción del apéndice de instalación (1.1); explicación de encadenamiento hacia delante y hacia atrás y de BFWS; redacción de 1.2, 1.3 y 1.4 a partir de borradores; apéndice con la salida del planificador; referencias APA; corrección ortográfica |
| 2026-12-02 | Alexis | Claude Code | Revisión del problema 2.1 (errores señalados, corregidos por Alexis), comprobación de que tiene solución y plan mínimo (19 acciones); redacción de 2.1 a partir del borrador; commits |
| 2026-12-03 | Alexis | Claude Code | Revisión del problema 2.2 (errores señalados, corregidos por Alexis); comentarios y formato del fichero; redacción de 2.2, 3.1, 3.2 y 3.3 con los datos de las ejecuciones; coste mínimo del 2.2 (40); declaración de uso de IA; commits |
| 2026-12-04 | Alexis | Claude Code | Comprobación en el enunciado y la rúbrica de si hace falta ejecutar con dos planificadores; reorganización de los pendientes de este documento |
| 2026-12-04 | Alexis | Claude Code | Comparación de la versión de Alexis con la memoria actual: detectado análisis propio perdido en el merge y en los recortes por propuestas erróneas de la IA; restaurado con aprobación de Alexis y compensado sin quitar texto suyo. Corregida además una afirmación de la 3.3 que había perdido la formulación prudente |
| 2026-12-04 | Alexis | Claude Code | Declaración de uso de IA reducida a un párrafo, como pide el enunciado; sección 4.2 eliminada y fichero de dominio nombrado en la 4.1 con la cita de la IPC 2006 |
| 2026-12-04 | Alexis | Claude Code | Revisión de repeticiones en el cuerpo y eliminación de las aprobadas por Alexis (cifras repetidas de las tablas, explicaciones duplicadas en 1.2, 1.3, 3.1–3.3 y 4.4, y dos puntos de dificultades unidos); después, frase de `calibrate` en 1.2 y dos frases de relleno en 1.1 y 1.4 |
| 2026-12-04 | Alexis | Claude Code | Recorte de la memoria a 8 páginas: listas convertidas en párrafos, tabla del caso base integrada en el texto y en la tabla de la Parte 3, 1.1 remitida al apéndice A y frases redundantes eliminadas, sin quitar datos ni citas |
| 2026-12-04 | Alexis | Claude Code | Análisis de las dos versiones y merge: código de la Parte 4 de Ignacio en `Codigo_base`, 1.2–1.4 y 4.1–4.4 combinadas en la memoria solo con BFWS, dificultades, declaración de IA y referencias unidas (Dolejsi y la IPC 2006 verificadas en la web); respaldo de la versión de Alexis |
| 2026-12-04 | Alexis | Claude Code | Actualización de la declaración de uso de IA de la memoria |
| 2026-12-04 | Alexis | Claude Code | Redacción de la fundamentación de la 3.3 solo con el artículo de BFWS y los datos de las trazas |
| 2026-12-04 | Alexis | Claude Code | Comprobación en el enunciado y la rúbrica de que la 4.4 no pide comparar planificadores; reescritura de la 4.4 solo con la traza actualizada de Dual-BFWS y ajuste de la 4.2 y la 4.3 |
| 2026-12-04 | Alexis | Claude Code | Descarga y lectura del artículo de BFWS (Lipovetzky y Geffner, 2017); resumen de Dual-BFWS para la 1.4 hecho solo con el contenido del artículo; referencia APA |
| 2026-12-04 | Alexis | Claude Code | Limpieza de la memoria: eliminado todo contenido basado en conocimiento propio de la IA o en sus cálculos (teoría, citas, costes mínimos, comprobación sin `different`); se dejó solo lo que se apoya en el código y en las trazas de ejecución |
| 2026-12-04 | Alexis | Claude Code | Revisión del dominio y del problema de la Parte 4 (errores señalados, corregidos por el grupo); corrección de dos comentarios del dominio; propuesta y aplicación de los cambios del caso de prueba; comprobación de solución con un BFS propio (mínimo 13, sin solución sin `different`); mejora de la redacción de 4.1 y redacción de 4.2, 4.3, 4.4 y dificultades encontradas; corrección de un comentario del problema de la Parte 4; actualización de la declaración de IA y de este documento; commit y push |

## 10. Bitácora

| Fecha | Quién | Avance |
|---|---|---|
| 2026-11-29 | Alexis | Documento de seguimiento creado |
| 2026-11-29 | Alexis | Reparto rehecho en dos bloques paralelos sin bloqueos |
| 2026-11-29 | Alexis | Creado `PASOS.txt` con los pasos de cada integrante |
| 2026-11-30 | Alexis | Añadidas la fecha de entrega, las reglas dadas en clase y la guía de clases (sección 11) |
| 2026-11-30 | Alexis | Primera prueba con PDDL: plan obtenido para el mundo de bloques |
| 2026-12-01 | Alexis | Extensión PDDL y planificador remoto configurados; ejemplos de PDDL subidos al repositorio |
| 2026-12-01 | Alexis | Esqueleto de la memoria en `Development/Memoria_Actividad2/Memoria_Actividad2.tex`; falta el contenido y el apellido de Ignacio |
| 2026-12-02 | Alexis | Memoria: 1.1 (apéndice de instalación), 1.2, 1.3, 1.4 y apéndice B; problema 2.1 y sección 2.1 |
| 2026-12-03 | Alexis | Problema 2.2; memoria: 2.2, 3.1, 3.2, 3.3 y declaración de IA; merge y push a `main` |
| 2026-12-04 | Alexis | Parte 4: dominio y problema terminados y ejecutados con BFWS y LAMA (coste 14, mínimo 13); memoria: 4.1, 4.3 y 4.4. Pendientes en la sección 1 |
| 2026-12-04 | Alexis | Memoria limpiada: solo queda lo que se apoya en el código y en las trazas; huecos marcados con `% PENDIENTE` |
| 2026-12-04 | Alexis | Sección 1 reorganizada: estado por apartado con columna para la versión de Ignacio, cierre con comparación de versiones y lista única de pendientes; validación con `lama-first` marcada como opcional |
| 2026-12-04 | Alexis | Merge con la versión de Ignacio; respaldo en `Respaldo_version_Alexis/` y en la etiqueta `respaldo-version-alexis` |
| 2026-12-04 | Alexis | Parte 4 de Ignacio ejecutada de nuevo con BFWS y LAMA desde `Codigo_base`: mismos resultados que sus trazas |
| 2026-12-04 | Alexis | Memoria recortada a 8 páginas de cuerpo (de 21 a 19 páginas en total) |
| 2026-12-04 | Alexis | Tabla 3 traspuesta y repeticiones eliminadas: el cuerpo termina hacia la mitad de la página 9, con margen para la reescritura |
| 2026-12-04 | Alexis | Declaración de IA reducida a un párrafo y sección 4.2 eliminada: el cuerpo, la declaración y las referencias caben en las páginas 2 a 9 |
| 2026-12-04 | Alexis | Recuperado el análisis propio perdido en el merge y en los recortes (1.2, 1.3, 3.1, 3.2, 3.3, suposiciones de la 4.1, dificultades); compensado con recortes de texto de Ignacio y del resumen del artículo y con un formato más compacto de listas y tablas. Todo cabe en las páginas 2 a 9; la memoria tiene 16 páginas |

---

## 11. Guía de clases

Elaborada a partir de las transcripciones automáticas, que contienen errores; los minutos son aproximados. La semana 1 no tiene transcripción y no se ha revisado. `Clases/` está excluida de git (4 GB), así que Ignacio debe ver las grabaciones en la plataforma. La numeración es la de las carpetas de `Clases/`.

### 11.1 Qué ver y en qué orden

| Orden | Clase | Minutos | Contenido |
|---|---|---|---|
| 1 | Semana 9 | 32–56 | Actividad 2: partes, entrega, rúbrica, IA; desde el 53 se abre el código del *rover* |
| 2 | Semana 10 | 3–15 | Qué es planificar; dominio, problema y planificador |
| | | 16–21 | `lama-first` y BFWS |
| | | 21–28 | Editor en línea (a partir del 28 falla el servidor) |
| | | 39–46 | VS Code, extensión PDDL y planificador remoto |
| | | 47–51 y 55 | Alternativas si falla el servidor |
| | | 52–73 | Enlace entre dominio y problema; predicados |
| | | 73–92 | Acciones, precondiciones y efectos |
| | | 93–96 | Objetos, estado inicial y meta |
| | | 97–102 | Pregunta tipo examen: ¿es aplicable una acción? |
| | | 103–130 | Inspección industrial, el ejemplo más parecido al *rover* |
| 3 | Semana 11 | 10–31 | Estados, *fluents* e instanciación |
| | | 32–47 | Ejemplo de logística: tipos, acciones y efectos |
| | | 48–54 | Planificación hacia delante y hacia atrás |
| Opcional | Semana 6 | completa | Greedy, A* y heurísticas |

**Material del laboratorio:** plataforma → Documentación → Juárez Castillo → Materiales de la clase → «PDL Lab» (mundo de bloques, inspección industrial y diapositivas).

### 11.2 Qué clase sirve para cada tarea

| Tarea | Clase y minutos | Qué buscar |
|---|---|---|
| A0, I0, 1.1 | S10: 21–28, 39–46 | Pasos de instalación y ejecución |
| 1.2 | S10: 97–102 · S11: 24–31, 48–54 | Comprobar las precondiciones una a una y explicar por qué se cumplen; instanciar los parámetros según su tipo |
| 1.3 | S11: 49 (solo el concepto) | **Falta el ejemplo práctico**: la clase acaba antes. El profesor anunció que lo retomaría en la siguiente, de 2 h |
| 1.4 | S10: 16–21 | Nociones de cada planificador; pide ampliarlas con los artículos |
| 2.1 | S10: 93–96, 108–109 | Objetos, estado inicial y meta; diferencia entre ver un punto y poder llegar a él |
| 2.2 | S10: 103–130 | Robot, cámara y modos admitidos, batería por niveles, firma de los predicados |
| 3.1, 3.2 | S9: 44 · S10: 16–21, 56 | El plan puede no ser óptimo y cambiar según el planificador |
| 3.3 | S10: 16–21 · S11: 11–22 · S6 | Relación con la búsqueda, heurísticas, planificación clásica |
| 4.1, 4.2 | S9: 41–42 · S10: 73–92, 110–124 · S11: 41–47 | Describir las suposiciones y explicar los cambios; efectos que añaden y eliminan; tipos |
| 4.2 (*rovers* diferentes) | S11: 42, 45 | Precondición de que dos lugares sean distintos. Está en pseudocódigo: hay que pasarlo a PDDL y probarlo |
| 4.3, 4.4 | S9: 41 | Validar con casos propios y sacar conclusiones |

### 11.3 Conceptos de clase que conviene manejar

- **Dominio y problema:** el dominio define predicados y acciones; el problema, objetos, estado inicial y meta. El problema se enlaza por el nombre del dominio.
- **Estado:** conjunto de predicados instanciados (*fluents*). Lo que no aparece se considera falso (S11: 27).
- **Acción:** aplicable solo si se cumplen **todas** sus precondiciones. Con `not`, el efecto elimina un hecho; sin `not`, lo añade; el resto se mantiene (S10: 80–83).
- **Meta:** conjunto de hechos que deben cumplirse; se alcanza cuando es subconjunto del estado (S11: 48).
- **Firma y tipos:** los argumentos deben coincidir en orden y tipo (S10: 123–124). Un predicado bien formado puede ser falso en el estado inicial (S10: 125–126).
- **Hacia delante:** se parte del estado inicial y se consideran todas las acciones ejecutables, aunque no acerquen a la meta (S11: 51–54).
- **Hacia atrás:** se parte de la meta y se buscan los requisitos que llevan a ella (S11: 49).
- **`lama-first`:** se guía por hitos (*landmarks*) y otra heurística, y devuelve la primera solución (S10: 16–19).
- **BFWS:** combina el progreso hacia la meta y la novedad de los estados (S10: 20).

**Artículos para 1.4.** En clase se citan por año (2010 para LAMA y 2017 para BFWS). Probablemente son los siguientes; contrastar con las diapositivas antes de citarlos:
- Richter, S. y Westphal, M. (2010). The LAMA planner: Guiding cost-based anytime planning with landmarks. *Journal of Artificial Intelligence Research, 39*.
- Lipovetzky, N. y Geffner, H. (2017). Best-first width search: Exploration and exploitation in classical planning. *AAAI-17*.

### 11.4 Indicaciones del profesor (semana 9)

| Min | Indicación |
|---|---|
| 6 | Entrega el 7 de diciembre (también en las semanas 2, 7, 8 y 11) |
| 9 | Equipos solo con compañeros de los grupos 22, 23, 27 y 42 |
| 34–36 | Máximo 5 integrantes; hay una hoja de control; nombres en la portada. Cada uno sube el mismo documento |
| 37–38 | Cuidado con las diferencias horarias al entregar |
| 39 | La memoria sigue el orden de las partes 1 a 4 |
| 40 | Se evalúa sobre todo el razonamiento sobre los resultados |
| 41–42 | Parte 4: describir suposiciones, explicar los cambios con palabras propias, validar y concluir |
| 44 | El planificador no tiene por qué dar el plan óptimo: **no «corregir» el caso para lograrlo** |
| 45–46 | Solo PDF; el apéndice, breve, porque puede no revisarse |
| 47 | IA: no usarla para generar las respuestas ni su justificación. Sobre el código, la transcripción es ambigua; la rúbrica admite asistencia declarada |

El profesor insiste en que la Parte 4 se parece al ejercicio del examen que vale 5 puntos: conviene que los dos la entiendan, aunque la haga Ignacio.

### 11.5 Plan alternativo si falla el planificador remoto

1. Reintentar más tarde: según el profesor, el fallo suele ser temporal.
2. Probar el otro acceso: VS Code o editor.planning.domains. Si ambos se quedan cargando, el problema está en el servidor común.
3. Alternativas propuestas en clase: **Pyperplan** (`pip install pyperplan`) o **Unified Planning** en Colab.

Pyperplan no es ninguno de los dos planificadores de referencia, y con Unified Planning hay que comprobar qué motor se usa. Sirven para detectar errores, pero las métricas y la validación final (AV, IV) deben salir de `dual-bfws-ffparser` y `lama-first`. Si hay fallos, anotarlos en la sección 8.
