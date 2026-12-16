# Tips para el examen: Razonamiento y Planificación Automática (RPA)

Profesor: **Efrén Juárez Castillo** (da la clase y **corrige él mismo** actividades y examen)

Fuentes:
- Transcripciones de las clases en vivo (`Temas/*/clase_en_vivo/*.vtt`), con tema, archivo y minuto.
- La sesión de repaso del examen (semana 10) está en **Tema 7, `679780.vtt`, de 00:23:59 a 01:24:56**.
- Los 6 exámenes reales de la generación anterior en `Material de preparación para Examen/Ejemplos de examen/` (modA–modF) y los vídeos `Caso1_Ejercicio_Grafo.mkv` y `Caso2_Ejercicio_PDDL.mkv`.

> 🚨 **Lo que más repite el profesor:** **más del 50 % saca menos de 5 en el examen y suspende la asignatura.** El examen **no es tipo test**: todo es escrito y razonado. Las actividades son "los puntos fáciles"; el examen es lo difícil. **Hay que practicar mucho, a mano y con el reloj.**

---

## 1. Formato del examen

| | |
|---|---|
| Duración | **90 minutos** (algún examen antiguo era de 120; este año son 90) (`624098.vtt` 00:12:42; `679780` 00:28:53) |
| Peso | **60 %** de la nota. **Mínimo 5** para aprobar: con un 4,8 o un 4,99 suspendes aunque tengas toda la evaluación continua (`613857.vtt` 00:48:08-00:54:22) |
| Convocatorias | Ordinaria en **febrero de 2027 (semana 16)**; extraordinaria hasta septiembre más o menos. Los puntos de las actividades se mantienen en la extraordinaria |
| Modalidades | **Online** (Smowl, varias cámaras) o **presencial en sede** (papel). A los que van a sede les suele ir **peor** (el mejor que ha visto en papel fue un 7; online, un 9,5) |

**Estructura (10 puntos), igual en los 6 modelos de ejemplo** (`679780` 00:29:54-00:37:12):

| Parte | Puntos | Qué cae (según modA–F) |
|---|---|---|
| **Pregunta corta 1** | 1 | **Lógica proposicional**: formalizar una deducción ("Si produzco hierro entonces o no produzco uranio o no produzco litio; por tanto no produzco uranio") y **dar un ejemplo de interpretación**, es decir, asignar valores a las proposiciones y calcular el valor de la fórmula. "Responde en 16 líneas". **Sale en los 6 modelos.** |
| **Pregunta corta 2** | 1 | Una de estas: **reparación reactiva** de un plan (A), **reparación reactiva multiagente** (B, F), **planificación de orden parcial (POP)** con arcos temporales y causales (C, D) o **HTN** (E) |
| **Caso 1** (grafo) | 3 | a) **Una sola iteración de A\* o de UCS** completando la siguiente fila de la tabla (2 pt). b) ¿Otro algoritmo (Escalada, GBFS, Amplitud) encontraría la misma solución? Justifícalo (0,5 pt). c) **Admisibilidad de la heurística**: ¿dejaría de ser admisible si cambiara h en un nodo? ¿Cómo afectaría a los algoritmos? (0,5 pt) |
| **Caso 2** (PDDL) | **5** | Te dan dominio + problema en PDDL. a) **¿Se puede ejecutar la acción X en el primer paso desde el estado inicial?** (1 pt). b) **¿Se puede producir el predicado Y con una única acción desde el estado inicial?** Si es así, di cuál y con qué parámetros (1 pt). c) **Modifica el dominio en PDDL 1.2 para añadir una funcionalidad** (3 pt) |

> **"La mitad de tu examen es PDDL"** (`613857.vtt` 01:57:11; `665545.vtt` 00:07:32, 00:24:32). El laboratorio de PDDL se explica **una sola vez**: "Aprended PDDL, por favor". Si la Actividad 2 (PDDL) la hace ChatGPT y no la entiendes, "vas a tronar en el examen" (`624098.vtt` 00:15:36; `662826.vtt` 00:41:00-00:41:30). **La parte 4 de la Actividad 2 (modificar el dominio) es la pregunta de 3 puntos del examen**, con otro problema y otro código.

## 2. Material permitido y normas (`679780` 00:38:38-00:43:49)

- **Online:** PDFs guardados en local. Usa un **lector de PDF que no se conecte a internet** (si lo abres en el navegador puede detectarse conexión y anularse el examen). Se permite calculadora sencilla o científica no programable, tableta digitalizadora (no una tablet) y hojas de borrador, pero **el papel no se fotografía ni se adjunta**: nadie lo revisa.
- **Prohibido** (cancelación automática): ChatGPT, Claude, Gemini, foros, WhatsApp, **VS Code, Python, Excel**. Si tienes código útil, **guárdalo como PDF**. No se sabe si se permiten las "notas rápidas" (pregúntalo).
- La **cámara lateral en mala posición** anula el examen. El profesor ya lo recibe cancelado y no puede hacer nada (`624098.vtt` 00:13:03-00:14:44).
- **Presencial:** todo lo impreso; sin ordenador ni móvil. **Escribe con buena letra.**
- **Consejo: hazte un "acordeón" (chuleta) de 1 página** en PDF o impreso. No tiene sentido llevar PDFs de 50 o 500 páginas: "en 90 min no te da tiempo a buscar".

