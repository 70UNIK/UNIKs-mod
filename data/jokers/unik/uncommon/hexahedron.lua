SMODS.Joker {
    key = 'unik_hexahedron',
    atlas = "unik_normal_jokers",
	pos = { x = 10, y = 4 },
    rarity = 2,
    cost = 7,
	config = {
		extra = {
			diamonds = 3,
            curr_diamonds = 0,
            x_mult = 0.08,
		},
	},
	perishable_compat = true,
    eternal_compat = true,
    blueprint_compat = true,
    demicolon_compat = true,
    attributes = { 'xmult','jokers','perma_bonus','suit','diamonds','modify_card'},
	loc_vars = function(self, info_queue, center)
		return {
			vars = {
				center.ability.extra.diamonds,center.ability.extra.curr_diamonds,center.ability.extra.x_mult,localize("Diamonds","suits_plural"),
                colours = {
                    G.C.SUITS["Diamonds"],
                },
			},
		}
	end,
    unlocked = false,
  	discovered = false,
    check_for_unlock = function(self, args)
        if args.type == 'modify_deck' and G.GAME.unik_destroyed_suits and G.GAME.unik_destroyed_suits.Diamonds >= 16 then
			return true
        end
    end,
    locked_loc_vars = function(self, info_queue, card)
        return {
        vars = {
            16
        }
        }
    end,
    
	calculate = function(self, card, context)
        if context.forcetrigger then
                local joker = pseudorandom_element(G.jokers.cards, pseudoseed("unik_hexahedron_select"))
                joker.ability["perma_x_mult"] = joker.ability["perma_x_mult"] or 0
				joker.ability["perma_x_mult"] = joker.ability["perma_x_mult"] + card.ability.extra.x_mult
				
                return {
                    func = function()
                        G.E_MANAGER:add_event(Event({
                            func = function()
                                card:juice_up()
                                return true
                            end,
                        }))
                        card_eval_status_text(joker, "extra", nil, nil, nil, {
                            message = localize('k_upgrade_ex'),
                            colour = G.C.MULT,
                            card=joker,
                            delay = 0.5,
                        })
                    end
                }
				
        end
        if (context.individual and context.cardarea == G.play and context.other_card:is_suit('Diamonds')) then
            
            
            if card.ability.extra.curr_diamonds >= card.ability.extra.diamonds - 1 then
                if not context.blueprint then
                    card.ability.extra.curr_diamonds = 0
                end
                local joker = pseudorandom_element(G.jokers.cards, pseudoseed("unik_hexahedron_select"))
                joker.ability["perma_x_mult"] = joker.ability["perma_x_mult"] or 0
				joker.ability["perma_x_mult"] = joker.ability["perma_x_mult"] + card.ability.extra.x_mult
				return {
                    func = function()
                        G.E_MANAGER:add_event(Event({
                            func = function()
                                card:juice_up()
                                return true
                            end,
                        }))
                        card_eval_status_text(joker, "extra", nil, nil, nil, {
                            message = localize('k_upgrade_ex'),
                            colour = G.C.MULT,
                            card=joker,
                            delay = 0.5,
                        })
                    end
                }
            else
                if not context.blueprint then
                    card.ability.extra.curr_diamonds = card.ability.extra.curr_diamonds + 1
                end
            end
        end
	end,
	--do not spawn if no interest
	in_pool = function(self)
		return UNIK.suit_in_deck('Diamonds') 
	end,
}