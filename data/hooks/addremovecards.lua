
function selfDestruction(card,message,color,dissolve,timer,bypass_eternal)
    SMODS.destroy_cards({card},{pinch_anim = not dissolve and true or false,bypass_eternal = bypass_eternal or true})
    card_eval_status_text(card, "extra", nil, nil, nil, {
        message = localize(message),
        colour = color,
        card=card,
        delay = timer or 0.5,
    })
end

function CardArea:brute_force_highlight(card,silent)
    self.highlighted[#self.highlighted+1] = card
    card:highlight(true)
    if not silent then play_sound('cardSlide1') end
end

-- mmm shallow....
function UNIK.shallow_copy(t)
	local t2 = {}
	for k, v in pairs(t) do
		t2[k] = v
	end
	return t2
end

function selfDestruction_noMessage(card,dissolve,bypass_eternal)
    SMODS.destroy_cards({card},{pinch_anim = not dissolve and true or false,bypass_eternal = bypass_eternal or true})
end
local remove_ref = Card.remove
function Card.remove(self)

    local ret = remove_ref(self)
    if not G.GAME.ignore_delete_context and not G.SETTINGS.paused and self.playing_card and G.playing_cards and TableContains(G.playing_cards,self) then 
        check_for_unlock({type = 'modify_deck'}) 
            
    end
    return ret
end

local removeHook = Card.remove_from_deck
function Card:remove_from_deck(from_debuff)
    if (self.added_to_deck) then
        SMODS.calculate_context({ unik_remove_from_deck = true, removed = self, from_debuff = from_debuff})
    end
    local ret = removeHook(self,from_debuff)
    return ret
end

local add_to_deck_hook = Card.add_to_deck
function Card:add_to_deck(from_debuff)
    add_to_deck_hook(self,from_debuff)
    if self and self.config.center and self.config.center.rarity == 'unik_nil_rarity' then
        if self.ability and self.ability.unik_taw then
            UNIK.instakill()
        else
            selfDestruction_noMessage(self)
        end
    end
    if self.ability and self.ability.extra and type(self.ability.extra) == 'table' and self.ability.extra.unik_hand_size_added then
        self.ability.extra.unik_hand_size_added = nil
    end
    if self.ability and self.ability.extra and type(self.ability.extra) == 'table' and self.ability.extra.unik_selection_limit_added then
        self.ability.extra.unik_selection_limit_added = nil
    end
    if self.ability and self.ability.extra and type(self.ability.extra) == 'table' and self.ability.extra.dragon_attempt_made then
        self.ability.extra.dragon_attempt_made = nil
    end
    if self then
        SMODS.calculate_context({ unik_add_to_deck = true, added = self, from_debuff = from_debuff})
    end
        self.will_be_destroyed_1 = nil
       self.will_be_gored = nil
       self.is_selected_by_mercy = nil
end



local emplaceHook = CardArea.emplace
function CardArea:emplace(card, location, stay_flipped)
    local oldArea = card and card.area or nil

    card.eaten = nil
    
    emplaceHook(self,card, location, stay_flipped)
    --detrimental jokers ALWAYS go to G.unik_detriment_area
    if G.unik_detriment_area and (card.config.center.rarity == 'unik_detrimental' or card.config.center.rarity == 'cry_cursed') and self ~= G.unik_detriment_area and self == G.jokers then
        print("move to detriment area")
        G.jokers:remove_card(card)
        G.unik_detriment_area:emplace(card)
    end
    if self == G.hand and card and card.config.center and card.config.center.unik_add_to_hand and type(card.config.center.unik_add_to_hand) == 'function' then
        card.config.center:unik_add_to_hand(card)
        print("Attempt func")
    elseif self ~= G.hand and oldArea and oldArea == G.hand and card and card.config.center and card.config.center.unik_remove_from_hand and type(card.config.center.unik_remove_from_hand) == 'function' then
        card.config.center:unik_remove_from_hand(card)
        print("Attempt rem func")
    end
    
    if card and card.config.center and card.config.center.rarity == 'unik_nil_rarity' and (self == G.pack_cards or self == G.shop_jokers or self == G.consumeables or self == G.jokers or self == G.shop_booster or self == G.shop_vouchers )then
        if card.ability and card.ability.unik_taw then
            UNIK.instakill()
        else
            selfDestruction_noMessage(self)
        end
    end
    if card then card.will_be_destroyed_1 = nil end
                if card then card.will_be_gored = nil end
                if card then card.is_selected_by_mercy = nil end
    if  G.consumeables and G.jokers then
        SMODS.calculate_context({ unik_emplace = true, added = card, cardarea = self,location = location, isFlipped = stay_flipped})
    end
    
    --Happiness is mandatory: Joker slot check after the hook
    if card.ability.set == "unik_lartceps" then
        card.ability.eternal = true
        card.ability.perishable = nil
        card.ability.rental = true
        card.ability.unik_triggering = true
        card.ability.dissolve_immune = true
        card.ability.debuff_immune = true
        unik_set_sell_cost(card,-666)
    end
    if card and card.ability and card.ability.extra and type(card.ability.extra) == 'table' and card.ability.extra.unik_unique and card.added_to_deck then
        for i,v in pairs(G.playing_cards) do
            if card.config.center.key == v.config.center.key and v ~= card then
                selfDestruction(card,"k_nope_ex",G.C.MULT)
                return true
            end
        end
    end
    if card.ability.unik_disposable or card.ability.unik_niko or card.ability.unik_depleted then
        unik_set_sell_cost(card,0)
    end
    if card and card.config and card.config.center and card.config.center.key == 'j_unik_eternal_egg' and (self == G.shop_jokers or self == G.shop_booster) then
        card.ability.eternal = true
    end
    --mainline:
    if self and self == G.consumeables and card and card.config and card.config.center and card.config.center.key == "c_unik_celeste" then
        card.ability.unik_decaying = true
        for i,v in pairs(G.consumeables.cards) do
            if v.config.center.key == "c_unik_celeste" and v ~= card then
                local edition = nil
                if card.edition then
                    edition = card.edition.key 
                end
                card:start_dissolve()
                --fallback to soul.
                 G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    func = function()
                        local n_card = create_card(nil,G.consumeables, nil, nil, nil, nil, not UNIK.hasBlindside() and 'c_soul' or 'c_bld_blindsoul', 'sup')
                        n_card.no_omega = true
                        n_card.ability.unik_decaying = true
                        n_card:add_to_deck()
                        if edition then
                            n_card:set_edition(edition, true)
                        end 
                        G.consumeables:emplace(n_card)
                        return true;
                    end
                }))
                break
            end
        end
    end
        if self and self == G.consumeables and card and card.config and card.config.center and card.config.center.key == "c_unik_ebott" then
            card.ability.unik_decaying = true
        for i,v in pairs(G.consumeables.cards) do
            if v.config.center.key == "c_unik_ebott" and v ~= card then
                local edition = nil
                if card.edition then
                    edition = card.edition.key 
                end
                card:start_dissolve()
                --fallback to soul.
                 G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    func = function()
                        local n_card = create_card(nil,G.consumeables, nil, nil, nil, nil,  not UNIK.hasBlindside() and 'c_soul' or 'c_bld_blindsoul', 'sup')
                        n_card.no_omega = true
                        n_card.ability.unik_decaying = true
                        n_card:add_to_deck()
                        if edition then
                            n_card:set_edition(edition, true)
                        end 
                        G.consumeables:emplace(n_card)
                        return true;
                    end
                }))
                break
            end
        end
    end
    if card.ability.unik_triggering then
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.3,
            blockable = false,
            func = function()
                card.ability.unik_can_autotrigger = true
                return true;
            end
        }))
    end
    if self == G.jokers then
        for _, v in pairs(G.jokers.cards) do
            --print("Joker in set:")
            --print(v.ability.name)
            if v.config.center.key == "j_cry_formidiulosus" then
                for x, w in pairs(G.jokers.cards) do
                    if (UNIK.detrimental_rarities[w.config.center.rarity] ) and not w.ability.extra.getting_captured then
                        --destory ghost
                        selfDestruction(w,"k_unik_pentagram_purified",G.C.MULT)
                        card_eval_status_text(v, "extra", nil, nil, nil, {
                            message = localize("k_nope_ex"),
                            colour = G.C.BLACK,
                            delay = 0.3
                        })
                        if G.GAME.unik_prevent_killing_cursed_jokers and not G.GAME.unik_prevent_killing_cursed_jokers2 then
                            --die
                            selfDestruction(v,"k_extinct_ex",G.C.BLACK)
                            G.GAME.unik_prevent_killing_cursed_jokers2 = true
                            -- G.E_MANAGER:add_event(  -- From buffoonery, supposed to oneshot you
                            -- Event({
                            --     trigger = "after",
                            --     delay = 0.2,
                            --     func = function()

                            --         return true
                            --     end,
                            -- }))
                            local text = localize('k_unik_legendary_pentagram_die')
                            attention_text({
                                scale = 2, text = text, hold = 2, align = 'cm', offset = {x = 0,y = -2.7},major = G.play,colour = G.C.UNIK_EYE_SEARING_RED
                            })
                            G.ROOM.jiggle = G.ROOM.jiggle + 5
                            if G.STATE ~= G.STATES.SELECTING_HAND then
                                return false
                            end
                            G.STATE = G.STATES.HAND_PLAYED
                            G.STATE_COMPLETE = true
                            end_round()
                        end
                    end
                    
                end
            end

        end
    end
