//Bow-specific intents.
/proc/bow_draw_sound(chargetime)
	switch(chargetime)
		if(0 to 10)
			return 'sound/combat/Ranged/bow-draw-01-8ds.ogg'
		if(10 to 14)
			return 'sound/combat/Ranged/bow-draw-01-12ds.ogg'
		if(14 to 19)
			return 'sound/combat/Ranged/bow-draw-01.ogg'
		else
			return 'sound/combat/Ranged/bow-draw-01-22ds.ogg'

/datum/intent/shoot/bow
	chargetime = 1 //used for edge cases only, the bow's get_draw_time() handles the actual number
	chargedrain = BOW_CHARGEDRAIN
	charging_slowdown = 3

/datum/intent/shoot/bow/can_charge(atom/clicked_object)
	if(mastermob?.get_num_arms(FALSE) < 2 || mastermob.get_inactive_held_item())
		to_chat(mastermob, span_warning("I need a free hand to draw [masteritem]!"))
		return FALSE
	if(istype(clicked_object, /obj/item/quiver) && istype(mastermob?.get_active_held_item(), /obj/item/gun/ballistic))
		return FALSE
	if(needs_loaded_launcher && !launcher_is_loaded())
		to_chat(mastermob, span_warning("I have nothing nocked!"))
		return FALSE

	return TRUE

/datum/intent/shoot/bow/prewarning()
	if(!mastermob || mastermob.next_move > world.time)
		return
	if(last_prewarning_sound > world.time)
		return
	last_prewarning_sound = world.time + clickcd
	mastermob.visible_message(span_warning("[mastermob] draws [masteritem]!"))
	playsound(mastermob, bow_draw_sound(get_chargetime()), 100, FALSE, channel = CHANNEL_WEAPON_DRAW)

/datum/intent/shoot/bow/get_chargetime() //draw speed lives on the bow itself so players and NPCs share one curve. damage is handled below in /obj/item/gun/ballistic/revolver/grenadelauncher/bow/process_fire
	if(mastermob && chargetime)
		var/obj/item/gun/ballistic/revolver/grenadelauncher/bow/bow = masteritem
		if(istype(bow))
			var/newtime = bow.get_draw_time(mastermob, FALSE)
			if(newtime)
				return newtime
	return chargetime //if a bow somehow gets drawn by something that doesn't fulfill the above we can use the intent value

/datum/intent/arc/bow
	chargetime = 1
	chargedrain = BOW_CHARGEDRAIN
	charging_slowdown = 3

/datum/intent/arc/bow/can_charge(atom/clicked_object)
	if(mastermob?.get_num_arms(FALSE) < 2 || mastermob.get_inactive_held_item())
		to_chat(mastermob, span_warning("I need a free hand to draw [masteritem]!"))
		return FALSE
	if(istype(clicked_object, /obj/item/quiver) && istype(mastermob?.get_active_held_item(), /obj/item/gun/ballistic))
		return FALSE
	if(needs_loaded_launcher && !launcher_is_loaded())
		to_chat(mastermob, span_warning("I have nothing nocked!"))
		return FALSE

	return TRUE

/datum/intent/arc/bow/prewarning()
	if(!mastermob || mastermob.next_move > world.time)
		return
	if(last_prewarning_sound > world.time)
		return
	last_prewarning_sound = world.time + clickcd
	mastermob.visible_message(span_warning("[mastermob] draws [masteritem] in an arc!"))
	playsound(mastermob, bow_draw_sound(get_chargetime()), 100, FALSE, channel = CHANNEL_WEAPON_DRAW)

/datum/intent/arc/bow/get_chargetime() //same curve as above, but slower and with a higher floor
	if(mastermob && chargetime)
		var/obj/item/gun/ballistic/revolver/grenadelauncher/bow/bow = masteritem
		if(istype(bow))
			var/newtime = bow.get_draw_time(mastermob, TRUE)
			if(newtime)
				return newtime
	return chargetime

/datum/intent/shoot/bow/short
	chargedrain = SHORTBOW_CHARGEDRAIN
	charging_slowdown = 2.5

/datum/intent/arc/bow/short
	chargedrain = SHORTBOW_CHARGEDRAIN
	charging_slowdown = 2.5

// Crossbow-specific intents.
/datum/intent/shoot/crossbow
	chargedrain = 0 //no drain to aim a crossbow
	hold_grace = 0
	hold_ramp = 0

