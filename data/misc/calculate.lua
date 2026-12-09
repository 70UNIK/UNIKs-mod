SMODS.current_mod.calculate = function(self, context)
    --suit jokers unlock function for those
    if context.remove_playing_cards and context.removed then
        for i,v in pairs(context.removed) do
            for suit,_ in pairs(unik_get_all_suits2()) do
                if v:is_suit(suit,true) then
                    G.GAME.unik_destroyed_suits = G.GAME.unik_destroyed_suits or {}
                    G.GAME.unik_destroyed_suits[suit] = G.GAME.unik_destroyed_suits[suit] or 0
                    G.GAME.unik_destroyed_suits[suit] = G.GAME.unik_destroyed_suits[suit] + 1
                end
            end
        end 
    end
end