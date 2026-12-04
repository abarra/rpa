# Seguimiento — Actividad 2 (Grupal): Planificación para un *rover* marciano

| | |
|---|---|
| **Asignatura** | Razonamiento y Planificación Automática (UNIR) |
| **Integrantes** | Alexis Barra · Ignacio _(apellido por confirmar)_ |
| **Fecha de entrega** | **2026-12-07** (lunes), según el profesor en clase; hora por confirmar en la plataforma |
| **Fuentes** | `muinar04_act2.docx` · `Rúbrica_MIA_RYPA_act2.xlsx` · `Actividad2_Grupal_Código_para_estudiantes/` · grabaciones de clase (sección 11) |
| **Última actualización** | 2026-12-04 |

**Estados:** ⬜ pendiente · 🟡 en curso · 🔵 en revisión · ✅ terminado · ⛔ bloqueado

---

## 1. Resumen de estado

### Alexis (5,0 pts)

| ID | Tarea | Pts | Depende de (solo tareas propias) | Estado |
|---|---|---:|---|---|
| A0 | Entorno propio y ejecución propia del caso base | – | – | ✅ |
| 1.1 | Evidencia de instalación | 1,0 | A0 | ✅ |
| 2.1 | Problema 2.1: código y comentarios | 1,0 | – | ✅ |
| 2.2 | Problema 2.2: código y comentarios | 1,0 | – | ✅ |
| 3.1 | Análisis 2.1 frente al caso base | 1,0 | A0, 2.1 | ✅ |
| 3.2 | Análisis 2.2 frente al caso base | 0,5 | A0, 2.2 | ✅ |
| 3.3 | Conclusiones con fundamentación teórica (solo rúbrica) | 0,5 | 3.1, 3.2 | ✅ |
| AV | Validar sus PDDL con los 2 planificadores | (−2) | 2.1, 2.2 | 🟡 |

### Ignacio (5,0 pts)

| ID | Tarea | Pts | Depende de (solo tareas propias) | Estado |
|---|---|---:|---|---|
| I0 | Entorno propio y ejecución propia del caso base | – | – | ⬜ |
| 1.2 | Encadenamiento hacia delante | 1,0 | – | ✅ |
| 1.3 | Encadenamiento hacia atrás | 1,0 | – | ✅ |
| 1.4 | Ejecución y análisis del caso base | 1,0 | I0 | ✅ |
| 4.2 | Nuevo dominio comentado (C4.1) | 0,5 | – | ✅ |
| 4.1 | Descripción en la memoria (C4.3) | 0,5 | 4.2 | ✅ |
| 4.3 | Caso de prueba (C4.2) | 0,5 | 4.2 | 🟡 |
| 4.4 | Ejecución y análisis del nuevo dominio (C4.4) | 0,5 | I0, 4.2, 4.3 | ✅ |
| IV | Validar sus PDDL con los 2 planificadores | (−4) | 4.2, 4.3 | ✅ |

### Cierre conjunto (cuando ambos terminan)

| ID | Tarea | Responsable | Estado |
|---|---|---|---|
| C1 | Unir las secciones, portada y control de páginas (−3) | Alexis | 🟡 |
| C2 | Unir referencias APA y dificultades; declaración de IA (−10) | Ignacio | 🟡 |
| C3 | Revisión cruzada de memoria y PDDL | Alexis e Ignacio | ⬜ |
| C4 | Entrega (cada uno sube el mismo trabajo) | Alexis e Ignacio | ⬜ |

Los números entre paréntesis son la penalización máxima, no puntos que se ganan.

### Pendiente al 2026-12-04 (para continuar en otra máquina; ejecutar `git pull` en `main`)

Toda la memoria está en `Development/Memoria_Actividad2/Memoria_Actividad2.tex` (XeLaTeX con `latexmk -xelatex`).

- [x] **4.2 en la memoria:** apartado «Nuevo fichero de dominio» redactado. El código del dominio está terminado y validado.
- [ ] **4.3, `camera1`:** en `rovers_parte4_problema.pddl` solo tiene `on_board`. Completarla (`calibration_target` y `supports`, como en 2.2) o quitarla junto con `equipped_for_imaging rover1` y su mención en la 4.3. Cualquiera de las dos cambia el problema: volver a ejecutarlo con BFWS y LAMA y actualizar la tabla de la 4.4 y la sección 5.2.
- [x] **4.3, comentario:** corregido el comentario del tramo wp2–wp3 (ahora dice que es necesario para remolcar).
- [x] **4.4, frase sin `different`:** reformulada como «se comprobó aparte» (la comprobación la hizo la IA con un BFS propio). Opcional: ejecutarla con BFWS o LAMA.
- [ ] **Ficheros de ejecución de la Parte 4:** `Codigo_base/p4_resuelt0_llama.txt` (cero en lugar de «o», «llama») y `p4_resuelto_bfws.txt`; valorar renombrarlos como `rovers_parte4_ejecucion_*.txt`.
- [x] **Dificultades encontradas** redactadas en la memoria como borrador; Alexis las reescribirá con sus palabras.
- [ ] **Reescribir con palabras propias** las secciones redactadas por la IA: 1.2–1.4, 2.1, 2.2, 3.1–3.3, 4.1–4.4 y dificultades encontradas. Después, ajustar la declaración de IA para que siga describiendo lo que hizo la IA y lo que reescribió el grupo.
- [ ] **Longitud:** el cuerpo ocupa unas 10 páginas (de la 2 a la 11; declaración de IA en la 12 y referencias en la 13); el máximo es 8 sin portada ni apéndices (−0,5 hasta 12 páginas). Recortar al final, después de reescribir.
- [ ] **AV:** 2.1 y 2.2 solo constan ejecutados con BFWS; falta `lama-first`.
- [ ] Apellido de Ignacio en la portada (`\integrantes` en el preámbulo del `.tex`).
- [ ] **C3:** revisión cruzada con Ignacio de la memoria y de los PDDL.
- [ ] **Antes de entregar:** comprobar ASCII en los `.pddl` (`LC_ALL=C grep -nP '[^\x00-\x7F]' Codigo_base/*.pddl`), recompilar el PDF y marcar las casillas de la sección 4.3 de este documento.
- [ ] **C4:** entrega el **2026-12-07**; los dos suben los mismos 4 ficheros PDDL y el mismo PDF, y la hoja de control.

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
| Elegir un planificador común | Ambos ejecutan todo con los **dos** de referencia |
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