## 3. Estrategia para el examen

1. **Lee el examen completo y empieza por lo más fácil para ti.** Muchos empiezan por el caso PDDL, se les va el tiempo y no hacen ni lo difícil ni lo fácil. Si empiezas por PDDL, **límite de 20 minutos** (`679780` 00:37:27-00:46:41).
2. **Haz solo lo que se pide.** Si piden **una iteración o una fila** de la tabla, pon una sola fila (hay quien rellena 4 o la tabla entera y luego "no le dio tiempo"). Si piden **un ejemplo de interpretación**, no hagas la tabla de verdad completa: pierdes unos 15 minutos (`679780` 00:55:43-01:00:49).
3. **Fíjate en el algoritmo en negrita** (A\*, UCS, GBFS…) y no respondas lo que preguntaba otro modelo de examen (`679780` 00:44:02-00:44:49).
4. **Numera las respuestas** ("Respuesta a la pregunta 1", con una raya entre preguntas) y **sigue exactamente el orden y la forma** de lo que se pide (`613857.vtt` 00:19:51-00:21:10; `624098.vtt` 00:09:33).
5. **Justifica siempre**: no basta "sí" o "no"; di **sí/no y por qué** (`679780` 00:35:42). Unas 3 líneas bien fundamentadas son suficientes (00:47:47).
6. No quita puntos por escribir de más, pero pierdes tiempo.
7. Puedes reclamar la nota, pero **con evidencia frente a la rúbrica**, no solo "no estoy conforme" (`654753.vtt` 00:04:06).

## 4. Cómo preparar el examen

- **Resuelve los 6 exámenes de ejemplo** (modA–modF): "son los exámenes literales de la generación pasada". **Imprímelos, resuélvelos a lápiz y cronométrate** (`618935.vtt` 00:07:06-00:08:15; `646712.vtt` 00:12:29-00:16:07).
- **Foro "Ejercicios para practicar para el examen"**: "el foro más importante". Los ejercicios son "casi idénticos" a los del examen (`613857.vtt` 00:29:37-00:31:17). Los foros "dinamizadores" de cada clase son de contenido, no de examen.
- En clase mostró **exámenes corregidos** (online con 9,5 y presencial con 7) con el desglose de la nota (`624098.vtt` 00:02:13-00:09:47; `679780` 00:53:47-00:57:55).
- "El examen no se aprueba estudiando el manual, sino **con los contenidos de la clase**", donde se hace todo práctico (`618935.vtt` 00:05:15-00:05:28).
- Las dudas del examen se preguntan en el **foro de dudas del examen**, no en el general.

## 5. Tema por tema: qué dijo que cae y cómo

### Lógica proposicional (Temas 2-3): pregunta corta 1, segura
- Formalizar la frase: identifica las proposiciones simples (p. ej. H = produzco hierro), los conectivos y el "por tanto", que es el condicional principal (`679780` 00:54:00-00:56:52).
- Construir la **tabla de verdad a mano** (sin Excel en el examen online). Truco: con n variables hay 2ⁿ filas; en la primera variable, la mitad V y la mitad F, y así sucesivamente (`624098.vtt` 00:38:27-00:42:01).
- **Tautología / contingencia / contradicción.** Para demostrar que un razonamiento **no es válido basta una fila con F**: no hace falta la tabla entera (`624098.vtt` 00:58:22-00:58:45).
- Simplifica: si sabes cuándo da F un condicional, el resto es V sin pensar (`624098.vtt` 00:48:14).
- Pasar de un texto de requisitos a un problema estructurado: lo mencionó, pero "no creo que venga" (`613857.vtt` 01:51:15-01:51:31).