/datum/intent/shoot/crossbow/slurbow
	chargedrain = 0 //no drain to aim a crossbow

/datum/intent/shoot/crossbow/can_charge(atom/clicked_object)
	if(mastermob && masteritem)
		var/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/c_bow = masteritem
		if(mastermob.get_num_arms(FALSE) < 2 && !c_bow.onehanded || mastermob.get_inactive_held_item() && !c_bow.onehanded)
			to_chat(mastermob, span_warning("I need a free hand to draw [masteritem]!"))
			return FALSE
	if(istype(clicked_object, /obj/item/quiver) && istype(mastermob?.get_active_held_item(), /obj/item/gun/ballistic))
		return FALSE

	return TRUE

/datum/intent/shoot/crossbow/get_chargetime()
	if(mastermob && chargetime)
		var/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/c_bow = masteritem
		if(istype(c_bow))
			var/newtime = c_bow.get_draw_time(mastermob, FALSE)
			if(newtime)
				return newtime
	return chargetime

/datum/intent/arc/crossbow
	chargetime = 1
	chargedrain = 0 //no drain to aim a crossbow
	hold_grace = 0
	hold_ramp = 0

/datum/intent/arc/crossbow/slurbow
	chargetime = 1
	chargedrain = 0

/datum/intent/arc/crossbow/can_charge(atom/clicked_object)
	if(mastermob && masteritem)
		var/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/c_bow = masteritem
		if(mastermob.get_num_arms(FALSE) < 2 && !c_bow.onehanded || mastermob.get_inactive_held_item() && !c_bow.onehanded)
			to_chat(mastermob, span_warning("I need a free hand to draw [masteritem]!"))
			return FALSE
	if(istype(clicked_object, /obj/item/quiver) && istype(mastermob?.get_active_held_item(), /obj/item/gun/ballistic))
		return FALSE

	return TRUE

/datum/intent/arc/crossbow/get_chargetime()
	if(mastermob && chargetime)
		var/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/c_bow = masteritem
		if(istype(c_bow))
			var/newtime = c_bow.get_draw_time(mastermob, TRUE)
			if(newtime)
				return newtime
	return chargetime

/datum/intent/buttstroke
	name = "buttstroke"
	blade_class = BCLASS_BLUNT
	attack_verb = list("strikes", "buttstrokes")
	hitsound = list('sound/combat/hits/blunt/woodblunt (1).ogg', 'sound/combat/hits/blunt/woodblunt (2).ogg')
	chargetime = 0
	penfactor = PEN_NONE
	damfactor = 1.1 //Translates into 11 DMG for a Slurbow, 16.5 DMG for a Crossbow, and 23 DMG for a Siegebow.
	swingdelay = 0
	icon_state = "instrike"
	item_d_type = "blunt"
	intent_intdamage_factor = BLUNT_DEFAULT_INT_DAMAGEFACTOR - 0.5 //Reduces integrity damage modifier to +10%.

/datum/intent/shoot/crossbow/heavy
	chargetime = 1
	chargedrain = 1 //Takes 50% longer to properly aim and fire. Imparts a stamina drain and audio cue, too.
	charging_slowdown = 2 //Slows down movement, on par with a dedicated longbow. You can probably guess why.

/datum/intent/arc/crossbow/heavy
	chargetime = 1.5
	chargedrain = 1 //Ditto.
	charging_slowdown = 2.5 //Little more than before, with the assumption that you're taking your time for a more precise shot.

/datum/intent/shoot/crossbow/heavy/prewarning()
	if(!mastermob || mastermob.next_move > world.time)
		return
	if(last_prewarning_sound > world.time)
		return
	last_prewarning_sound = world.time + clickcd
	mastermob.visible_message(span_warning("[mastermob] readies [masteritem]!"))
	playsound(mastermob, pick('sound/combat/Ranged/crossbow_medium_reload-02.ogg'), 100, FALSE)

/datum/intent/arc/crossbow/heavy/prewarning()
	if(!mastermob || mastermob.next_move > world.time)
		return
	if(last_prewarning_sound > world.time)
		return
	last_prewarning_sound = world.time + clickcd
	mastermob.visible_message(span_warning("[mastermob] readies [masteritem] for a precise shot!"))
	playsound(mastermob, pick('sound/combat/Ranged/crossbow_medium_reload-02.ogg'), 100, FALSE)

