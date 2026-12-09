SMODS.Joker {
    key = 'unik_no_mercy',
    atlas = "unik_normal_jokers",
	pos = { x = 11, y = 4 },
    rarity = 2,
    cost = 7,
	config = {
		extra = {
            numerator = 1,
            denominator = 3,
		},
	},
	perishable_compat = true,
    eternal_compat = true,
    blueprint_compat = true,
    attributes = { 'destroy_card','suit','hearts','chance'},
	loc_vars = function(self, info_queue, center)
        local new_numerator, new_denominator = SMODS.get_probability_vars(center, center.ability.extra.numerator, center.ability.extra.denominator, 'unik_no_mercy_chance')
		return {
			vars = {
				new_numerator, new_denominator,localize("Hearts","suits_plural"),localize("Hearts","suits_singular"),
                colours = {
                    G.C.SUITS["Hearts"],
                },
			},
		}
	end,
    unlocked = false,
  	discovered = false,
    check_for_unlock = function(self, args)
        if args.type == 'modify_deck' and G.GAME.unik_destroyed_suits and G.GAME.unik_destroyed_suits.Hearts >= 16 then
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
        if context.final_scoring_step and context.scoring_hand then
            for i,v in pairs(context.scoring_hand) do
                local valid_cards = {}
                for j,g in pairs(G.hand.cards) do
                    if not g.is_selected_by_mercy and not g:is_suit('Hearts',true) then
                        valid_cards[#valid_cards+1] = g
                    end
                end
                if #valid_cards > 0 and v:is_suit('Hearts',true) then
                    if SMODS.pseudorandom_probability(card, 'unik_no_mercy_chance', card.ability.extra.numerator, card.ability.extra.denominator, 'unik_no_mercy_chance') then
                        local victim = pseudorandom_element(valid_cards, pseudoseed("unik_no_mercy_kill"))
                        victim.is_selected_by_mercy = true
                        victim.selected_mercy_origin = v
                    end
                end
            end
        end
	end,
	--do not spawn if no interest
	in_pool = function(self)
		return UNIK.suit_in_deck('Hearts') 
	end,
}