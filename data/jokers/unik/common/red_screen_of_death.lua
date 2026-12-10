-- scored cards give +5 Mult if scored hand contain 2 hearts, all played hearts are debuffed
SMODS.Joker {
    key = 'unik_red_screen_of_death',
    atlas = 'unik_normal_jokers',
	pos = { x = 12, y = 6 },
    rarity = 1,
    cost = 5,
	config = {
		extra = {
			mult = 7,
            cards = 2,
            suit = 'Hearts',
		},
	},
	attributes = { 'mult','suit','hearts','debuff' },
	perishable_compat = true,
    eternal_compat = true,
    demicolon_compat = true,
	blueprint_compat = true,
	loc_vars = function(self, info_queue, card)
		return {
			vars = {
				card.ability.extra.cards,localize(card.ability.extra.suit,"suits_plural"),
                card.ability.extra.mult,
                colours = {
                    G.C.SUITS[card.ability.extra.suit],
                },
			},
		}
	end,
	calculate = function(self, card, context)
        if context.press_play then
             G.E_MANAGER:add_event(Event({
                trigger = "after",
                func = function()
                    for i,v in pairs(G.play.cards) do
                        if v:is_suit(card.ability.extra.suit,true) then
                            G.E_MANAGER:add_event(Event({
                                trigger = "before",
                                delay = 0.1,
                                func = function()
                                    v:set_debuff(true)
                                    v:juice_up()
                                    card:juice_up()
                                    play_sound('cancel', 0.8+ (0.9 + 0.2*math.random())*0.2, 1)
                                    return true
                                end
                            }))
                        end
                    end
                    return true
                end
            }))
        end
        if context.individual and context.cardarea == G.play then
            local suits = 0
            for i,v in pairs(context.scoring_hand) do
                 if v:is_suit(card.ability.extra.suit,true) then
                    suits = suits + 1
                 end
            end
            if suits >= card.ability.extra.cards then
                return {
                    mult = card.ability.extra.mult
                }
            end
        end
        if context.after then
             G.E_MANAGER:add_event(Event({
                trigger = "after",
                delay = 0.5,
                func = function()
                    for i,v in pairs(G.play.cards) do
                        if v:is_suit(card.ability.extra.suit) then
                            v:set_debuff()
                        end
                    end
                    return true
                end
            }))
        end
	end,
	--do not spawn if no interest
	in_pool = function(self)
		return UNIK.suit_in_deck('Hearts') 
	end,
}