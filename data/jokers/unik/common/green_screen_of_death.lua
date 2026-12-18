--retriggers 3 random undebuffed played cards if scored hand contains 2 noughts, all played noughts are debuffed 
SMODS.Joker {
    key = 'unik_green_screen_of_death',
    atlas = 'unik_normal_jokers',
	pos = { x = 14, y = 6 },
    rarity = 1,
    cost = 5,
	config = {
		extra = {
            triggers = 3,
            cards = 2,
            suit = 'unik_Noughts',
            random_key = ""
		},
	},
    pixel_size = { w = 71, h = 89 },
	attributes = { 'retrigger','suit','debuff','unik_noughts'},
	perishable_compat = true,
    eternal_compat = true,
    demicolon_compat = true,
	blueprint_compat = true,
	loc_vars = function(self, info_queue, card)
       
		return {
			vars = {
				card.ability.extra.cards,localize(card.ability.extra.suit,"suits_plural"),
                card.ability.extra.triggers,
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
        if context.before and context.scoring_hand then
           
            card.ability.extra.tracking_code = UNIK.random_string(50)
             local suits = 0
            for i,v in pairs(G.play.cards) do
                 if v:is_suit(card.ability.extra.suit,true) then
                    suits = suits + 1
                 end
            end
            if suits >= card.ability.extra.cards then
                for g = 1,card.ability.extra.triggers do
                    local legit_cards = {}
                    for i,v in pairs(context.scoring_hand) do
                        if not v.debuff and not v[card.ability.extra.tracking_code] then
                            legit_cards[#legit_cards+1] = v
                        end
                    end
                    if #legit_cards > 0 then
                        local tracked_card = pseudorandom_element(legit_cards,pseudoseed("greenscreen_unik_select"))
                        tracked_card[card.ability.extra.tracking_code] = true
                    end
                end  
            end
                      
        end

        if context.cardarea == G.play and context.repetition and not context.repetition_only and context.other_card then
            local suits = 0
            for i,v in pairs(G.play.cards) do
                 if v:is_suit(card.ability.extra.suit,true) then
                    suits = suits + 1
                 end
            end
            if suits >= card.ability.extra.cards then
                if context.other_card[card.ability.extra.tracking_code] then
                    return {
                    message = localize('k_again_ex'),
                    repetitions = 1,
                    card = card,
                }
                end
            end
        end
        if context.after then
            if card.ability.extra.tracking_code then
                for i,v in pairs(G.playing_cards) do
                    if v[card.ability.extra.tracking_code] then
                        print("triggered card detected!")
                    end
                    v[card.ability.extra.tracking_code] = nil
                end
            end
            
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