El 2026-11-29 el servicio `https://solver.planning.domains:5001/package` respondió y listaba `dual-bfws-ffparser` y `lama-first`. El 2026-11-30 se obtuvo un plan de 4 acciones para el mundo de bloques (`PDDL/Mundo_de_bloques_PDDL/problem.plan`, que no indica el planificador usado). El caso base del *rover* sigue sin ejecutarse. Alternativa en línea: editor.planning.domains. El servicio falló durante el laboratorio de clase; ver el plan alternativo en 11.5.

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

**AV — Validación propia**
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

- [ ] **C1 (Alexis)** Secciones unidas y portada con los dos nombres completos
- [ ] **C1 (Alexis)** Calibri o similar, 12 pt, interlineado 1,5 y máximo 8 páginas
- [ ] **C1 (Alexis)** Apéndice con al menos una captura de la salida del planificador
- [ ] **C2 (Ignacio)** Dificultades encontradas
- [ ] **C2 (Ignacio)** Referencias APA: planificadores, dominio IPC 2006, PDDL 1.2 y herramientas
- [ ] **C2 (Ignacio)** Declaración de uso de IA acordada entre ambos
- [ ] **C3** Alexis revisa 1.2, 1.3, 1.4 y la Parte 4, y ejecuta sus PDDL
- [ ] **C3** Ignacio revisa 1.1, las Partes 2 y 3, y ejecuta sus PDDL
- [ ] **C3** Las métricas del caso base de 1.4 y de la Parte 3 coinciden
- [ ] **C4** Hoja de control enviada
- [ ] **C4** Alexis entrega los 4 ficheros y el PDF
- [ ] **C4** Ignacio entrega **los mismos** 4 ficheros y el mismo PDF

---

## 5. Tablas de métricas

Rellenar solo con datos de ejecuciones reales y guardar la traza de cada una.

### 5.1 Alexis

| Caso | Planificador | Búsqueda(s) | Coste del plan | Generados | Expandidos | Tiempo | Traza |
|---|---|---|---:|---:|---:|---:|---|
| Base | dual-bfws-ffparser | 1-BFWS | 12 | 166 | 113 | 0,00046 s | apéndice B de la memoria |
| Base | lama-first | | | | | | |
| 2.1 | dual-bfws-ffparser | 1-BFWS | 22 (mín. 19) | 428 | 248 | 0,00153 s | `rovers_parte2.1_ejecucion.txt` |
| 2.1 | lama-first | | | | | | |
| 2.2 | dual-bfws-ffparser | 1-BFWS | 45 (mín. 40) | 772 | 399 | 0,00335 s | `rovers_part2.2_ejecucion.txt` |
| 2.2 | lama-first | | | | | | |

### 5.2 Ignacio

| Caso | Planificador | Búsqueda(s) | Coste del plan | Generados | Expandidos | Tiempo | Traza |
|---|---|---|---:|---:|---:|---:|---|
| Base | dual-bfws-ffparser | | | | | | |
| Base | lama-first | | | | | | |
| 4 | dual-bfws-ffparser | 1-BFWS | 14 (mín. 13) | 328 | 232 | 0,000995 s | `p4_resuelto_bfws.txt` |
| 4 | lama-first | lazy greedy (FF + *landmarks*) | 14 (mín. 13) | 149 | 18 | 0,001017 s | `p4_resuelt0_llama.txt` |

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

## 7. Dudas para el profesor

- [ ] ¿C3.2 vale 0,5 o 1 punto?
- [ ] ¿Las referencias cuentan dentro de las 8 páginas?
- [x] ¿Entrega una sola persona o las dos? Las dos, el mismo trabajo y con todos los nombres en la portada (semana 9, min 35–36)
- [ ] ¿Se entrega en un ZIP o en ficheros sueltos?
- [ ] ¿Dónde está la hoja de control?

### Pendiente de confirmar en el grupo

- [ ] Apellido de Ignacio (portada)
- [x] Fecha de entrega: 2026-12-07
- [ ] Hora límite y zona horaria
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
