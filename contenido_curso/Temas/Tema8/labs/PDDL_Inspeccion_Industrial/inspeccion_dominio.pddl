; Laboratorio PDDL - Robot de inspeccion industrial
(define (domain inspeccion-industrial)
  (:requirements :strips :typing)
  (:types
    equipo zona objetivo modo bateria nivel almacen - object
    robot camara estacion - equipo
  )
  (:predicates
    (operativo ?e - equipo)
    (en ?r - robot ?z - zona)
    (estacion-en ?s - estacion ?z - zona)
    (tramo ?r - robot ?desde ?hasta - zona)
    (visible ?desde ?hasta - zona)
    (visible-objetivo ?o - objetivo ?z - zona)
    (a-bordo ?c - camara ?r - robot)
    (admite ?c - camara ?m - modo)
    (patron-en ?z - zona)
    (calibrada ?c - camara)
    (almacen-de ?a - almacen ?r - robot)
    (vacio ?a - almacen)
    (lleno ?a - almacen)
    (medible ?o - objetivo)
    (lectura ?r - robot ?o - objetivo)
    (foto ?r - robot ?o - objetivo ?m - modo)
    (lectura-enviada ?o - objetivo)
    (foto-enviada ?o - objetivo ?m - modo)
    (bateria-instalada ?r - robot ?b - bateria ?max ?actual - nivel)
    (paso-carga ?siguiente ?actual - nivel)
  )

  (:action mover
    :parameters (?r - robot ?desde ?hasta - zona
                 ?b - bateria ?max ?actual ?siguiente - nivel)
    :precondition (and (operativo ?r) (en ?r ?desde)
                       (tramo ?r ?desde ?hasta) (visible ?desde ?hasta)
                       (bateria-instalada ?r ?b ?max ?actual)
                       (paso-carga ?siguiente ?actual))
    :effect (and (not (en ?r ?desde)) (en ?r ?hasta)
                 (not (bateria-instalada ?r ?b ?max ?actual))
                 (bateria-instalada ?r ?b ?max ?siguiente))
  )

  (:action recargar
    :parameters (?r - robot ?s - estacion ?z - zona
                 ?b - bateria ?max ?actual - nivel)
    :precondition (and (operativo ?r) (operativo ?s)
                       (en ?r ?z) (estacion-en ?s ?z)
                       (bateria-instalada ?r ?b ?max ?actual))
    :effect (and (not (bateria-instalada ?r ?b ?max ?actual))
                 (bateria-instalada ?r ?b ?max ?max))
  )

  (:action calibrar
    :parameters (?r - robot ?c - camara ?z - zona)
    :precondition (and (operativo ?r) (operativo ?c)
                       (a-bordo ?c ?r) (en ?r ?z) (patron-en ?z))
    :effect (calibrada ?c)
  )

  (:action fotografiar
    :parameters (?r - robot ?c - camara ?o - objetivo ?m - modo ?z - zona)
    :precondition (and (operativo ?r) (operativo ?c) (a-bordo ?c ?r)
                       (calibrada ?c) (admite ?c ?m)
                       (en ?r ?z) (visible-objetivo ?o ?z))
    :effect (and (foto ?r ?o ?m) (not (calibrada ?c)))
  )

  (:action medir
    :parameters (?r - robot ?a - almacen ?o - objetivo ?z - zona)
    :precondition (and (operativo ?r) (en ?r ?z)
                       (visible-objetivo ?o ?z) (medible ?o)
                       (almacen-de ?a ?r) (vacio ?a))
    :effect (and (not (vacio ?a)) (lleno ?a) (lectura ?r ?o))
  )

  (:action vaciar
    :parameters (?r - robot ?a - almacen)
    :precondition (and (almacen-de ?a ?r) (lleno ?a))
    :effect (and (not (lleno ?a)) (vacio ?a))
  )

  (:action enviar-lectura
    :parameters (?r - robot ?s - estacion ?o - objetivo ?z ?destino - zona)
    :precondition (and (operativo ?r) (operativo ?s)
                       (en ?r ?z) (estacion-en ?s ?destino)
                       (visible ?z ?destino) (lectura ?r ?o))
    :effect (lectura-enviada ?o)
  )

  (:action enviar-foto
    :parameters (?r - robot ?s - estacion ?o - objetivo ?m - modo
                 ?z ?destino - zona)
    :precondition (and (operativo ?r) (operativo ?s)
                       (en ?r ?z) (estacion-en ?s ?destino)
                       (visible ?z ?destino) (foto ?r ?o ?m))
    :effect (foto-enviada ?o ?m)
  )
)

