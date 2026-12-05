(define (domain Rover-battery-parte4)
(:requirements :typing :strips)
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
            ; Parte 4: nuevo predicado para saber si el waypoint donde esta el lander es adecuado
            (waypoint_available_for_lander ?w - waypoint ?l - lander)
            ; Parte 4: indica que dos rovers son distintos, para que tow_lander use dos rovers diferentes.
            (different ?r1 - rover ?r2 - rover)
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

(:action recharge
:parameters (?r - rover ?l - lander ?w - waypoint
              ?b - battery ?bmax ?bcur - blevel
) 
; Parte 4: Agregada precondicion de si el waypoint donde esta el lander es adecuado
:precondition (and (waypoint_available_for_lander ?w ?l) (at ?r ?w) (at_lander ?l ?w)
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


(:action communicate_soil_data
 :parameters (?r - rover ?l - lander ?p - waypoint ?x - waypoint ?y - waypoint)
 ; Parte 4: Agregada precondicion de si el waypoint donde esta el lander es adecuado
 :precondition (and (waypoint_available_for_lander ?y ?l)(at ?r ?x)(at_lander ?l ?y)(have_soil_analysis ?r ?p) 
                   (visible ?x ?y)(available ?r)(channel_free ?l)
            )
 :effect (and (not (available ?r))(not (channel_free ?l))(channel_free ?l)
		(communicated_soil_data ?p)(available ?r)
	)
)

(:action communicate_rock_data
 :parameters (?r - rover ?l - lander ?p - waypoint ?x - waypoint ?y - waypoint)
 ; Parte 4: Agregada precondicion de si el waypoint donde esta el lander es adecuado
 :precondition (and (waypoint_available_for_lander ?y ?l)(at ?r ?x)(at_lander ?l ?y)(have_rock_analysis ?r ?p)
                   (visible ?x ?y)(available ?r)(channel_free ?l)
            )
 :effect (and (not (available ?r))(not (channel_free ?l))(channel_free ?l)(communicated_rock_data ?p)(available ?r)
          )
)


; Parte 4: nueva accion para remolcar lander con los dos rovers
(:action tow_lander
    :parameters (?l - lander  ?from - waypoint ?to - waypoint ?r1 - rover ?r2 - rover
                     ?br1 - battery ?bmaxr1 ?bcurr1 ?bnextr1 - blevel
                     ?br2 - battery ?bmaxr2 ?bcurr2 ?bnextr2 - blevel)
    :precondition (and (different ?r1 ?r2)(at_lander ?l ?from)(can_traverse ?r1 ?from ?to)(can_traverse ?r2 ?from ?to)
                     (available ?r1)(available ?r2)(at ?r1 ?from)(at ?r2 ?from)(visible ?from ?to)(visible ?to ?from)
                     (battery_installed ?r1 ?br1 ?bmaxr1 ?bcurr1)(lower ?bnextr1 ?bcurr1)
                     (battery_installed ?r2 ?br2 ?bmaxr2 ?bcurr2)(lower ?bnextr2 ?bcurr2))
    :effect (and (not (at ?r1 ?from)) (at ?r1 ?to)
                     (not (at ?r2 ?from)) (at ?r2 ?to)
                     (not (at_lander ?l ?from)) (at_lander ?l ?to)
                     (not (battery_installed ?r1 ?br1 ?bmaxr1 ?bcurr1))
                     (battery_installed ?r1 ?br1 ?bmaxr1 ?bnextr1)
                     (not (battery_installed ?r2 ?br2 ?bmaxr2 ?bcurr2) )
                     (battery_installed ?r2 ?br2 ?bmaxr2 ?bnextr2)
    )
)


(:action communicate_image_data
 :parameters (?r - rover ?l - lander ?o - objective ?m - mode ?x - waypoint ?y - waypoint)
 ; Parte 4: Agregada precondicion de si el waypoint donde esta el lander es adecuado
 :precondition (and (waypoint_available_for_lander ?y ?l)(at ?r ?x)(at_lander ?l ?y)(have_image ?r ?o ?m)(visible ?x ?y)(available ?r)(channel_free ?l)
            )
 :effect (and (not (available ?r))(not (channel_free ?l))(channel_free ?l)(communicated_image_data ?o ?m)(available ?r)
          )
)

)
