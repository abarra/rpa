# Seguimiento — Actividad 2 (Grupal): Planificación para un *rover* marciano

| | |
|---|---|
| **Asignatura** | Razonamiento y Planificación Automática (UNIR) |
| **Integrantes** | Alexis Barra · Ignacio _(apellido por confirmar)_ |
| **Fecha de entrega** | _por completar (no figura en el enunciado)_ |
| **Fuentes** | `muinar04_act2.docx` · `Rúbrica_MIA_RYPA_act2.xlsx` · `Actividad2_Grupal_Código_para_estudiantes/` |
| **Última actualización** | 2026-11-29 |

**Estados:** ⬜ pendiente · 🟡 en curso · 🔵 en revisión · ✅ terminado · ⛔ bloqueado

---

## 1. Resumen de estado

### Alexis (5,0 pts)

| ID | Tarea | Pts | Depende de (solo tareas propias) | Estado |
|---|---|---:|---|---|
| A0 | Entorno propio y ejecución propia del caso base | – | – | ⬜ |
| 1.1 | Evidencia de instalación | 1,0 | A0 | ⬜ |
| 2.1 | Problema 2.1: código y comentarios | 1,0 | – | ⬜ |
| 2.2 | Problema 2.2: código y comentarios | 1,0 | – | ⬜ |
| 3.1 | Análisis 2.1 frente al caso base | 1,0 | A0, 2.1 | ⬜ |
| 3.2 | Análisis 2.2 frente al caso base | 0,5 | A0, 2.2 | ⬜ |
| 3.3 | Conclusiones con fundamentación teórica (solo rúbrica) | 0,5 | 3.1, 3.2 | ⬜ |
| AV | Validar sus PDDL con los 2 planificadores | (−2) | 2.1, 2.2 | ⬜ |

### Ignacio (5,0 pts)

| ID | Tarea | Pts | Depende de (solo tareas propias) | Estado |
|---|---|---:|---|---|
| I0 | Entorno propio y ejecución propia del caso base | – | – | ⬜ |
| 1.2 | Encadenamiento hacia delante | 1,0 | – | ⬜ |
| 1.3 | Encadenamiento hacia atrás | 1,0 | – | ⬜ |
| 1.4 | Ejecución y análisis del caso base | 1,0 | I0 | ⬜ |
| 4.2 | Nuevo dominio comentado (C4.1) | 0,5 | – | ⬜ |
| 4.1 | Descripción en la memoria (C4.3) | 0,5 | 4.2 | ⬜ |
| 4.3 | Caso de prueba (C4.2) | 0,5 | 4.2 | ⬜ |
| 4.4 | Ejecución y análisis del nuevo dominio (C4.4) | 0,5 | I0, 4.2, 4.3 | ⬜ |
| IV | Validar sus PDDL con los 2 planificadores | (−4) | 4.2, 4.3 | ⬜ |

### Cierre conjunto (cuando ambos terminan)

| ID | Tarea | Responsable | Estado |
|---|---|---|---|
| C1 | Unir las secciones, portada y control de páginas (−3) | Alexis | ⬜ |
| C2 | Unir referencias APA y dificultades; declaración de IA (−10) | Ignacio | ⬜ |
| C3 | Revisión cruzada de memoria y PDDL | Alexis e Ignacio | ⬜ |
| C4 | Entrega | por acordar | ⬜ |

Los números entre paréntesis son la penalización máxima, no puntos que se ganan.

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

El 2026-11-29 el servicio `https://solver.planning.domains:5001/package` respondió y listaba `dual-bfws-ffparser` y `lama-first`. No se ha ejecutado ningún problema todavía. Alternativa en línea: editor.planning.domains.

### 4.1 Alexis

