-- +100 Chips if played hand contains 2 spades, debuffs all played spades
SMODS.Joker {
    key = 'unik_black_screen_of_death',
    atlas = 'unik_normal_jokers',
	pos = { x = 11, y = 6 },
    rarity = 1,
    cost = 5,
	config = {
		extra = {
			chips = 120,
            cards = 2,
            suit = 'Spades',
		},
	},
	attributes = { 'chips','suit','spades','debuff' },
	perishable_compat = true,
    eternal_compat = true,
    demicolon_compat = true,
	blueprint_compat = true,
	loc_vars = function(self, info_queue, card)
		return {
			vars = {
				card.ability.extra.cards,localize(card.ability.extra.suit,"suits_plural"),
                card.ability.extra.chips,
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
		if context.joker_main and context.scoring_hand then
            local suits = 0
            for i,v in pairs(context.scoring_hand) do
                 if v:is_suit(card.ability.extra.suit,true) then
                    suits = suits + 1
                 end
            end
            if suits >= card.ability.extra.cards then
                return {
                    chips = card.ability.extra.chips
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
		return UNIK.suit_in_deck('Spades') 
	end,
}