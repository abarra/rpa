; Instancia base del laboratorio
(define (problem inspeccion-deposito)
  (:domain inspeccion-industrial)
  (:objects
    inspector1 - robot
    camara1 - camara
    control - estacion
    base taller deposito - zona
    valvula - objetivo
    detalle panoramico - modo
    bat1 - bateria
    b0 b1 b2 - nivel
    buffer1 - almacen
  )
  (:init
    ; Posicion y equipo
    (en inspector1 base)
    (estacion-en control taller)
    (operativo inspector1)
    (operativo camara1)
    (operativo control)
    (a-bordo camara1 inspector1)
    (admite camara1 detalle)
    (patron-en taller)
    (almacen-de buffer1 inspector1)
    (vacio buffer1)

    ; Mapa, visibilidad y objetivo de inspeccion
    (tramo inspector1 base taller)
    (tramo inspector1 taller base)
    (tramo inspector1 taller deposito)
    (tramo inspector1 deposito taller)
    (visible base taller)
    (visible taller base)
    (visible taller deposito)
    (visible deposito taller)
    (visible base deposito)
    (visible-objetivo valvula deposito)
    (medible valvula)

    ; Estado de la bateria y transiciones de carga
    (bateria-instalada inspector1 bat1 b2 b1)
    (paso-carga b0 b1)
    (paso-carga b1 b2)
  )
  (:goal (and
    (lectura-enviada valvula)
    (foto-enviada valvula detalle)
  ))
)

