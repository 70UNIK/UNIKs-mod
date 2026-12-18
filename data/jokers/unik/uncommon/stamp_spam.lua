SMODS.Joker {
    key = 'unik_stamp_spam',
    atlas = 'unik_normal_jokers',
	pos = { x = 4, y = 3 },
    rarity = 2,
    cost = 6,
    blueprint_compat = false,
    perishable_compat = true,
	eternal_compat = false,
    demicolon_compat = true,
    config = {extra = {triggers = 4}},
    attributes = { 'seals','editions','modify_card'},
    loc_vars = function(self, info_queue, center)
        return { vars = {center.ability.extra.triggers}}
	end,
    calculate = function(self, card, context)
        if context.forcetrigger or (context.before and UNIK.contains_spectrum(context.poker_hands)) and card.ability.extra.triggers > 0 and not context.blueprint and not context.repetition and not context.retrigger_joker then
            if context.scoring_hand then
                for i,v in pairs(context.scoring_hand) do
                    if not v.seal then
                        v:set_seal(
                            SMODS.poll_seal({ guaranteed = true, type_key = "stamp_spam" }),
                            true,
                            false
                        )
                        v:juice_up()
                    end
                end
                card.ability.extra.triggers = card.ability.extra.triggers - 1
                if card.ability.extra.triggers < 1 then
                    selfDestruction(card,"k_unik_passport_denied",G.C.DARK_EDITION)
                else
                    return{
                        message = card.ability.extra.triggers..'',
                        colour = G.C.DARK_EDITION,
                    }
                end
                
            end
            
        end
    end,
    in_pool = function(self)
		if UNIK.spectrum_played() then
			return true
		end
		return false
	end,
    check_for_unlock = function(self, args)
        if args.type == 'modify_deck' and G.playing_cards then
            local unique_seals = {}
            for i,v in pairs(G.playing_cards) do
                if v.seal then
                    unique_seals[v.seal] = true
                end
            end
            local seals = 0
            for i,v in pairs(unique_seals) do
                seals = seals + 1
            end
            return seals >= 4
        end
    end,
    locked_loc_vars = function(self, info_queue, card)
        return {
            vars = {
                4
            }
        }
    end,
    unlocked = false,
  	discovered = false,
}