### Búsqueda (Temas 4-5): Caso 1, "viene sí o sí"
- "En el examen viene el problema de búsqueda **sí o sí**, te lo aseguro" (`631468.vtt` 00:08:38).
- Te dan un **grafo y una tabla hasta la iteración N, y piden la N+1**, o dibujar el árbol de expansión (`631468.vtt` 00:46:02-00:46:23).
- **Escribe siempre el nodo con su camino** (p. ej. `B (I, A)`) y en A\* el **nodo, la ruta, g, h y f**. "Ahí es donde se equivocan siempre en el examen" (`631468.vtt` 00:40:07, 00:53:38; `638946.vtt` 01:01:44-01:03:57).
- **Empates**: el enunciado dice el criterio (p. ej. orden alfabético) (`631468.vtt` 01:09:55).
- **Heurística admisible**: "un término que te van a preguntar en el examen". Pregunta de examen: "¿la heurística es admisible?". En el ejemplo de clase **no lo era** y la mitad respondió mal (`638946.vtt` 00:44:32-00:53:19). Una heurística es admisible si **nunca sobrestima** el coste real al objetivo, y A\* necesita una admisible para ser óptimo.
- Calcular la heurística en un laberinto (distancia con movimientos horizontales, verticales y diagonales) antes de ejecutar A\* (`679780` 01:08:58-01:12:00; `646712.vtt` 00:27:10).
- Árbol de A\* a medio ejecutar y "responde lo que se pregunta" (`646712.vtt` 00:31:04-00:33:03).
- **Escalada (hill climbing)**: "sí te lo podrían preguntar en el examen" (`646712.vtt` 00:47:47). En los modelos aparece como "¿encontraría la misma solución?".
- Compara con **Amplitud, GBFS y UCS**: ¿usa pesos? ¿Encuentra la misma solución? (`631468.vtt` 00:28:31).

### Búsqueda entre adversarios (Tema 6): Minimax y poda alfa-beta
- Ejercicio típico: te dan un árbol con flechas (arriba = Max, abajo = Min), **completas los valores, marcas la ruta y das la solución óptima** (`654753.vtt` 01:13:30-01:34:21; `662826.vtt` 00:13:59-00:29:41).
- "Te aseguro que te viene un problema de minimax… **pudiera no venirte**", porque hay exámenes distintos. Tarea: busca entre los exámenes de ejemplo el que tenga poda (`654753.vtt` 02:01:22-02:01:55). (En los modA–F disponibles **no aparece minimax**, pero entra en el temario.)

### Planificación (Temas 7-8): STRIPS, POP, HTN y PDDL
- **STRIPS**: "indica qué objetivos se cumplen en el estado 1 y en el 2" (mundo de bloques: `sobre`, `despejado`, `brazo libre`, variables X/Y). Cuidado: una vez que X toma un valor, lo mantiene (`679780` 01:01:46-01:07:33). La notación `¬f3` "sí se llegó a usar en el examen" (`671324.vtt` 00:53:15).
- **POP (planificación de orden parcial)**: dos tipos de enlaces, **temporales** (flecha punteada) y **causales**. "Muy importante, porque puede haber un ejercicio en el examen de este tipo". **Especifica el orden** de las acciones (`684048.vtt` 00:08:30-00:21:56).
- **HTN (redes de tareas jerárquicas)**: "normalmente viene un ejercicio de este tipo" (`613857.vtt` 01:07:51).
- **Reparación reactiva (simple y multiagente)**: dado un plan que falla, explica paso a paso cómo se repara a partir de las precondiciones (`679780` 01:08:11-01:08:45; modelos A, B, F).
- **PDDL (Caso 2, 5 puntos)**:
  - En el examen **no se ejecuta nada**: "razonas sobre el código" (`665545.vtt` 00:33:14-00:34:36). "No es necesario entender bien el dominio, basta comprender la sintaxis de PDDL" (enunciado de los modelos).
  - **¿Se puede ejecutar la acción en el primer paso?** 1) Busca la acción en el dominio. 2) Comprueba que los **objetos existen con el tipo correcto** en el problema. 3) Comprueba que **todas las precondiciones** están en `:init`. 4) Responde "sí/no, porque…" citando las precondiciones (`679780` 01:13:47-01:22:20, ejemplo `vender litio mercado0 m01`).
  - **¿Se puede producir el predicado con una acción?** Busca **qué acciones lo tienen como efecto** (positivo, no negado) y comprueba si alguna es ejecutable en el estado inicial **con esos parámetros**. Es algo más difícil (`679780` 01:22:26-01:24:49).
  - **Modificar el dominio (3 pt)**: añadir predicados y acciones con precondiciones y efectos. Ejemplo: "crear nuevas rutas entre dos puntos si hay hierro en el almacén y una ingeniera en la ubicación". Se aprende con la práctica de la Actividad 2 (parte 4) (`679780` 00:36:20-00:37:11).
  - Preguntas tipo "¿puede el robot tomar una foto panorámica después de…?": mira si existe una acción que cambie el estado necesario (`665545.vtt` 02:09:25).

## 6. Bloques del temario según el profesor (`613857.vtt` 01:06:48-01:08:05)

- Bloque 1 (Temas 1-3): **ejercicio de lógica**.
- Bloque 2 (Tema 4 y siguientes): **un problema de búsqueda** (no informada, informada, entre adversarios).
- Bloque 3 (Temas 7-8): planificación, STRIPS, **PDDL** y **HTN**.
- Bloque 4 (Temas 10-12): **planificación multiagente** y reparación.

"En el examen puede entrar todo el temario", pero los ejercicios con más probabilidad son los de los foros, los de la Actividad 2 y los de los exámenes compartidos. **El examen es práctico: no te van a preguntar "¿qué es un planificador?"** (`679780` 00:27:41-00:28:47).
