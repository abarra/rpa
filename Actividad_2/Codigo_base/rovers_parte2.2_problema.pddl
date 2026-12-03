(define (problem roverprob25262) (:domain Rover-battery)
(:objects
	general - Lander
	colour high_res low_res - Mode
	rover0 rover1 - Rover
	rover0store - Store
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
	(at rover0 waypoint1)
	(available rover0)
	(store_of rover0store rover0)
	(empty rover0store)

	; Parte 2.2: rover1 empieza en waypoint1 y esta disponible
	(at rover1 waypoint1)
	(available rover1)

	(equipped_for_soil_analysis rover0)
	(equipped_for_rock_analysis rover0)
	(equipped_for_imaging rover0)

	; Parte 2.2: rover1 solo esta equipado para tomar imagenes (no analiza muestras)
	(equipped_for_imaging rover1)

	(can_traverse rover0 waypoint3 waypoint0)
	(can_traverse rover0 waypoint0 waypoint3)
	(can_traverse rover0 waypoint3 waypoint1)
	(can_traverse rover0 waypoint1 waypoint3)
	(can_traverse rover0 waypoint1 waypoint2)
	(can_traverse rover0 waypoint2 waypoint1)

	; Parte 2.2: rover1 puede desplazarse por las mismas conexiones que rover0
	(can_traverse rover1 waypoint3 waypoint0)
	(can_traverse rover1 waypoint0 waypoint3)
	(can_traverse rover1 waypoint3 waypoint1)
	(can_traverse rover1 waypoint1 waypoint3)
	(can_traverse rover1 waypoint1 waypoint2)
	(can_traverse rover1 waypoint2 waypoint1)

	(on_board camera0 rover0)
	(calibration_target camera0 objective1)
	(supports camera0 colour)
	(supports camera0 high_res)

	; Parte 2.2: camara propia de rover1, calibrada con objective1 y con soporte para los tres modos
	(on_board camera1 rover1)
	(calibration_target camera1 objective1)
	(supports camera1 colour)
	(supports camera1 high_res)
	(supports camera1 low_res)

	; Bateria cargada en rover 0
	(battery_installed rover0 bat0 b4 b2)

	; Parte 2.2: bateria propia de rover1 (bat1), con nivel inicial b2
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
	(communicated_soil_data waypoint2)
	(communicated_rock_data waypoint3)
	(communicated_image_data objective1 high_res)

	; Parte 2.2: imagenes de ambos objetivos en los tres modos
	(communicated_image_data objective1 low_res)
	(communicated_image_data objective1 colour)
	(communicated_image_data objective0 high_res)
	(communicated_image_data objective0 colour)
	(communicated_image_data objective0 low_res)

	; Parte 2.2: datos de todas las muestras de suelo y roca del problema
	(communicated_soil_data waypoint0)
	(communicated_rock_data waypoint1)
	(communicated_rock_data waypoint2)
	(communicated_soil_data waypoint3)
	)
)
)
