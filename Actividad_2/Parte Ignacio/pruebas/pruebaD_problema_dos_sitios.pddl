; =====================================================================
; Actividad 2 - Parte 4: caso de prueba del dominio Rover-battery-tow
; Parte del problema base (rovers_problema.pddl). Cambios marcados con
; "PARTE 4":
;  - El lander "general" sigue en waypoint2, pero waypoint2 ya NO es
;    adecuado: alli no se puede recargar ni comunicar.
;  - El unico waypoint adecuado es waypoint3, el punto central del mapa
;    (conectado con waypoint0, waypoint1 y waypoint2).
;  - Se anade rover1 (movimiento y camara propia) junto al lander, para
;    que haya dos rovers distintos que puedan remolcarlo.
;  - Se anade el tramo waypoint2 <-> waypoint3 para ambos rovers.
;  - Se anade un objetivo de imagen que solo puede hacer rover1.
; Para cumplir los objetivos hay que remolcar el lander a waypoint3.
; =====================================================================
; PRUEBA D: waypoint2 y waypoint3 adecuados; remolcar ya no es obligatorio
(define (problem roverprob_pruebaD) (:domain Rover-battery-tow)
(:objects
	general - Lander
	colour high_res low_res - Mode
	rover0 rover1 - Rover
	rover0store rover1store - Store
	waypoint0 waypoint1 waypoint2 waypoint3 - Waypoint
	camera0 camera1 - Camera
	objective0 objective1 - Objective
    b0 b1 b2 b3 b4 b5 - Blevel
    bat0 bat1 - Battery
	)
(:init
	(visible waypoint1 waypoint0)
	(visible waypoint0 waypoint1)
	(visible waypoint2 waypoint0)
	(visible waypoint0 waypoint2)
	(visible waypoint2 waypoint1)
	(visible waypoint1 waypoint2)
	(visible waypoint3 waypoint0)
	(visible waypoint0 waypoint3)
	(visible waypoint3 waypoint1)
	(visible waypoint1 waypoint3)
	(visible waypoint3 waypoint2)
	(visible waypoint2 waypoint3)
	(at_soil_sample waypoint0)
	(at_rock_sample waypoint1)
	(at_soil_sample waypoint2)
	(at_rock_sample waypoint2)
	(at_soil_sample waypoint3)
	(at_rock_sample waypoint3)
	(at_lander general waypoint2)
	(channel_free general)
	; PARTE 4: solo waypoint3 (central) es adecuado para el lander
	(suitable_for_lander waypoint2)
	(suitable_for_lander waypoint3)

	; rover0: igual que en el problema base
	(at rover0 waypoint1)
	(available rover0)
	(store_of rover0store rover0)
	(empty rover0store)
	(equipped_for_soil_analysis rover0)
	(equipped_for_rock_analysis rover0)
	(equipped_for_imaging rover0)
	(can_traverse rover0 waypoint3 waypoint0)
	(can_traverse rover0 waypoint0 waypoint3)
	(can_traverse rover0 waypoint3 waypoint1)
	(can_traverse rover0 waypoint1 waypoint3)
	(can_traverse rover0 waypoint1 waypoint2)
	(can_traverse rover0 waypoint2 waypoint1)
	; PARTE 4: tramo nuevo waypoint2 <-> waypoint3
	(can_traverse rover0 waypoint2 waypoint3)
	(can_traverse rover0 waypoint3 waypoint2)
	(on_board camera0 rover0)
	(calibration_target camera0 objective1)
	(supports camera0 colour)
	(supports camera0 high_res)
	(battery_installed rover0 bat0 b4 b2)

	; PARTE 4: rover1 empieza junto al lander, con movimiento y camara
	; propia (camera1, modo low_res); bateria propia con nivel b2
	(at rover1 waypoint2)
	(available rover1)
	(store_of rover1store rover1)
	(empty rover1store)
	(equipped_for_imaging rover1)
	(can_traverse rover1 waypoint3 waypoint0)
	(can_traverse rover1 waypoint0 waypoint3)
	(can_traverse rover1 waypoint3 waypoint1)
	(can_traverse rover1 waypoint1 waypoint3)
	(can_traverse rover1 waypoint1 waypoint2)
	(can_traverse rover1 waypoint2 waypoint1)
	(can_traverse rover1 waypoint2 waypoint3)
	(can_traverse rover1 waypoint3 waypoint2)
	(on_board camera1 rover1)
	(calibration_target camera1 objective0)
	(supports camera1 low_res)
	(battery_installed rover1 bat1 b4 b2)

	; Niveles de bateria
	(lower b0 b1) (lower b1 b2) (lower b2 b3) (lower b3 b4) (lower b4 b5)
	; Visibilidad de objetivos
	(visible_from objective0 waypoint0)
	(visible_from objective0 waypoint1)
	(visible_from objective0 waypoint2)
	(visible_from objective0 waypoint3)
	(visible_from objective1 waypoint0)
	(visible_from objective1 waypoint1)
	(visible_from objective1 waypoint2)
)

(:goal (and
   ; objetivos del problema base
   (communicated_soil_data waypoint2)
   (communicated_rock_data waypoint3)
   (communicated_image_data objective1 high_res)
   ; PARTE 4: imagen que solo puede tomar rover1
   (communicated_image_data objective0 low_res)
   )
)
)