/datum/intent/buttstroke/heavy
	name = "heavy buttstroke"
	damfactor = 1.15
	swingdelay = 6
	icon_state = "instrike"
	item_d_type = "blunt"
	intent_intdamage_factor = BLUNT_DEFAULT_INT_DAMAGEFACTOR - 0.45 //Reduces integrity damage modifier to +15%.

// Sling-specific intents.
/proc/sling_draw_sound(chargetime)
	switch(chargetime)
		if(0 to 11)
			return 'sound/combat/Ranged/sling-draw-01.ogg'
		else
			return 'sound/combat/Ranged/sling-draw-01-14ds.ogg'

/datum/intent/swing/sling
	chargetime = 1 //used for edge cases only, the sling's get_draw_time() handles the actual number
	chargedrain = SLING_CHARGEDRAIN
	charging_slowdown = 3
	needs_loaded_launcher = TRUE

/datum/intent/swing/sling/can_charge(atom/clicked_object)
	if(istype(clicked_object, /obj/item/quiver) && istype(mastermob?.get_active_held_item(), /obj/item/gun/ballistic))
		return FALSE
	if(needs_loaded_launcher && !launcher_is_loaded())
		to_chat(mastermob, span_warning("I have nothing loaded!"))
		return FALSE

	return TRUE

/datum/intent/swing/sling/prewarning()
	if(!mastermob || mastermob.next_move > world.time)
		return
	if(last_prewarning_sound > world.time)
		return
	last_prewarning_sound = world.time + clickcd
	mastermob.visible_message(span_warning("[mastermob] swings [masteritem]!"))
	playsound(mastermob, sling_draw_sound(get_chargetime()), 100, FALSE, channel = CHANNEL_WEAPON_DRAW)

/datum/intent/swing/sling/get_chargetime() //swing length lives on the sling itself so players and NPCs share one curve. damage is in /obj/item/gun/ballistic/revolver/grenadelauncher/sling/process_fire
	if(mastermob && chargetime)
		var/obj/item/gun/ballistic/revolver/grenadelauncher/sling/sling = masteritem
		if(istype(sling))
			var/newtime = sling.get_draw_time(mastermob, FALSE)
			if(newtime)
				return newtime
	return chargetime //failsafe default value should the above conditions not be met

/datum/intent/arc/sling
	chargetime = 1
	chargedrain = SLING_CHARGEDRAIN
	charging_slowdown = 3
	ready_sound = 'sound/foley/slingload.ogg'

/datum/intent/arc/sling/can_charge(atom/clicked_object)
	if(istype(clicked_object, /obj/item/quiver) && istype(mastermob?.get_active_held_item(), /obj/item/gun/ballistic))
		return FALSE
	if(needs_loaded_launcher && !launcher_is_loaded())
		to_chat(mastermob, span_warning("I have nothing loaded!"))
		return FALSE

	return TRUE

/datum/intent/arc/sling/prewarning()
	if(!mastermob || mastermob.next_move > world.time)
		return
	if(last_prewarning_sound > world.time)
		return
	last_prewarning_sound = world.time + clickcd
	mastermob.visible_message(span_warning("[mastermob] swings [masteritem] in an arc!"))
	playsound(mastermob, sling_draw_sound(get_chargetime()), 100, FALSE, channel = CHANNEL_WEAPON_DRAW)

/datum/intent/arc/sling/get_chargetime() //same curve as swing but slower, for throwing through teammates
	if(mastermob && chargetime)
		var/obj/item/gun/ballistic/revolver/grenadelauncher/sling/sling = masteritem
		if(istype(sling))
			var/newtime = sling.get_draw_time(mastermob, TRUE)
			if(newtime)
				return newtime
	return chargetime //failsafe default value should the above conditions not be met

/datum/intent/swing/sling/wood/prewarning()
	if(!mastermob || mastermob.next_move > world.time)
		return
	if(last_prewarning_sound > world.time)
		return
	last_prewarning_sound = world.time + clickcd
	mastermob.visible_message(span_warning("[mastermob] draws [masteritem]!"))
	playsound(mastermob, 'sound/combat/Ranged/bow-draw-01.ogg', 100, FALSE)

/datum/intent/arc/sling/wood/prewarning()
	if(!mastermob || mastermob.next_move > world.time)
		return
	if(last_prewarning_sound > world.time)
		return
	last_prewarning_sound = world.time + clickcd
	mastermob.visible_message(span_warning("[mastermob] draws [masteritem] in an arc!"))
	playsound(mastermob, 'sound/combat/Ranged/bow-draw-01.ogg', 100, FALSE)
