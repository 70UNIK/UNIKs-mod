SMODS.Joker {
    key = 'unik_shovelware',
    atlas = "unik_normal_jokers",
	pos = { x = 8, y = 4 },
    rarity = 2,
    cost = 7,
	config = {
		extra = {
			spades = 2,
            sell_value = 2,
            decay_rounds = 5,
		},
	},
	perishable_compat = true,
    eternal_compat = true,
    blueprint_compat = true,
    demicolon_compat = true,
    attributes = { 'generation','joker','common','uncommon','suit','spades'},
	loc_vars = function(self, info_queue, center)
        if not center.edition or (center.edition and not center.edition.negative) then
			info_queue[#info_queue + 1] = G.P_CENTERS.e_negative
		end
        if not center.ability.unik_decaying then
            info_queue[#info_queue + 1] = { set = "Other", key = "unik_decaying",vars = { 5, 5 } }
        end
		return {
			vars = {
				localize("Spades","suits_plural"),center.ability.extra.spades,center.ability.extra.sell_value,center.ability.extra.decay_rounds,
                colours = {
                    G.C.SUITS["Spades"],
                },
			},
		}
	end,
    unlocked = false,
  	discovered = false,
    check_for_unlock = function(self, args)
        if args.type == 'modify_deck' and G.GAME.unik_destroyed_suits and G.GAME.unik_destroyed_suits.Spades >= 16 then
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
            G.E_MANAGER:add_event(Event({
                    trigger = "before",
                    delay = 0,
                    func = function()
                        local new_joker = SMODS.add_card({
                            set = "Joker",
                            area = G.jokers,
                            rarity = pseudorandom("unik_shovelware") * 0.95,
                            key_append = "unik_shovelware",
                        })
                        new_joker:set_edition({ negative = true }, true)
                        new_joker.ability.unik_decaying = true
                        new_joker.ability.unik_decaying_tally = card.ability.extra.decay_rounds
                        new_joker:start_materialize()
                        unik_set_sell_cost(new_joker,card.ability.extra.sell_value)
                        return true
                    end,
                }))
                
                return{
                    message = localize("k_plus_joker"), 
                    colour = G.C.SUITS["Spades"],
                }
        end
        if context.joker_main and context.scoring_hand then
            local spades = 0
            for i,v in pairs(context.scoring_hand) do
                if v:is_suit('Spades') then
                    spades = spades + 1
                end
            end
            if spades >= card.ability.extra.spades then
                G.E_MANAGER:add_event(Event({
                    trigger = "before",
                    delay = 0,
                    func = function()
                        local new_joker = SMODS.add_card({
                            set = "Joker",
                            area = G.jokers,
                            rarity = pseudorandom("unik_shovelware") * 0.95,
                            key_append = "unik_shovelware",
                        })
                        new_joker:set_edition({ negative = true }, true)
                        new_joker.ability.unik_decaying = true
                        new_joker.ability.unik_decaying_tally = card.ability.extra.decay_rounds
                        new_joker:start_materialize()
                        unik_set_sell_cost(new_joker,card.ability.extra.sell_value)
                        return true
                    end,
                }))
                
                return{
                    message = localize("k_plus_joker"), 
                    colour = G.C.SUITS["Spades"],
                }
            end
        end
	end,
	--do not spawn if no interest
	in_pool = function(self)
		return UNIK.suit_in_deck('Spades') 
	end,
}