**A0 — Entorno**
- [x] VS Code instalado
- [ ] Extensión PDDL (`jan-dolejsi.pddl`)
- [ ] Planificador remoto configurado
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
- [ ] **4.2** Representar qué *waypoints* son adecuados para el *lander*
- [ ] **4.2** Impedir usar el *lander* fuera de un lugar adecuado
- [ ] **4.2** Operador de remolque con dos *rovers* diferentes y gasto de ambas baterías
- [ ] **4.2** Cambios genéricos y comentados
- [ ] **4.1** Descripción en la memoria de elementos y acciones nuevas
- [ ] **4.3** Estado inicial (con dos *rovers*) y objetivos donde se note la modificación
- [ ] **4.4** Ejecución, análisis (lista 2.3) y reflexión crítica sobre mejoras
- [ ] **4.4** Opcional: mismo caso con y sin el operador nuevo

**IV — Validación propia**
- [ ] Nombres exactos y sin caracteres no ASCII (ver 4.3)

| Ficheros | dual-bfws-ffparser | lama-first |
|---|:-:|:-:|
| `rovers_parte4_dominio.pddl` + `rovers_parte4_problema.pddl` | ⬜ | ⬜ |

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
- [ ] **C4** Entrega con los 4 ficheros y el PDF

---

## 5. Tablas de métricas

Rellenar solo con datos de ejecuciones reales y guardar la traza de cada una.

### 5.1 Alexis

| Caso | Planificador | Búsqueda(s) | Coste del plan | Generados | Expandidos | Tiempo | Traza |
|---|---|---|---:|---:|---:|---:|---|
| Base | dual-bfws-ffparser | | | | | | |
| Base | lama-first | | | | | | |
| 2.1 | dual-bfws-ffparser | | | | | | |
| 2.1 | lama-first | | | | | | |
| 2.2 | dual-bfws-ffparser | | | | | | |
| 2.2 | lama-first | | | | | | |

### 5.2 Ignacio

| Caso | Planificador | Búsqueda(s) | Coste del plan | Generados | Expandidos | Tiempo | Traza |
|---|---|---|---:|---:|---:|---:|---|
| Base | dual-bfws-ffparser | | | | | | |
| Base | lama-first | | | | | | |
| 4 | dual-bfws-ffparser | | | | | | |
| 4 | lama-first | | | | | | |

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
| | Cómo representar los *waypoints* adecuados (4) | |
| | Cómo garantizar que los *rovers* son diferentes (4) | |
| | Segundo *rover* del caso de prueba (4.3) | |

### 6.3 Comunes

| Fecha | Decisión | Acordada por |
|---|---|---|
| 2026-11-29 | Reparto por bloques sin dependencias entre personas | propuesto; falta confirmación de Ignacio |
| 2026-11-29 | Ejecutar todo con los dos planificadores de referencia | propuesto; falta confirmación de Ignacio |

## 7. Dudas para el profesor

- [ ] ¿C3.2 vale 0,5 o 1 punto?
- [ ] ¿Las referencias cuentan dentro de las 8 páginas?
- [ ] ¿Entrega una sola persona o las dos? ¿En un ZIP o en ficheros sueltos?

### Pendiente de confirmar en el grupo

- [ ] Apellido de Ignacio (portada)
- [ ] Fecha de entrega
- [ ] Acceso de Ignacio al repositorio

## 8. Dificultades encontradas

Anotarlas sobre la marcha: el enunciado exige este apartado en la memoria.

| Fecha | Quién | Problema | Solución |
|---|---|---|---|
| | | | |

## 9. Registro de uso de IA

Base para la declaración de la memoria.

| Fecha | Quién | Herramienta | Uso |
|---|---|---|---|
| 2026-11-29 | Alexis | Claude Code | Análisis del enunciado y la rúbrica, reparto de tareas y creación de este documento |

## 10. Bitácora

| Fecha | Quién | Avance |
|---|---|---|
| 2026-11-29 | Alexis | Documento de seguimiento creado |
| 2026-11-29 | Alexis | Reparto rehecho en dos bloques paralelos sin bloqueos |
| 2026-11-29 | Alexis | Creado `PASOS.txt` con los pasos de cada integrante |