end


--Hook to prevent selling Impounded if you're in debt.
local sellPrevention = Card.can_sell_card
function Card:can_sell_card(context)
    if self.ability.unik_ransomed then
        return false
    end
    local lockpick = next(find_joker("j_unik_lockpick"))
    if (G.play and #G.play.cards > 0) or
        (G.CONTROLLER.locked) or 
        (G.GAME.STOP_USE and G.GAME.STOP_USE > 0) --or 
        --G.STATE == G.STATES.BLIND_SELECT 
        then return false end
    --ALWAYS make it unsellable if detrimental.
    if (self.config.center.rarity == 'unik_detrimental' or self.config.center.set == 'Detriment') and not self.config.center.sellable then
        return false
    end
    if (G.SETTINGS.tutorial_complete or G.GAME.pseudorandom.seed ~= 'TUTORIAL' or G.GAME.round_resets.ante > 1) and
        self.area and
        self.area.config.type == 'joker' and
        (not SMODS.is_eternal(self, {from_sell = true}) or ( SMODS.is_eternal(self, {from_sell = true}) and lockpick and not self.config.center.dissolve_immune and not self.ability.dissolve_immune)) then
            if self.config.center.key == "j_unik_impounded" or self.config.center.must_afford_to_sell or self.config.center.key == "j_buf_afan_spc"  then
                --Takes in factor credit card
                if to_big((G.GAME.dollars-G.GAME.bankrupt_at) + self.ability.extra.cost) < to_big(0) then
                    return false
                end
            else
                return true
            end
    end
    
    
    local vaz = sellPrevention(self,context)
    return vaz
end

function UNIK.trigger_globals_after_play()
    G.E_MANAGER:add_event(Event({
        trigger = 'before',
        func = function()
            -- local cards_destroyed_after = {}
            -- for i,v in pairs(G.playing_cards) do
            --     -- if (v.will_be_destroyed_1  or v.will_be_gored) and not v.removed then
            --     if v.removed then
            --         cards_destroyed_after[#cards_destroyed_after+1] = v
            --         print("leftover cleanup")
            --     end
                    
            --     --      cards_destroyed_after[#cards_destroyed_after+1] = v
            --     -- end
            -- end
            -- SMODS.destroy_cards(cards_destroyed_after)
            return true
        end
    }))
   
    
end

function UNIK.get_sorted_by_position(area)
  local cards = {}

  for i = 1, #area.highlighted do
    cards[i] = area.highlighted[i]
  end

  table.sort(cards, function(a, b)
    return a.T.x < b.T.x
  end)

  return cards
end

--replacement function
function UNIK.spawn_card_from_attribute(attribute,args)
    local attempts = 0
    local copiers_pool = {}
    local type = args.type or "Joker"
    local backup = args.backup or "j_joker"
    local seed = args.seed or 'unik_attribute_spawn'
    repeat
        local jokers_pool = get_current_pool(type)
        for i, joker_key in ipairs(jokers_pool) do
            if G.P_CENTERS[joker_key] and G.P_CENTERS[joker_key].attributes and G.P_CENTERS[joker_key].attributes[attribute] then
                table.insert(copiers_pool, joker_key)
            end
        end
        attempts = attempts + 1
    until #copiers_pool ~= 0 or attempts > 1
    
    if #copiers_pool == 0 then
        copiers_pool = {backup} -- Blueprint makes more sense as the default, but 404 is funnier
    end

    local chosen_joker = pseudorandom_element(copiers_pool, pseudoseed(seed))
    local new_card = SMODS.create_card({key = chosen_joker})
    return new_card
end