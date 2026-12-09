SMODS.Joker {
    key = 'unik_go_back_to_the_club',
    atlas = "unik_normal_jokers",
	pos = { x = 9, y = 4 },
    rarity = 2,
    cost = 7,
	config = {
		extra = {
			mult = -2,
            money = 2,
		},
	},
	perishable_compat = true,
    eternal_compat = true,
    blueprint_compat = true,
    demicolon_compat = true,
    attributes = { 'mult','economy','suit','clubs'},
	loc_vars = function(self, info_queue, center)
		return {
			vars = {
				localize("Clubs","suits_plural"),center.ability.extra.money,center.ability.extra.mult,
                colours = {
                    G.C.SUITS["Clubs"],
                },
			},
		}
	end,
    pools = { ["Meme"] = true },
    unlocked = false,
  	discovered = false,
    check_for_unlock = function(self, args)
        if args.type == 'modify_deck' and G.GAME.unik_destroyed_suits and G.GAME.unik_destroyed_suits.Clubs >= 16 then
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
        if context.forcetrigger or 
        (context.individual and context.cardarea == G.play and context.other_card:is_suit('Clubs')) then
        
            return {
                mult = card.ability.extra.mult,
                dollars = card.ability.extra.money,
            }
        end
	end,
	--do not spawn if no interest
	in_pool = function(self)
		return UNIK.suit_in_deck('Clubs') 
	end,
}