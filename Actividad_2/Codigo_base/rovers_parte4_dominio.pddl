; =====================================================================
; Actividad 2 - Parte 4: dominio Rover-battery ampliado
; Base: rovers_dominio.pddl (IPC 2006, version con bateria).
; Cambios marcados con "PARTE 4". Resumen:
;  (1) Predicado nuevo (suitable_for_lander ?w): waypoints donde un
;      lander puede usarse (radiacion solar y enlace con la Tierra).
;  (2) recharge y las tres acciones communicate_* exigen que el lander
;      este en un waypoint adecuado.
;  (3) Accion nueva tow_lander: dos rovers distintos remolcan un lander
;      de un waypoint a otro. Los tres empiezan y terminan juntos y se
;      gasta un nivel de bateria de cada rover.
; Todo es generico: no depende del numero ni del nombre de rovers,
; landers o waypoints. Solo PDDL 1.2, sin fluents numericos.
; =====================================================================
(define (domain Rover-battery-tow)
; PARTE 4: se anade :equality para exigir que los dos rovers del
; remolque sean distintos, (not (= ?r1 ?r2)).
(:requirements :typing :strips :equality)
(:types rover waypoint store camera mode lander objective
       blevel battery
)

(:predicates (at ?x - rover ?y - waypoint)
             (at_lander ?x - lander ?y - waypoint)
             (can_traverse ?r - rover ?x - waypoint ?y - waypoint)
	     (equipped_for_soil_analysis ?r - rover)
             (equipped_for_rock_analysis ?r - rover)
             (equipped_for_imaging ?r - rover)
             (empty ?s - store)
             (have_rock_analysis ?r - rover ?w - waypoint)
             (have_soil_analysis ?r - rover ?w - waypoint)
             (full ?s - store)
	     (calibrated ?c - camera ?r - rover)
	     (supports ?c - camera ?m - mode)
             (available ?r - rover)
             (visible ?w - waypoint ?p - waypoint)
             (have_image ?r - rover ?o - objective ?m - mode)
             (communicated_soil_data ?w - waypoint)
             (communicated_rock_data ?w - waypoint)
             (communicated_image_data ?o - objective ?m - mode)
	     (at_soil_sample ?w - waypoint)
	     (at_rock_sample ?w - waypoint)
             (visible_from ?o - objective ?w - waypoint)
	     (store_of ?s - store ?r - rover)
	     (calibration_target ?i - camera ?o - objective)
	     (on_board ?i - camera ?r - rover)
	     (channel_free ?l - lander)
            (battery_installed ?r - rover ?b - battery ?bmax ?bcur - blevel)
	     (lower ?l1 ?l2 - blevel)
             ; PARTE 4: el waypoint es fisicamente adecuado para usar un
             ; lander (hecho estatico, se declara en el problema)
             (suitable_for_lander ?w - waypoint)
)


(:action navigate-bat
:parameters (?r - rover ?y - waypoint ?z - waypoint
              ?b - battery ?bmax ?bcur ?bnext - blevel
)
:precondition (and (can_traverse ?r ?y ?z) (available ?r) (at ?r ?y)
                (visible ?y ?z)
                (battery_installed ?r ?b ?bmax ?bcur)
                (lower ?bnext ?bcur)
	    )
:effect (and (not (at ?r ?y)) (at ?r ?z)
             (not (battery_installed ?r ?b ?bmax ?bcur) )
             (battery_installed ?r ?b ?bmax ?bnext)
		)
)

; PARTE 4: accion nueva. Dos rovers distintos remolcan el lander ?l
; de ?y a ?z. Mismas restricciones que navigate-bat, aplicadas a los
; dos rovers: ambos pueden recorrer el tramo, estan disponibles y bajan
; un nivel de bateria cada uno. Los tres vehiculos salen de ?y y
; llegan juntos a ?z. El destino no tiene por que ser adecuado: el
; lander se puede llevar a cualquier sitio, pero solo se usa en uno
; adecuado.
(:action tow_lander
:parameters (?r1 - rover ?r2 - rover ?l - lander
              ?y - waypoint ?z - waypoint
              ?b1 - battery ?bmax1 ?bcur1 ?bnext1 - blevel
              ?b2 - battery ?bmax2 ?bcur2 ?bnext2 - blevel
)
:precondition (and (not (= ?r1 ?r2))
                (at ?r1 ?y) (at ?r2 ?y) (at_lander ?l ?y)
                (can_traverse ?r1 ?y ?z) (can_traverse ?r2 ?y ?z)
                (visible ?y ?z)
                (available ?r1) (available ?r2)
                (battery_installed ?r1 ?b1 ?bmax1 ?bcur1)
                (lower ?bnext1 ?bcur1)
                (battery_installed ?r2 ?b2 ?bmax2 ?bcur2)
                (lower ?bnext2 ?bcur2)
	    )
:effect (and (not (at ?r1 ?y)) (at ?r1 ?z)
             (not (at ?r2 ?y)) (at ?r2 ?z)
             (not (at_lander ?l ?y)) (at_lander ?l ?z)
             (not (battery_installed ?r1 ?b1 ?bmax1 ?bcur1))
             (battery_installed ?r1 ?b1 ?bmax1 ?bnext1)
             (not (battery_installed ?r2 ?b2 ?bmax2 ?bcur2))
             (battery_installed ?r2 ?b2 ?bmax2 ?bnext2)
		)
)

; PARTE 4: solo se recarga si el lander esta en un waypoint adecuado
(:action recharge
:parameters (?r - rover ?l - lander ?w - waypoint
              ?b - battery ?bmax ?bcur - blevel
)
:precondition (and (at ?r ?w) (at_lander ?l ?w)
                (suitable_for_lander ?w)
                (battery_installed ?r ?b ?bmax ?bcur)
	    )
:effect (and
             (not (battery_installed ?r ?b ?bmax ?bcur) )
             (battery_installed ?r ?b ?bmax ?bmax)
		)
)

(:action sample_soil
:parameters (?r - rover ?s - store ?p - waypoint)
:precondition (and (at ?r ?p) (at_soil_sample ?p) (equipped_for_soil_analysis ?r) (store_of ?s ?r) (empty ?s)
		)
:effect (and (not (empty ?s)) (full ?s) (have_soil_analysis ?r ?p) (not (at_soil_sample ?p))
		)
)

(:action sample_rock
:parameters (?r - rover ?s - store ?p - waypoint)
:precondition (and (at ?r ?p) (at_rock_sample ?p) (equipped_for_rock_analysis ?r) (store_of ?s ?r)(empty ?s)
		)
:effect (and (not (empty ?s)) (full ?s) (have_rock_analysis ?r ?p) (not (at_rock_sample ?p))
		)
)

(:action drop
:parameters (?r - rover ?s - store)
:precondition (and (store_of ?s ?r) (full ?s)
		)
:effect (and (not (full ?s)) (empty ?s)
	)
)

(:action calibrate
 :parameters (?r - rover ?i - camera ?t - objective ?w - waypoint)
 :precondition (and (equipped_for_imaging ?r) (calibration_target ?i ?t) (at ?r ?w) (visible_from ?t ?w)(on_board ?i ?r)
		)
 :effect (calibrated ?i ?r)
)




(:action take_image
 :parameters (?r - rover ?p - waypoint ?o - objective ?i - camera ?m - mode)
 :precondition (and (calibrated ?i ?r)
			 (on_board ?i ?r)
                      (equipped_for_imaging ?r)
                      (supports ?i ?m)
			  (visible_from ?o ?p)
                     (at ?r ?p)
               )
 :effect (and (have_image ?r ?o ?m)(not (calibrated ?i ?r))
		)
)


; PARTE 4: en las tres acciones de comunicacion el lander debe estar
; en un waypoint adecuado (?y)
(:action communicate_soil_data
 :parameters (?r - rover ?l - lander ?p - waypoint ?x - waypoint ?y - waypoint)
 :precondition (and (at ?r ?x)(at_lander ?l ?y)(have_soil_analysis ?r ?p)
                   (visible ?x ?y)(available ?r)(channel_free ?l)
                   (suitable_for_lander ?y)
            )
 :effect (and (not (available ?r))(not (channel_free ?l))(channel_free ?l)
		(communicated_soil_data ?p)(available ?r)
	)
)

(:action communicate_rock_data
 :parameters (?r - rover ?l - lander ?p - waypoint ?x - waypoint ?y - waypoint)
 :precondition (and (at ?r ?x)(at_lander ?l ?y)(have_rock_analysis ?r ?p)
                   (visible ?x ?y)(available ?r)(channel_free ?l)
                   (suitable_for_lander ?y)
            )
 :effect (and (not (available ?r))(not (channel_free ?l))(channel_free ?l)(communicated_rock_data ?p)(available ?r)
          )
)


(:action communicate_image_data
 :parameters (?r - rover ?l - lander ?o - objective ?m - mode ?x - waypoint ?y - waypoint)
 :precondition (and (at ?r ?x)(at_lander ?l ?y)(have_image ?r ?o ?m)(visible ?x ?y)(available ?r)(channel_free ?l)
                   (suitable_for_lander ?y)
            )
 :effect (and (not (available ?r))(not (channel_free ?l))(channel_free ?l)(communicated_image_data ?o ?m)(available ?r)
          )
)

)
