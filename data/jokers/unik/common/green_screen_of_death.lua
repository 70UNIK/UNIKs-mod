--retriggers 3 random undebuffed played cards if scored hand contains 2 noughts, all played noughts are debuffed 
SMODS.Joker {
    key = 'unik_green_screen_of_death',
    atlas = 'unik_normal_jokers',
	pos = { x = 14, y = 6 },
    rarity = 1,
    cost = 5,
	config = {
		extra = {
            numerator = 1,
            denominator = 3,
            cards = 2,
            suit = 'unik_Noughts',
		},
	},
    pixel_size = { w = 71, h = 89 },
	attributes = { 'retrigger','suit','debuff','unik_noughts','chance'},
	perishable_compat = true,
    eternal_compat = true,
    demicolon_compat = true,
	blueprint_compat = true,
	loc_vars = function(self, info_queue, card)
        local new_numerator2, new_denominator2 = SMODS.get_probability_vars(card, card.ability.extra.numerator, card.ability.extra.denominator, 'unik_green_screen')
		return {
			vars = {
				card.ability.extra.cards,localize(card.ability.extra.suit,"suits_plural"),
                new_numerator2, new_denominator2,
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
        if context.cardarea == G.play and context.repetition and not context.repetition_only then
            local suits = 0
            for i,v in pairs(context.scoring_hand) do
                 if v:is_suit(card.ability.extra.suit,true) then
                    suits = suits + 1
                 end
            end
            if suits >= card.ability.extra.cards then
                if SMODS.pseudorandom_probability(card, 'unik_green_screen', card.ability.extra.numerator, card.ability.extra.denominator, 'unik_green_screen') then
                    return {
                    message = localize('k_again_ex'),
                    repetitions = 1,
                    colour = G.C.SUITS[card.ability.extra.suit],
                    card = card,
                }
                end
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
		return UNIK.suit_in_deck('unik_Noughts') 
	end,
}