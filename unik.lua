local mod_path = "" .. SMODS.current_mod.path
unik_config = SMODS.current_mod.config
UNIK = SMODS.current_mod
-- unik_config.unik_overshoot_level = 3
if not UNIK then
	UNIK = {}
end

SMODS.Shader({
    key = "badge_shader",
    path = "badge_shader.fs",
	send_vars = function (element, ...)
--        if math.random() < 0.01 then print("shader's working") end
        local tile_scale = G.TILESCALE*G.TILESIZE*G.CANV_SCALE
        local vt = {x=element.VT.x, y=element.VT.y, w=element.VT.w, h=element.VT.h}
        vt.x = vt.x + (element.container and element.container.T.x or 0)
        vt.y = vt.y + (element.container and element.container.T.y + 0.018 or 0)
        local pos = {vt.x * tile_scale, vt.y * tile_scale}
        local size = {vt.w * tile_scale, vt.h * tile_scale}
		--print("BADGE SIZE: ")
		--print( size)
        return {
            badge_pos = pos,
            badge_size = size,
        }
    end
})

--function to get no. jokers from other mods, used to modify spawn rate of "rare" rares, such as EARTHMOVER and foundation.

-- Enable optional features
SMODS.current_mod.optional_features = {
	retrigger_joker = true,
	post_trigger = true,
	--object_weights = true, --Issue fixed with it breaking pools but only in dev smods
	--quantum_enhancements = false,
	-- Here are some other ones Steamodded has
	-- These ones add new card areas that Steamodded will calculate through
	-- Might already be useful for sticker calc

	cardareas = {
		deck = true,
		discard = true, -- used by scorch
		unscored = true,
	},
}

function UNIK.has_bos()
	
	return UNIK.has_BOS()
end
function UNIK.has_BOS()
	if next(SMODS.find_mod("BOS")) or next(SMODS.find_mod("bos")) then
		return true
	end
	return false
end

function UNIK.get_bos_prefix()
	return 'bos'
end
if next(SMODS.find_mod("Cryptlib")) then
	print("CRYPTLIB IS FOUND")
end

function AlterConfigWithbos(config1,config2)
	if UNIK.has_bos() then
		return config2
	end
	return config1
end

SMODS.current_mod.config_tab = function() --Config tab
	
	return {
	n = G.UIT.ROOT,
	config = {
		align = "cm",
		padding = 0.05,
		colour = G.C.CLEAR,
	},
	nodes = {
		create_toggle({
			label = localize("unik_indigenous_summit_names_option"),
			ref_table = unik_config,
			ref_value = "unik_indigenous_summit_names",
			info = {
				localize("unik_indigenous_summit_names_desc"),
			},
		}),
		create_toggle({
			label = localize("unik_legendary_blinds_option"),
			ref_table = unik_config,
			ref_value = "unik_legendary_blinds",
			info = AlterConfigWithbos(
				{
					localize("unik_legendary_blinds_desc1"),
				},
				{
					localize("unik_legendary_blinds_desc1"),
					localize("unik_legendary_blinds_desc3"),
				}
			)
		}),
		create_toggle({
			label = localize("unik_always_toggle_unlock_option"),
			ref_table = unik_config,
			ref_value = "unik_always_toggle_unlock",
			info = {
				localize("unik_always_toggle_unlock_desc"),
				localize("unik_always_toggle_unlock_desc2"),
			}
		}),
		create_toggle({
			label = localize("unik_enable_overshoot_option"),
			ref_table = unik_config,
			ref_value = "unik_overshoot_enabled",
			info = AlterConfigWithbos({
					localize("unik_overshoot_enable_desc"),
				},
				{
					localize("unik_overshoot_enable_desc"),
					localize("unik_overshoot_enable_desc2")
				}
			),
		}),
		create_toggle({
			label = localize("unik_custom_menu_option"),
			ref_table = unik_config,
			ref_value = "unik_custom_menu",
			info = {
				localize("unik_menu_desc"),
			},
		}),
	},
	}
end

--
function UNIK.hasBlindside()
	if next(SMODS.find_mod("Blindside")) then
		if G and G.GAME and G.GAME.selected_back and G.GAME.selected_back.effect and G.GAME.selected_back.effect.center and G.GAME.selected_back.effect.center.config and G.GAME.selected_back.effect.center.config.extra then
			if not G.GAME.selected_back.effect.center.config.extra.blindside then return false end
			return true
		end
	end
	return false
end

function firstToUpper(str)
    return (str:gsub("^%l", string.upper))
end

function UNIK.overshootEnabled(no_comment)
	if not unik_config.unik_overshoot_enabled then
		return false
	end
	--temporary
	-- if UNIK.hasBlindside() then
	-- 	if not no_comment then
	-- 		print("All overshoot functionality in Blindside is temporarily disabled until v0.7.")
	-- 	end
		
	-- 	return false
	-- end
	return true
end

function UNIK.isIndigenousSummitNaming()
	if unik_config.unik_indigenous_summit_names then
		return true
	end
	return false
end

-- function 'unik_consumables'
-- 	-- if UNIK.isIndigenousSummitNaming() then
-- 	-- 	return 'unik_summits_alt'
-- 	-- end
-- 	return 'unik_consumables'
-- end

if (SMODS.Mods["Cryptid"] or {}).can_load then
	--print("So, you chose slop... Well be prepared to be treated as slop in return...")
	--UNIK.overshootEnabled() = true
	--unik_config.unik_legendary_blinds = true
end

NFS.load(mod_path .. "data/attributes.lua")()
-- print("OVERSHOOT LEVEL:")
-- print(unik_config.unik_overshoot_level)
NFS.load(mod_path .. "talismanless.lua")()
NFS.load(mod_path .. "data/hooks/startup.lua")()
NFS.load(mod_path .. "data/hooks/addremovecards.lua")()
NFS.load(mod_path .. "data/hooks/hand_size_change.lua")()
NFS.load(mod_path .. "data/hooks/colours.lua")()
NFS.load(mod_path .. "data/hooks/updater.lua")()
NFS.load(mod_path .. "data/hooks/boosterHooks.lua")()
NFS.load(mod_path .. "data/misc/plurals.lua")()
NFS.load(mod_path .. "data/misc/activated_ability.lua")()
NFS.load(mod_path .. "data/misc/calculate.lua")()
NFS.load(mod_path .. "data/misc/stringgen.lua")()

--Custom spectrum stuff
function UNIK.can_load_spectrums()
	if (not PB_UTIL or ( PB_UTIL and not PB_UTIL.config.suits_enabled))
	 and not next(SMODS.find_mod("Bunco"))
	  and not next(SMODS.find_mod("SixSuits")) 
	  and not (SMODS.Mods["SpectrumFramework"] or {}).can_load
	  then
		return true
	end
	return false
end
SMODS.Atlas {
	key = "modicon",
	path = "modicon.png",
	px = 34,
	py = 34
}
SMODS.Atlas {
	key = "achievements",
	path = "cry_achievements.png",
	px = 66,
	py = 66,
}

--NEW UNIFIED GENERAL ATLASes

SMODS.Atlas {
	key = "unik_consumables",
	path = "unik_consumables.png",
	px = 71,
	py = 95
}
SMODS.Atlas {
	key = "unik_normal_jokers",
	path = "unik_normal_jokers.png",
	px = 71,
	py = 95
}

SMODS.Atlas {
	key = "unik_character_jokers",
	path = "unik_character_jokers.png",
	px = 71,
	py = 95
}

SMODS.Atlas {
	key = "unik_finity_jokers",
	path = "unik_finity_jokers.png",
	px = 71,
	py = 95
}

SMODS.Atlas {
	key = "unik_blindside_consumables",
	path = "unik_blindside_consumables.png",
	px = 71,
	py = 95
}

SMODS.Atlas {
	key = "unik_enhancements",
	path = "unik_enhancements.png",
	px = 71,
	py = 95
}

SMODS.Atlas {
	key = "unik_stakes",
	path = "unik_stakes.png",
	px = 29,
	py = 29
}

SMODS.Atlas {
	key = "unik_akio_icons",
	path = "unik_akio_icons.png",
    px = 34,
    py = 34
}

SMODS.Atlas {
	key = "unik_blindside_jokers",
	path = "unik_blindside_jokers.png",
	atlas_table = "ANIMATION_ATLAS", 
    px = 34,
    py = 34,
	frames = 21
}

SMODS.Atlas {
	key = "unik_legendary_blind_enhancements",
	path = "unik_legendary_blind_enhancements.png",
	px = 71,
	py = 95
}

SMODS.ObjectType({
	key = "riff_raff",
	default = "j_riff_raff",
	cards = {
		'j_riff_raff',
	},
})
--hooks--
---happiness is mandatory ---
SMODS.Atlas({ 
	key = "unik_showdown_blinds", 
	atlas_table = "ANIMATION_ATLAS", 
	path = "unik_showdown_blinds.png", 
	px = 34, 
	py = 34, 
	frames = 21 })
	SMODS.Atlas({ 
		key = "unik_legendary_blinds", 
		atlas_table = "ANIMATION_ATLAS", 
		path = "unik_legendary_blinds.png", 
		px = 34, 
		py = 34, 
		frames = 21 })
SMODS.Sound({
	key = "gunshot",
	path = "gunshot.ogg",
})
SMODS.Sound({
	key = "loudbuzzer",
	path = "loudbuzzer.ogg",
})
SMODS.Sound({
	key = "gore6",
	path = "gore6.ogg",
})
SMODS.Sound({
	key = "explosion1",
	path = "explosion1.ogg",
})
SMODS.Sound({
	key = "explosion2",
	path = "explosion2.ogg",
})
SMODS.Sound({
	key = "woodBreak",
	path = "woodBreak.ogg",
})
SMODS.Sound({
	key = "metalbreak",
	path = "metalbreak.ogg",
})
SMODS.Sound({
	key = "rock_break",
	path = "rock_break.ogg",
})
SMODS.Sound({
	key = "locked_break",
	path = "locked_break.ogg",
})

SMODS.Atlas {
	key = "unik_stickers",
	path = "unik_stickers.png",
	px = 71,
	py = 95
}
SMODS.Atlas {
	key = "unik_tags",
	path = "unik_tags.png",
	px = 34,
	py = 34
}
SMODS.Atlas {
	key = "placeholders",
	path = "placeholders.png",
	px = 71,
	py = 95
}
SMODS.Atlas {
	key = "unik_lartceps",
	path = "unik_lartceps.png",
	px = 71,
	py = 95
}
SMODS.Atlas {
	key = "unik_decks",
	path = "unik_decks.png",
	px = 71,
	py = 95
}

SMODS.Atlas {
	key = "unik_blindside_blinds",
	path = "unik_blindside_blinds.png",
	px = 71,
	py = 95
}

SMODS.Atlas {
	key = "unik_trinkets",
	path = "unik_trinkets.png",
	px = 71,
	py = 95
}



-- Pool used by boss blind jokers
SMODS.ObjectType({
	key = "unik_boss_blind_joker",
	default = "j_seance", --cause that is hot garbage
	cards = {},
})
SMODS.ConsumableType {
	key = "lartceps",
	prefix_config = { key = true },
	primary_colour = HEX("000000"),
	secondary_colour = HEX("ff0000"),
	shop_rate = 0.0,
	loc_txt = {},
	default = "c_unik_hellspawn", 
	in_pool = function(self, args)
        return false
    end
}
SMODS.Atlas {
	key = "unik_seals",
	path = "unik_seals.png",
	px = 71,
	py = 95
}

SMODS.ConsumableType {
	key = "unik_summit",
	prefix_config = { key = true },
	primary_colour = HEX("000000"),
	secondary_colour = HEX("000000"),
	shop_rate = 0.0,
	loc_txt = {},
	default = "c_unik_elbert", 
}

SMODS.UndiscoveredSprite({
	key = "unik_summit",
	atlas = "unik_consumables",
	path = "unik_consumables.png",
	pos = { x = 2, y = 2 },
	px = 71,
	py = 95,
})

SMODS.UndiscoveredSprite({
	key = "unik_lartceps",
	atlas = "unik_lartceps",
	path = "unik_lartceps.png",
	pos = { x = 0, y = 2 },
	px = 71,
	py = 95,
})



--fonts
SMODS.Font {
    key = 'unik_five_by_five',
    path = 'five_by_five.ttf',
	render_scale = 256,
	TEXT_HEIGHT_SCALE = 0.7,
	TEXT_OFFSET = { x = 0, y = -50 },
	FONTSCALE = 0.11,
	squish = 0.9,
	DESCSCALE = 1
}


--RARITIES--
--Discount exotic
SMODS.Rarity({
	key = "unik_ancient",
	loc_txt = {},
	badge_colour = G.C.UNIK_ANCIENT,
	fallback_joker = 'j_ancient'
})
if (SMODS.Mods["Cryptid"] or {}).can_load then
    Cryptid.pointerblistifytype("rarity", "unik_ancient")
end

--Discount Cursed
-- SMODS.Rarity({
-- 	key = "unik_detrimental",
-- 	loc_txt = {},
-- 	badge_colour = HEX("474931"),
-- 	fallback_joker = 'j_unik_impounded'
-- })
NFS.load(mod_path .. "data/overrides/rarity_ownership.lua")() 

UNIK.detrimental_rarities = {
	unik_detrimental = true,
	cry_cursed = true,
	jen_junk = true,
	jen_doom = true,
	valk_supercursed = true,
}

-- stickers
NFS.load(mod_path .. "data/stickers/shielded.lua")() 
NFS.load(mod_path .. "data/stickers/limited_edition.lua")() 
NFS.load(mod_path .. "data/stickers/triggering.lua")() 
NFS.load(mod_path .. "data/stickers/depleted.lua")() 
NFS.load(mod_path .. "data/stickers/impounded.lua")() 
NFS.load(mod_path .. "data/stickers/ransomed.lua")() 
NFS.load(mod_path .. "data/stickers/disposable.lua")() 
NFS.load(mod_path .. "data/stickers/niko.lua")() 
NFS.load(mod_path .. "data/stickers/decaying.lua")() 
NFS.load(mod_path .. "data/stickers/ultradebuffed.lua")()
NFS.load(mod_path .. "data/stickers/taw.lua")()   
NFS.load(mod_path .. "data/stickers/claw_mark.lua")() 
NFS.load(mod_path .. "data/stickers/lily_mark.lua")() 
if not (SMODS.Mods["Cryptid"] or {}).can_load then
	NFS.load(mod_path .. "data/stickers/cryptidless_sticker_logic.lua")() 
end


-- STAKES --
NFS.load(mod_path .. "data/stakes/blue_stake_fix.lua")() 
NFS.load(mod_path .. "data/stakes/shitty.lua")() 
NFS.load(mod_path .. "data/stakes/persimmon.lua")() 
if (SMODS.Mods["Buffoonery"] or {}).can_load then
	NFS.load(mod_path .. "data/overrides/buffoonery_compat.lua")() 
end
NFS.load(mod_path .. "data/stakes/stake_card_modifiers.lua")() 
--decks
NFS.load(mod_path .. "data/decks/greed_deck.lua")()
NFS.load(mod_path .. "data/decks/pink_deck.lua")()
NFS.load(mod_path .. "data/decks/mountain_deck.lua")()
NFS.load(mod_path .. "data/decks/tic_tac_toe_deck.lua")()
NFS.load(mod_path .. "data/decks/endless_deck.lua")()
NFS.load(mod_path .. "data/decks/polychrome_deck.lua")()
NFS.load(mod_path .. "data/decks/steel_deck.lua")()
NFS.load(mod_path .. "data/decks/shining_glitter_deck.lua")()

--Enhancements
NFS.load(mod_path .. "data/enhancements/pink_card.lua")()
NFS.load(mod_path .. "data/enhancements/dollar_card.lua")()	
NFS.load(mod_path .. "data/enhancements/timber_card.lua")()	
if (SMODS.Mods["MoreFluff"] or {}).can_load then
	NFS.load(mod_path .. "data/enhancements/green_card.lua")()
	NFS.load(mod_path .. "data/enhancements/bill_card.lua")()
end
if unik_config.unik_legendary_blinds then
	NFS.load(mod_path .. "data/enhancements/namta.lua")()	
end

-- EDITIONS --
NFS.load(mod_path .. "data/editions/shining_glitter.lua")()
NFS.load(mod_path .. "data/editions/steel.lua")()
NFS.load(mod_path .. "data/editions/positive.lua")()
NFS.load(mod_path .. "data/editions/bloated.lua")()
NFS.load(mod_path .. "data/editions/half.lua")()
NFS.load(mod_path .. "data/editions/fuzzy.lua")()
NFS.load(mod_path .. "data/editions/corrupted.lua")()

NFS.load(mod_path .. "data/misc/rescoring_api.lua")()
NFS.load(mod_path .. "data/misc/dynamic_selection_limit.lua")()
NFS.load(mod_path .. "data/misc/extra_soul.lua")()
--seals
NFS.load(mod_path .. "data/seals/copper_seal.lua")()

--Load suit types

UNIK.light_suits = { 'Diamonds', 'Hearts','unik_Noughts' }
UNIK.dark_suits = { 'Spades', 'Clubs','unik_Crosses' }
SMODS.Atlas({
	key = "unik_suits",
	path = "unik_suits.png",
	px = 71,
	py = 95,
})
SMODS.Atlas({
	key = "unik_suits_hc",
	path = "unik_suits_hc.png",
	px = 71,
	py = 95,
})
SMODS.Atlas({
	key = "unik_ranks",
	path = "unik_ranks.png",
	px = 71,
	py = 95,
})
SMODS.Atlas({
	key = "unik_ranks_hc",
	path = "unik_ranks_hc.png",
	px = 71,
	py = 95,
})
SMODS.Atlas({
	key = "unik_suits_ui",
	path = "unik_suits_ui.png",
	px = 18,
	py = 18,
})
SMODS.Atlas({
	key = "unik_suits_ui_hc",
	path = "unik_suits_ui_hc.png",
	px = 18,
	py = 18,
})
SMODS.Atlas({
	key = "unik_nils",
	path = "unik_nils.png",
	px = 71,
	py = 95,
})
SMODS.Atlas({
	key = "unik_nils_hc",
	path = "unik_nils_hc.png",
	px = 71,
	py = 95,
})
NFS.load(mod_path .. "data/suit_shennannigans/noughts.lua")()
NFS.load(mod_path .. "data/suit_shennannigans/crosses.lua")()
NFS.load(mod_path .. "data/suit_shennannigans/enhancement_rank_suit.lua")()
NFS.load(mod_path .. "data/suit_shennannigans/light_dark_suits.lua")()
NFS.load(mod_path .. "data/suit_shennannigans/crossmod_ranks.lua")()
if (SMODS.Mods["Cryptid"] or {}).can_load  then
	NFS.load(mod_path .. "data/overrides/abstract_fix.lua")()
end
if not (SMODS.Mods["Cryptid"] or {}).can_load  then
	
	--planets
	NFS.load(mod_path .. "data/planets/asteroid_belt.lua")()
end
NFS.load(mod_path .. "data/poker_hands/bulwark.lua")()

NFS.load(mod_path .. "data/poker_hands/spectrum_calc.lua")()
NFS.load(mod_path .. "data/poker_hands/biparte.lua")()


UNIK.spectrum_name = 'unik_spectrum'
if PB_UTIL and not PB_UTIL.config.suits_enabled then
	UNIK.spectrum_name = 'paperback_Spectrum'
end
if SpectrumAPI then
	UNIK.spectrum_name = 'spa_Spectrum'
end
if UNIK.can_load_spectrums() then
	if not SpectrumAPI then
		NFS.load(mod_path .. "data/poker_hands/spectrum.lua")()
		NFS.load(mod_path .. "data/poker_hands/straight_spectrum.lua")()
		NFS.load(mod_path .. "data/poker_hands/spectrum_house.lua")()
		NFS.load(mod_path .. "data/poker_hands/spectrum_five.lua")()
	end

	--planets
	NFS.load(mod_path .. "data/planets/quaoar.lua")()
	NFS.load(mod_path .. "data/planets/haumea.lua")()
	NFS.load(mod_path .. "data/planets/sedna.lua")()
	NFS.load(mod_path .. "data/planets/makemake.lua")()
end
if next(SMODS.find_mod("Bunco")) then
	NFS.load(mod_path .. "data/poker_hands/bunco_override.lua")()

end
if next(SMODS.find_mod("SixSuits")) then
	NFS.load(mod_path .. "data/poker_hands/six_suits_override.lua")()
end
if next(SMODS.find_mod("SpectrumFramework")) then
	NFS.load(mod_path .. "data/poker_hands/framework_override.lua")()
end
NFS.load(mod_path .. "data/poker_hands/light_dark_spectrum.lua")()
------------------------
---CONSUMABLES
--------------------------
---
---TAROTS
NFS.load(mod_path .. "data/tarots/crossdresser.lua")()
NFS.load(mod_path .. "data/tarots/oligarch.lua")()
NFS.load(mod_path .. "data/tarots/carpenter.lua")()
NFS.load(mod_path .. "data/tarots/weakness.lua")()
NFS.load(mod_path .. "data/tarots/wheel_of_misfortune.lua")()
--Bunco polymino tarots
if next(SMODS.find_mod("Bunco")) then
	NFS.load(mod_path .. "data/tarots/the_chains.lua")()
	NFS.load(mod_path .. "data/tarots/the_divorce.lua")()
	NFS.load(mod_path .. "data/tarots/the_excommunicated.lua")()
end
--Polyminos
if next(SMODS.find_mod("Bunco")) then
	NFS.load(mod_path .. "data/polyminos/the_double.lua")()
	NFS.load(mod_path .. "data/polyminos/the_triple.lua")()
	NFS.load(mod_path .. "data/polyminos/the_quadruple.lua")()
end

---SPECTRALS
NFS.load(mod_path .. "data/spectrals/foundry.lua")() 
NFS.load(mod_path .. "data/spectrals/sparkle.lua")() 
NFS.load(mod_path .. "data/spectrals/prism.lua")() 
NFS.load(mod_path .. "data/spectrals/bloater.lua")() 
NFS.load(mod_path .. "data/spectrals/turing.lua")() 
NFS.load(mod_path .. "data/spectrals/defend.lua")() 
--NFS.load(mod_path .. "data/spectrals/forever.lua")() 
NFS.load(mod_path .. "data/spectrals/purify.lua")() 
NFS.load(mod_path .. "data/spectrals/necronomicon.lua")() 
NFS.load(mod_path .. "data/spectrals/jinx.lua")() 
NFS.load(mod_path .. "data/spectrals/doppleganger.lua")() 

NFS.load(mod_path .. "data/spectrals/expel.lua")() 
NFS.load(mod_path .. "data/spectrals/ring.lua")() 
NFS.load(mod_path .. "data/spectrals/denial.lua")() 
--
--hidden summits
NFS.load(mod_path .. "data/summits/ebott.lua")() 
NFS.load(mod_path .. "data/summits/celeste.lua")() 

NFS.load(mod_path .. "data/spectrals/unik_gateway.lua")() --rework: destroy 2 leftmost non eternals, create an ancient.

--PLANETS
--NFS.load(mod_path .. "data/overrides/eternal_playing_card.lua")()

--SUMMITS--
NFS.load(mod_path .. "data/summits/bonus_exponentials.lua")() 
NFS.load(mod_path .. "data/summits/bonus_indicator.lua")() 
NFS.load(mod_path .. "data/summits/elbert.lua")() 
NFS.load(mod_path .. "data/summits/kosciuszko.lua")() 
NFS.load(mod_path .. "data/summits/narodnaya.lua")() 
NFS.load(mod_path .. "data/summits/mitchell.lua")() 
NFS.load(mod_path .. "data/summits/charleston.lua")() 
NFS.load(mod_path .. "data/summits/whitney.lua")() 
NFS.load(mod_path .. "data/summits/aconcagua.lua")() 
NFS.load(mod_path .. "data/summits/elbrus.lua")() 
NFS.load(mod_path .. "data/summits/everest.lua")() 
NFS.load(mod_path .. "data/summits/denali.lua")() 


--rotarots
if (SMODS.Mods["MoreFluff"] or {}).can_load then
	NFS.load(mod_path .. "data/tarots/rotated_crossdresser.lua")() 
	NFS.load(mod_path .. "data/tarots/rotated_oligarch.lua")() 
	NFS.load(mod_path .. "data/tarots/rotated_wheel_of_misfortune.lua")() 
end
--L A R T C E P S--
if unik_config.unik_legendary_blinds then
	NFS.load(mod_path .. "data/lartceps/lartcep_spawn_disable.lua")() 
	NFS.load(mod_path .. "data/lartceps/placard.lua")() 
	NFS.load(mod_path .. "data/lartceps/powerdown.lua")() 
	NFS.load(mod_path .. "data/lartceps/brethren_moon.lua")() 
	NFS.load(mod_path .. "data/lartceps/trim.lua")() 
	if (SMODS.Mods["Cryptid"] or {}).can_load then
		NFS.load(mod_path .. "data/lartceps/expiry.lua")() 
	end
	NFS.load(mod_path .. "data/lartceps/extortion.lua")() 

	NFS.load(mod_path .. "data/lartceps/reeducation.lua")() 
	NFS.load(mod_path .. "data/lartceps/garbage.lua")() 
	NFS.load(mod_path .. "data/lartceps/hellspawn.lua")() 
	NFS.load(mod_path .. "data/lartceps/escalation.lua")() 
	NFS.load(mod_path .. "data/lartceps/sauron.lua")() 
	NFS.load(mod_path .. "data/lartceps/doom.lua")() 
	if next(SMODS.find_mod("Bunco")) then
		NFS.load(mod_path .. "data/lartceps/parasite.lua")()
	end
	NFS.load(mod_path .. "data/lartceps/blank_lartceps.lua")() 
end

--Vouchers
NFS.load(mod_path .. "data/vouchers/spectral_merchant.lua")() 
NFS.load(mod_path .. "data/vouchers/spectral_tycoon.lua")() 
-- NFS.load(mod_path .. "data/vouchers/summit_merchant.lua")() //turns out this becomes broken. likely have them only spawn in a dedicated deck.
-- NFS.load(mod_path .. "data/vouchers/summit_tycoon.lua")() 
if (SMODS.Mods["Cryptid"] or {}).can_load  then
	NFS.load(mod_path .. "data/vouchers/spectral_acclimator.lua")() 
end

--Color cards
if (SMODS.Mods["MoreFluff"] or {}).can_load then
	NFS.load(mod_path .. "data/colours/spectral_blue.lua")()
	if (SMODS.Mods["paperback"] or {}).can_load then
		NFS.load(mod_path .. "data/colours/lavender.lua")()
	end
	--NFS.load(mod_path .. "data/colours/stone_grey.lua")()
	NFS.load(mod_path .. "data/colours/verdant_green.lua")()
end


--boosters
--TODO: Replace "cube pack" with "UNIK's pack" in the next update, basically an icon pack of sorts
NFS.load(mod_path .. "data/boosters/summit_pack.lua")()
NFS.load(mod_path .. "data/boosters/character_pack.lua")()
NFS.load(mod_path .. "data/boosters/lartceps_bundle.lua")()
NFS.load(mod_path .. "data/boosters/egg_pack.lua")()

--tags


NFS.load(mod_path .. "data/tags/shining_glitter_tag.lua")()
NFS.load(mod_path .. "data/tags/steel_tag.lua")()
NFS.load(mod_path .. "data/tags/mountain.lua")()
NFS.load(mod_path .. "data/tags/demon_tag.lua")()
NFS.load(mod_path .. "data/boosters/devil_pack.lua")()
NFS.load(mod_path .. "data/tags/vessel_tag.lua")()
NFS.load(mod_path .. "data/tags/handcuffs_tag.lua")()
NFS.load(mod_path .. "data/tags/positive.lua")()
NFS.load(mod_path .. "data/tags/bloated.lua")()
NFS.load(mod_path .. "data/tags/half.lua")()
NFS.load(mod_path .. "data/tags/fuzzy.lua")()
NFS.load(mod_path .. "data/tags/corrupted.lua")()
NFS.load(mod_path .. "data/tags/disposable.lua")()
NFS.load(mod_path .. "data/tags/triggering.lua")()
NFS.load(mod_path .. "data/tags/limited_edition.lua")()
--manacle tag: -1 hand size

--BLINDS--
NFS.load(mod_path .. "data/bossBlinds/vice_check.lua")()
NFS.load(mod_path .. "data/hooks/blindHooks.lua")() 
NFS.load(mod_path .. "data/bossBlinds/bigger_blind.lua")()
NFS.load(mod_path .. "data/bossBlinds/poppy.lua")() 
NFS.load(mod_path .. "data/misc/death_quote_functions.lua")()

NFS.load(mod_path .. "data/bossBlinds/collapse.lua")()
NFS.load(mod_path .. "data/bossBlinds/the_approval.lua")() 
NFS.load(mod_path .. "data/bossBlinds/the_fill.lua")() 
NFS.load(mod_path .. "data/bossBlinds/vice.lua")()
NFS.load(mod_path .. "data/bossBlinds/sync_catalyst_fail.lua")()
NFS.load(mod_path .. "data/bossBlinds/artisan_builds.lua")()
NFS.load(mod_path .. "data/bossBlinds/cookie.lua")()
NFS.load(mod_path .. "data/bossBlinds/xchips_hater.lua")()
NFS.load(mod_path .. "data/bossBlinds/magician.lua")()
NFS.load(mod_path .. "data/bossBlinds/gun.lua")()
NFS.load(mod_path .. "data/bossBlinds/smile.lua")()
NFS.load(mod_path .. "data/bossBlinds/bloon.lua")()
NFS.load(mod_path .. "data/bossBlinds/halved.lua")()
NFS.load(mod_path .. "data/bossBlinds/fuzzy.lua")()
NFS.load(mod_path .. "data/bossBlinds/darkness.lua")() --Unless i rework edition effect, crossmod?
NFS.load(mod_path .. "data/bossBlinds/ravine.lua")()
NFS.load(mod_path .. "data/bossBlinds/crater.lua")()
NFS.load(mod_path .. "data/bossBlinds/abyss.lua")()
NFS.load(mod_path .. "data/bossBlinds/wart.lua")()
NFS.load(mod_path .. "data/bossBlinds/junction.lua")()
NFS.load(mod_path .. "data/bossBlinds/horde.lua")()
if (SMODS.Mods["Cryptid"] or {}).can_load  then
	NFS.load(mod_path .. "data/bossBlinds/cryptid/joyless.lua")() --Cryptid crossmod
end

--The lily: Destroy all cards played after scoring
--The Garbage: Add random debuffed niko cards equal to 20% of total cards in deck
NFS.load(mod_path .. "data/bossBlinds/boring_blank.lua")()
NFS.load(mod_path .. "data/bossBlinds/purple_pentagram.lua")()
NFS.load(mod_path .. "data/bossBlinds/puce_portal.lua")()
NFS.load(mod_path .. "data/bossBlinds/indigo_icbm.lua")() 
NFS.load(mod_path .. "data/bossBlinds/maroon_magnet.lua")()
NFS.load(mod_path .. "data/bossBlinds/raspberry_racket.lua")()
NFS.load(mod_path .. "data/bossBlinds/batman.lua")()
NFS.load(mod_path .. "data/bossBlinds/persimmon_placard.lua")()
NFS.load(mod_path .. "data/bossBlinds/viridian_valve.lua")()
NFS.load(mod_path .. "data/bossBlinds/bronze_bug.lua")()
NFS.load(mod_path .. "data/bossBlinds/red_runner.lua")()
NFS.load(mod_path .. "data/bossBlinds/jaundice_jack.lua")()
NFS.load(mod_path .. "data/bossBlinds/septic_seance.lua")()
NFS.load(mod_path .. "data/bossBlinds/eternal_egg.lua")()
NFS.load(mod_path .. "data/bossBlinds/hate_ball.lua")()
NFS.load(mod_path .. "data/bossBlinds/foul_flowerpot.lua")()
NFS.load(mod_path .. "data/bossBlinds/shitty_superposition.lua")()
NFS.load(mod_path .. "data/bossBlinds/salmon_steps.lua")()
NFS.load(mod_path .. "data/bossBlinds/burgundy_brain.lua")()
NFS.load(mod_path .. "data/bossBlinds/emerald_escalator.lua")()
NFS.load(mod_path .. "data/bossBlinds/green_goalpost.lua")()
NFS.load(mod_path .. "data/bossBlinds/video_poker.lua")()

--blind editions
if (SMODS.Mods['ble'] or {}).can_load or SMODS.BlindEdition then
	NFS.load(mod_path .. "data/blindeditions/steel.lua")()
	NFS.load(mod_path .. "data/blindeditions/bloated.lua")()
	NFS.load(mod_path .. "data/blindeditions/half.lua")()
	NFS.load(mod_path .. "data/blindeditions/positive.lua")()
	NFS.load(mod_path .. "data/blindeditions/shining_glitter.lua")()
end

if unik_config.unik_legendary_blinds then
	NFS.load(mod_path .. "data/bossBlinds/epic_legendary_check.lua")()
	NFS.load(mod_path .. "data/bossBlinds/epic_box.lua")()
	NFS.load(mod_path .. "data/bossBlinds/epic_shackle.lua")()
	NFS.load(mod_path .. "data/bossBlinds/epic_decision.lua")()
	NFS.load(mod_path .. "data/bossBlinds/epic_nostalgic_pillar_flint.lua")()
	NFS.load(mod_path .. "data/bossBlinds/epic_collapse.lua")()
	NFS.load(mod_path .. "data/bossBlinds/epic_artisan.lua")()
	NFS.load(mod_path .. "data/bossBlinds/epic_cookie.lua")()
	NFS.load(mod_path .. "data/bossBlinds/epic_vice.lua")()
	if (SMODS.Mods["Cryptid"] or {}).can_load  then
		NFS.load(mod_path .. "data/bossBlinds/cryptid/epic_jollyless.lua")()
	end
	NFS.load(mod_path .. "data/bossBlinds/epic_sink.lua")() --hold for now until a more interesting effect is in place
	NFS.load(mod_path .. "data/bossBlinds/epic_sand.lua")()
	NFS.load(mod_path .. "data/bossBlinds/epic_miser.lua")()
	NFS.load(mod_path .. "data/bossBlinds/epic_claw.lua")()
	NFS.load(mod_path .. "data/bossBlinds/epic_reed.lua")()
	NFS.load(mod_path .. "data/bossBlinds/epic_bellows.lua")()
	NFS.load(mod_path .. "data/bossBlinds/epic_confrontation.lua")()
	NFS.load(mod_path .. "data/bossBlinds/epic_height.lua")()
	NFS.load(mod_path .. "data/bossBlinds/epic_entanglement.lua")()
	NFS.load(mod_path .. "data/bossBlinds/epic_straightforwardness.lua")()
	NFS.load(mod_path .. "data/bossBlinds/epic_whole.lua")()
	NFS.load(mod_path .. "data/bossBlinds/epic_toxin.lua")()
	NFS.load(mod_path .. "data/bossBlinds/epic_bird.lua")()
	NFS.load(mod_path .. "data/bossBlinds/epic_neck.lua")()
	NFS.load(mod_path .. "data/bossBlinds/epic_steed.lua")()
	NFS.load(mod_path .. "data/bossBlinds/epic_xenomorph_queen.lua")()
	--Blinds below require talisman due to exponential requirements
	if UNIK.has_talisman() then
		NFS.load(mod_path .. "data/bossBlinds/legendary_vessel.lua")() --panopicon. thats it
	end
	NFS.load(mod_path .. "data/bossBlinds/legendary_magnet.lua")()
	NFS.load(mod_path .. "data/bossBlinds/legendary_nuke.lua")()
	if UNIK.has_talisman() then
		NFS.load(mod_path .. "data/bossBlinds/legendary_sword.lua")() --good high card score thats it.
	end
	NFS.load(mod_path .. "data/bossBlinds/legendary_tornado.lua")()
	if UNIK.has_talisman() then
		NFS.load(mod_path .. "data/bossBlinds/legendary_chamber.lua")() --dont have too much rarities, have good amount of hands, blueprint(s) 
	end
	NFS.load(mod_path .. "data/bossBlinds/legendary_crown.lua")() --same as above, but dont have too much hands, maybe have higher ranked cards or planets on hand
end

----------------------------------------
---JONKLERS
----------------------------------------
NFS.load(mod_path .. "data/misc/character_pool.lua")()
--Common
NFS.load(mod_path .. "data/jokers/unik/common/lucky_seven.lua")()
NFS.load(mod_path .. "data/jokers/unik/common/GT710.lua")()
NFS.load(mod_path .. "data/jokers/unik/common/golden_glove.lua")()
NFS.load(mod_path .. "data/jokers/unik/common/instant_gratification.lua")()
NFS.load(mod_path .. "data/jokers/unik/common/1_5_joker.lua")() 
NFS.load(mod_path .. "data/jokers/unik/common/landfill.lua")() 
NFS.load(mod_path .. "data/jokers/unik/common/noon.lua")()
-- NFS.load(mod_path .. "data/jokers/unik/common/shitty_joker.lua")()
NFS.load(mod_path .. "data/jokers/unik/common/skipping_stones.lua")()
NFS.load(mod_path .. "data/jokers/unik/common/yes_nothing.lua")()
NFS.load(mod_path .. "data/jokers/unik/common/welfare_payment.lua")()
NFS.load(mod_path .. "data/jokers/unik/common/tape_seven.lua")()

NFS.load(mod_path .. "data/jokers/unik/common/blue_screen_of_death.lua")()
NFS.load(mod_path .. "data/jokers/unik/common/black_screen_of_death.lua")()
NFS.load(mod_path .. "data/jokers/unik/common/red_screen_of_death.lua")()
NFS.load(mod_path .. "data/jokers/unik/common/yellow_screen_of_death.lua")()

NFS.load(mod_path .. "data/jokers/unik/common/up_n_go.lua")()
NFS.load(mod_path .. "data/jokers/unik/common/geofruit.lua")()
NFS.load(mod_path .. "data/jokers/unik/common/violent_joker.lua")()
NFS.load(mod_path .. "data/jokers/unik/common/traitorous_joker.lua")()

if (not PB_UTIL or ( PB_UTIL and not PB_UTIL.config.suits_enabled)) and not next(SMODS.find_mod("Bunco")) then
	NFS.load(mod_path .. "data/jokers/unik/poker_hands/zealous_joker.lua")()
	NFS.load(mod_path .. "data/jokers/unik/poker_hands/lurid_joker.lua")()
end

NFS.load(mod_path .. "data/jokers/unik/common/green_screen_of_death.lua")()
NFS.load(mod_path .. "data/jokers/unik/common/pink_screen_of_death.lua")()

NFS.load(mod_path .. "data/jokers/unik/common/double_container.lua")() --Uncommon when morefluff installed

--Uncommon
NFS.load(mod_path .. "data/jokers/unik/uncommon/no_standing_zone.lua")()
NFS.load(mod_path .. "data/jokers/unik/uncommon/riif_roof.lua")()
NFS.load(mod_path .. "data/jokers/unik/uncommon/tax_haven.lua")()
NFS.load(mod_path .. "data/jokers/unik/uncommon/cube_joker.lua")() 
NFS.load(mod_path .. "data/jokers/unik/uncommon/vessel_kiln.lua")()
NFS.load(mod_path .. "data/jokers/unik/uncommon/borg_cube.lua")()
NFS.load(mod_path .. "data/jokers/unik/uncommon/recycler.lua")()
NFS.load(mod_path .. "data/jokers/unik/uncommon/soul_fragment.lua")()
NFS.load(mod_path .. "data/jokers/unik/uncommon/fat_joker.lua")()
NFS.load(mod_path .. "data/jokers/unik/uncommon/joker_dollar.lua")()	
NFS.load(mod_path .. "data/jokers/unik/uncommon/lockpick.lua")()
NFS.load(mod_path .. "data/jokers/unik/uncommon/pavement_joker.lua")() 
NFS.load(mod_path .. "data/jokers/unik/uncommon/cobblestone.lua")()
NFS.load(mod_path .. "data/jokers/unik/uncommon/boulder_colorado.lua")()
NFS.load(mod_path .. "data/jokers/unik/uncommon/chipzel.lua")()
NFS.load(mod_path .. "data/jokers/unik/uncommon/euclid.lua")()
NFS.load(mod_path .. "data/jokers/unik/uncommon/uniku.lua")() 
NFS.load(mod_path .. "data/jokers/unik/uncommon/D16.lua")() 
NFS.load(mod_path .. "data/jokers/unik/uncommon/rainbow_river.lua")() 
NFS.load(mod_path .. "data/jokers/unik/uncommon/stamp_spam.lua")()
-- NFS.load(mod_path .. "data/jokers/unik/uncommon/perk_lottery.lua")() 
NFS.load(mod_path .. "data/jokers/unik/uncommon/malicious_face.lua")()
NFS.load(mod_path .. "data/jokers/unik/uncommon/antivirus.lua")() 
NFS.load(mod_path .. "data/jokers/unik/uncommon/energy_compressor.lua")() 
NFS.load(mod_path .. "data/jokers/unik/uncommon/better_riffin.lua")()
NFS.load(mod_path .. "data/jokers/unik/uncommon/base_camp.lua")()  
NFS.load(mod_path .. "data/jokers/unik/uncommon/twin_peaks.lua")()
NFS.load(mod_path .. "data/jokers/unik/uncommon/road_sign.lua")()
NFS.load(mod_path .. "data/jokers/unik/uncommon/shovelware.lua")() 
NFS.load(mod_path .. "data/jokers/unik/uncommon/go_back_to_the_club.lua")() 
NFS.load(mod_path .. "data/jokers/unik/uncommon/hexahedron.lua")() 
NFS.load(mod_path .. "data/jokers/unik/uncommon/no_mercy.lua")() 
NFS.load(mod_path .. "data/jokers/unik/uncommon/multesers.lua")()
NFS.load(mod_path .. "data/jokers/unik/uncommon/brownie.lua")()
NFS.load(mod_path .. "data/jokers/unik/uncommon/mountain_dew.lua")() 
NFS.load(mod_path .. "data/jokers/unik/uncommon/pink_chocolate.lua")()
NFS.load(mod_path .. "data/jokers/unik/uncommon/preservatives.lua")()  
NFS.load(mod_path .. "data/jokers/unik/uncommon/pink salt.lua")()
NFS.load(mod_path .. "data/jokers/unik/uncommon/aquamarine.lua")() --deserves to be uncommon due to probability + consistency with the minerals
NFS.load(mod_path .. "data/jokers/unik/uncommon/pink_guard.lua")()
NFS.load(mod_path .. "data/jokers/unik/uncommon/railroad_crossing.lua")() --demoted to uncommon due to severe debuffing conditions, requirement for crosses AND that aquamarine is uncommon.

--Rare

NFS.load(mod_path .. "data/jokers/unik/rare/711.lua")()
NFS.load(mod_path .. "data/jokers/unik/rare/minimized.lua")()
NFS.load(mod_path .. "data/jokers/unik/rare/copycat.lua")()
NFS.load(mod_path .. "data/jokers/unik/rare/invisible_card.lua")()
NFS.load(mod_path .. "data/jokers/unik/rare/ghost_trap.lua")() 
NFS.load(mod_path .. "data/jokers/unik/rare/a_taste_of_power.lua")() 
NFS.load(mod_path .. "data/jokers/unik/rare/riff_rare.lua")() 
NFS.load(mod_path .. "data/jokers/unik/rare/clone_man.lua")()
NFS.load(mod_path .. "data/jokers/unik/rare/epic_blind_sauce.lua")()
NFS.load(mod_path .. "data/jokers/unik/rare/foundation.lua")()
NFS.load(mod_path .. "data/jokers/unik/rare/EARTHMOVER.lua")() 
NFS.load(mod_path .. "data/jokers/unik/rare/last_tile.lua")()
NFS.load(mod_path .. "data/jokers/unik/rare/ghost_joker.lua")() 
NFS.load(mod_path .. "data/jokers/unik/rare/compounding_interest.lua")()
NFS.load(mod_path .. "data/jokers/unik/rare/lone_despot.lua")() 
NFS.load(mod_path .. "data/jokers/unik/rare/beaver.lua")() --deserves to be rare, similar to how baron is rare, and also safe xlog mult
NFS.load(mod_path .. "data/jokers/unik/rare/tic_tac.lua")()
NFS.load(mod_path .. "data/jokers/unik/rare/double_up.lua")()
NFS.load(mod_path .. "data/jokers/unik/rare/coupon_codes.lua")()
NFS.load(mod_path .. "data/jokers/unik/rare/antijoker.lua")()
NFS.load(mod_path .. "data/jokers/unik/rare/hall_of_mirrors.lua")() --deserves to be rare due to compounding effect of repeated xmult despite glass cards inherent fragility
NFS.load(mod_path .. "data/jokers/unik/rare/red_circle_of_death.lua")()
--NFS.load(mod_path .. "data/jokers/unik/rare/electroplating.lua")() --NOT released until v0.8, will only be here for the purpose of testing perma rescoring

if (not PB_UTIL or ( PB_UTIL and not PB_UTIL.config.suits_enabled)) and not next(SMODS.find_mod("Bunco")) then
	NFS.load(mod_path .. "data/jokers/unik/poker_hands/the_dynasty.lua")()
end
NFS.load(mod_path .. "data/jokers/unik/legendary/megatron.lua")() 
NFS.load(mod_path .. "data/jokers/unik/legendary/ALICE.lua")()
--Rare (characters)
NFS.load(mod_path .. "data/jokers/unik/rare/catto_boi.lua")()
NFS.load(mod_path .. "data/jokers/unik/rare/reggie.lua")() --deserves to be rare, cause compounding xlog chips
NFS.load(mod_path .. "data/jokers/unik/rare/poppy.lua")()
NFS.load(mod_path .. "data/jokers/unik/rare/goob.lua")()
NFS.load(mod_path .. "data/jokers/unik/rare/kouign_amann_cookie.lua")()
NFS.load(mod_path .. "data/jokers/unik/rare/pibby.lua")() 
NFS.load(mod_path .. "data/jokers/unik/rare/lily_sprunki.lua")()
NFS.load(mod_path .. "data/jokers/unik/rare/blossom.lua")()
NFS.load(mod_path .. "data/jokers/unik/rare/chelsea_ramirez.lua")()
NFS.load(mod_path .. "data/jokers/unik/rare/maya_ramirez.lua")()
NFS.load(mod_path .. "data/jokers/unik/rare/yokana_ramirez.lua")() 
--BUN BUN (note add bunny = true for bunny mod crossmod; he is a bunny after all)

--Ancient
NFS.load(mod_path .. "data/jokers/unik/ancient/niko.lua")()
NFS.load(mod_path .. "data/jokers/unik/ancient/sundae_cookie.lua")()
NFS.load(mod_path .. "data/jokers/unik/ancient/white_lily_cookie.lua")()
NFS.load(mod_path .. "data/jokers/unik/ancient/moonlight_cookie.lua")()
NFS.load(mod_path .. "data/jokers/unik/ancient/unik.lua")() 


---------------
---CROSSMOD (non cursed) JONKLERS
---------------
if next(SMODS.find_mod("Bunco")) then
	-- NFS.load(mod_path .. "data/jokers/bunco/neon_rainbows.lua")()
	-- NFS.load(mod_path .. "data/jokers/bunco/king_minos.lua")()
end
if (SMODS.Mods["paperback"] or {}).can_load then
	NFS.load(mod_path .. "data/jokers/paperback/binary_asteroid.lua")()
	NFS.load(mod_path .. "data/jokers/paperback/crosses/nem_nuong.lua")() 
	NFS.load(mod_path .. "data/jokers/paperback/crosses/meaty_stick.lua")() 
	NFS.load(mod_path .. "data/jokers/paperback/noughts/bo_la_lot.lua")() 
	NFS.load(mod_path .. "data/jokers/paperback/noughts/charred_stick.lua")() 
	NFS.load(mod_path .. "data/jokers/paperback/crosses/flowerbeds.lua")() 
	NFS.load(mod_path .. "data/jokers/paperback/noughts/greenfield.lua")() 
	NFS.load(mod_path .. "data/jokers/paperback/crosses/cosmopolitan.lua")() 
	NFS.load(mod_path .. "data/jokers/paperback/noughts/midori_sour.lua")() 
	
	NFS.load(mod_path .. "data/jokers/paperback/weetomancer.lua")() 

	
end
if (SMODS.Mods["Cryptid"] or {}).can_load  then
	NFS.load(mod_path .. "data/jokers/cryptid/scratch.lua")()
	NFS.load(mod_path .. "data/jokers/cryptid/hacker.lua")()
	NFS.load(mod_path .. "data/jokers/cryptid/epic_riffin.lua")() 
end

if next(SMODS.find_mod("GrabBag")) then
	NFS.load(mod_path .. "data/jokers/grab_bag/poppy.lua")() 
	NFS.load(mod_path .. "data/jokers/grab_bag/collapse.lua")() 
	NFS.load(mod_path .. "data/jokers/grab_bag/artesian.lua")() 
	if (SMODS.Mods["Cryptid"] or {}).can_load   then
		NFS.load(mod_path .. "data/jokers/grab_bag/jollyless.lua")() 
	end
	NFS.load(mod_path .. "data/jokers/grab_bag/bloon.lua")() 
	NFS.load(mod_path .. "data/jokers/grab_bag/smiley.lua")() 
	NFS.load(mod_path .. "data/jokers/grab_bag/halved.lua")() 
	NFS.load(mod_path .. "data/jokers/grab_bag/fuzzy.lua")() 
end
local mainmenuref2 = Game.main_menu
Game.main_menu = function(change_context)
	if next(SMODS.find_mod("finity")) then
		local bossblinds = {
			["bl_unik_fuck_eternal_egg"] = {"j_unik_eternal_egg","Eternal Egg"},
		}
		for k, v in pairs(bossblinds) do
			FinisherBossBlindStringMap[k] = v
		end
	end
	if unik_config.unik_legendary_blinds then
  	if next(SMODS.find_mod("finity")) then
		local legendarybossblinds = {
		["bl_unik_legendary_crown"] = {"j_unik_legendary_crown","Korruptionkruunu"},
		}
		for k, v in pairs(legendarybossblinds) do
			FinisherBossBlindStringMap[k] = v
		end
	end


  end
  local ret = mainmenuref2(change_context)
  return ret
end

--Finity Jokers
if next(SMODS.find_mod("finity")) then

	NFS.load(mod_path .. "data/jokers/finity/eternal_egg.lua")() 
	if unik_config.unik_legendary_blinds then
		if (SMODS.Mods["Cryptid"] or {}).can_load then
			Cryptid.pointerblistifytype("rarity", "unik_legendary_blind_finity")
		end
		SMODS.Rarity({
			key = "unik_legendary_blind_finity",
			loc_txt = {},
			badge_colour = G.C.UNIK_RGB,
		})
		NFS.load(mod_path .. "data/jokers/finity/legendary_crown.lua")() 
	
	end
end

---------------
---CURSED JONKLERS
---------------
---
---
---
---
-- New gen cursed jokers: Detriments
NFS.load(mod_path .. "data/detrimentals/setup.lua")()
SMODS.Atlas {
	key = "unik_detriments",
	path = "unik_detriments.png",
	px = 47,
	py = 63,
}

SMODS.UndiscoveredSprite({
	key = "Detriment",
	atlas = "unik_detriments",
	path = "unik_detriments.png",
	pos = { x = 0, y = 2 },
	px = 47,
	py = 63,
	no_overlay = true,
})

NFS.load(mod_path .. "data/boosters/baneful_pack.lua")()
--MILD
NFS.load(mod_path .. "data/detrimentals/subpar/poop.lua")()
NFS.load(mod_path .. "data/detrimentals/subpar/breathalyzer.lua")()
NFS.load(mod_path .. "data/detrimentals/subpar/inflation.lua")()
NFS.load(mod_path .. "data/detrimentals/subpar/broken_hourglass.lua")()
NFS.load(mod_path .. "data/detrimentals/subpar/dingo_fence.lua")()
NFS.load(mod_path .. "data/detrimentals/subpar/office_drone.lua")()
NFS.load(mod_path .. "data/detrimentals/subpar/blind_booster.lua")()
NFS.load(mod_path .. "data/detrimentals/subpar/flock_camera.lua")()
NFS.load(mod_path .. "data/detrimentals/subpar/straightjacket.lua")()
NFS.load(mod_path .. "data/detrimentals/subpar/emphoso.lua")()
NFS.load(mod_path .. "data/detrimentals/subpar/abstraction.lua")()
NFS.load(mod_path .. "data/detrimentals/subpar/meteor_storm.lua")()

--SIGNIFICANT
NFS.load(mod_path .. "data/detrimentals/significant/impound_notice.lua")()
NFS.load(mod_path .. "data/detrimentals/significant/autocannibalism.lua")()
NFS.load(mod_path .. "data/detrimentals/significant/giant_douche.lua")()
NFS.load(mod_path .. "data/detrimentals/significant/turd_sandwich.lua")()
NFS.load(mod_path .. "data/detrimentals/significant/middle_finger.lua")()
NFS.load(mod_path .. "data/detrimentals/significant/broken_scale.lua")()
NFS.load(mod_path .. "data/detrimentals/significant/monster_spawner.lua")()
NFS.load(mod_path .. "data/detrimentals/significant/border_wall.lua")()
NFS.load(mod_path .. "data/detrimentals/significant/hook_n_discard.lua")()
NFS.load(mod_path .. "data/detrimentals/significant/robert.lua")()
NFS.load(mod_path .. "data/detrimentals/significant/handcuffs.lua")()
NFS.load(mod_path .. "data/detrimentals/significant/decaying_tooth.lua")()
--SEVERE
NFS.load(mod_path .. "data/detrimentals/severe/happiness_is_mandatory.lua")()
NFS.load(mod_path .. "data/detrimentals/severe/dismemberment.lua")()
NFS.load(mod_path .. "data/detrimentals/severe/perishable_in_a_bottle.lua")()
NFS.load(mod_path .. "data/detrimentals/severe/ransomware.lua")()
NFS.load(mod_path .. "data/detrimentals/severe/incinerator.lua")()
NFS.load(mod_path .. "data/detrimentals/severe/wildfire.lua")()

--OUTDATED: Detrimental Jokers
-- NFS.load(mod_path .. "data/jokers/unik/detrimental/happiness.lua")()
-- NFS.load(mod_path .. "data/jokers/unik/detrimental/autocannibalism.lua")()
-- NFS.load(mod_path .. "data/jokers/unik/detrimental/impounded.lua")() 
-- NFS.load(mod_path .. "data/jokers/unik/detrimental/monster_spawner.lua")() 
-- NFS.load(mod_path .. "data/jokers/unik/detrimental/broken_scale.lua")()
-- NFS.load(mod_path .. "data/jokers/unik/detrimental/xchips_hater.lua")() --noimage
if (SMODS.Mods["Cryptid"] or {}).can_load  then
	NFS.load(mod_path .. "data/jokers/cryptid/rancid_smoothie.lua")()
	NFS.load(mod_path .. "data/jokers/cryptid/nostalgic_astral_in_a_bottle.lua")() --noimage
end

--Blind based detrimental/cursed
-- NFS.load(mod_path .. "data/jokers/unik/detrimental/the_plant.lua")() 
-- NFS.load(mod_path .. "data/jokers/unik/detrimental/caveman_club.lua")()
-- NFS.load(mod_path .. "data/jokers/unik/detrimental/broken_window.lua")()
-- NFS.load(mod_path .. "data/jokers/unik/detrimental/goading_joker.lua")() 
-- NFS.load(mod_path .. "data/jokers/unik/detrimental/headless_joker.lua")()
-- NFS.load(mod_path .. "data/jokers/unik/detrimental/handcuffs.lua")() 
-- NFS.load(mod_path .. "data/jokers/unik/detrimental/border_wall.lua")()
-- NFS.load(mod_path .. "data/jokers/unik/detrimental/hook_n_discard.lua")() 
-- NFS.load(mod_path .. "data/jokers/unik/detrimental/broken_arm.lua")() 
-- NFS.load(mod_path .. "data/jokers/unik/detrimental/decaying_tooth.lua")() --noimage
-- NFS.load(mod_path .. "data/jokers/unik/detrimental/robert.lua")() --noimage
-- NFS.load(mod_path .. "data/jokers/unik/detrimental/vampiric_hammer.lua")()
--- 
NFS.load(mod_path .. "data/overrides/autocannibal_jokers.lua")() 
NFS.load(mod_path .. "data/overrides/crossmod.lua")() 
NFS.load(mod_path .. "data/overrides/last_hand.lua")() 
if next(SMODS.find_mod("Bunco")) then
	NFS.load(mod_path .. "data/overrides/copper_fix.lua")()
	NFS.load(mod_path .. "data/overrides/polyminos_rework.lua")() 
end


--Challenges gone until I fix them to work with new API 
NFS.load(mod_path .. "data/challenges/common_muck.lua")()
 NFS.load(mod_path .. "data/challenges/singleton.lua")()
  NFS.load(mod_path .. "data/challenges/the_rot.lua")()
  NFS.load(mod_path .. "data/challenges/centrelink.lua")()
  NFS.load(mod_path .. "data/challenges/riff_riff.lua")()
  NFS.load(mod_path .. "data/challenges/catto_boi_adventures.lua")()
--  NFS.load(mod_path .. "data/challenges/rich_get_richer_2.lua")()
NFS.load(mod_path .. "data/challenges/video_poker_1.lua")()
NFS.load(mod_path .. "data/challenges/video_poker_2.lua")()
NFS.load(mod_path .. "data/challenges/finger_trigger_1.lua")()
if next(SMODS.find_mod("Bunco")) then
	NFS.load(mod_path .. "data/challenges/finger_trigger_2.lua")()
end
if unik_config.unik_legendary_blinds then
	NFS.load(mod_path .. "data/challenges/cookie_clicker.lua")()
	NFS.load(mod_path .. "data/challenges/cookie_clicker_2.lua")()
end
-- NFS.load(mod_path .. "data/challenges/rng_2.lua")()

-- achievements
-- NFS.load(mod_path .. "data/achievements/epic_fail.lua")()
-- NFS.load(mod_path .. "data/achievements/stupid_summoning.lua")()
NFS.load(mod_path .. "data/achievements/bloodbath.lua")()
-- NFS.load(mod_path .. "data/achievements/moonlight_deathstar.lua")()
if unik_config.unik_legendary_blinds then
	NFS.load(mod_path .. "data/achievements/abyss.lua")()
end

NFS.load(mod_path .. "data/overrides/blind_spawn.lua")()


-- joker buffs
NFS.load(mod_path .. "data/overrides/wild_buff.lua")()	
NFS.load(mod_path .. "data/overrides/drunkard_merry_andy_buff.lua")()	
NFS.load(mod_path .. "data/overrides/mr_bones_ui.lua")()	
NFS.load(mod_path .. "data/overrides/matador.lua")()	
NFS.load(mod_path .. "data/overrides/black_hole_observatory.lua")()	
NFS.load(mod_path .. "data/overrides/blind_fixes.lua")()	

NFS.load(mod_path .. "data/overrides/enhancement_destroy_fx.lua")()	
NFS.load(mod_path .. "data/overrides/values_changes.lua")()	


--UI
NFS.load(mod_path .. "data/ui/overshoot.lua")()
NFS.load(mod_path .. "data/ui/overshoot_part2.lua")()
NFS.load(mod_path .. "data/ui/banished_items.lua")()
NFS.load(mod_path .. "data/ui/blind_exponent.lua")()
if AKYRS then
	NFS.load(mod_path .. "data/ui/aiko_icons.lua")()
end
if unik_config.unik_custom_menu then
	NFS.load(mod_path .. "data/menu.lua")()
end

--blindside:

SMODS.Atlas({ 
    key = "unik_blindside_epic_blinds", 
    atlas_table = "ANIMATION_ATLAS", 
    path = "unik_blindside_epic_blinds.png", 
    px = 71, 
    py = 95, 
frames = 3 })

SMODS.Atlas({ 
    key = "unik_blindside_legendary_blinds", 
    atlas_table = "ANIMATION_ATLAS", 
    path = "unik_blindside_legendary_blinds.png", 
    px = 71, 
    py = 95, 
frames = 3 })

if next(SMODS.find_mod("Blindside")) then
	BLINDSIDE.add_crossmod_rarity({
		key = 'unik_ancient',
		background_colour = G.C.UNIK_ANCIENT,
		text_colour = G.C.WHITE,
		text = 'k_unik_ancient',
		spawn_rate = function(self)
			---print("ancientnospawn")
			return 0
		end,
		default_blind_key = 'm_unik_blindside_epic_wall'
	})
	BLINDSIDE.add_crossmod_rarity({
		key = 'unik_exotic',
		background_colour = G.C.UNIK_EXOTIC,
		text_colour = G.C.WHITE,
		text = 'k_unik_exotic',
		spawn_rate = function(self)
			---print("ancientnospawn")
			return 0
		end,
		default_blind_key = 'm_unik_blindside_legendary_golden_crown'
	})
	BLINDSIDE.add_crossmod_rarity({
		key = 'unik_exquisite',
		background_colour = G.C.UNIK_EXQUISITE,
		text_colour = G.C.WHITE,
		text = 'k_unik_exquisite',
		spawn_rate = function(self)
			--print("exoticnospawn")
			return 0.004
		end,
		default_blind_key = 'm_unik_blindside_tracer',
	})
	NFS.load(mod_path .. "data/stickers/impounded_blindside.lua")() 
	NFS.load(mod_path .. "data/blindside/jokers/ancient/ancient_exotic_spawn.lua")()
	NFS.load(mod_path .. "data/blindside/fixes.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/taunt_sprites.lua")()	
	NFS.load(mod_path .. "data/blindside/trims/square_trims.lua")()
	
	--BLINDS
	NFS.load(mod_path .. "data/blindside/blinds/simple/collapse.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/simple/artesian.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/simple/the_gun.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/simple/the_bloon.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/simple/smiley.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/simple/pinned.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/simple/halved.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/simple/approval.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/simple/fill.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/simple/chromatic.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/simple/hurdle.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/simple/sharp.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/simple/the_cliff.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/simple/the_stop.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/simple/copper.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/simple/tree.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/simple/peak.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/simple/trade.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/simple/hunter.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/simple/riff.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/simple/pickaxe.lua")()	

	NFS.load(mod_path .. "data/blindside/blinds/premium/prince.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/premium/vice.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/premium/wrench.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/premium/shine.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/premium/catalyst.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/premium/nought.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/premium/cross.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/premium/shield.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/premium/napkin.lua")()	
	
	NFS.load(mod_path .. "data/blindside/blinds/premium/scrum.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/premium/upgrade.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/premium/onion.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/premium/prison.lua")()	

	NFS.load(mod_path .. "data/blindside/blinds/premium/catterfly.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/premium/kitsune.lua")()	

	NFS.load(mod_path .. "data/blindside/blinds/premium/cat.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/premium/blossom.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/premium/bubbles.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/premium/evergreen.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/premium/descending.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/premium/the_fail.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/premium/watermelon.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/premium/bat.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/premium/lamppost.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/premium/patina.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/premium/hater.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/premium/fizzy.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/premium/bliss.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/premium/zu.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/premium/decepticon.lua")()	

	NFS.load(mod_path .. "data/blindside/blinds/exquisite/tracer.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/exquisite/earthmover.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/exquisite/panopticon.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/exquisite/circus.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/exquisite/brilliance.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/exquisite/dragon.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/exquisite/frost.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/exquisite/end.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/exquisite/jail.lua")()	
	NFS.load(mod_path .. "data/blindside/blinds/exquisite/dandy.lua")()	
	--the jail
	--the dandy
	--the circus
	NFS.load(mod_path .. "data/blindside/blinds/crude/apostle.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/crude/lily.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/crude/magician.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/crude/corpo.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/crude/taw.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/crude/impatience.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/crude/robot.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/crude/brainrot.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/crude/goblin.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/crude/blacklist.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/crude/vomit.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/crude/landlord.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/crude/nut.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/crude/close.lua")()

	NFS.load(mod_path .. "data/blindside/blinds/legendary/salmon_steps.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/legendary/persimmon_placard.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/legendary/emerald_escalator.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/legendary/purple_pentagram.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/legendary/bronze_bug.lua")()
	
	NFS.load(mod_path .. "data/blindside/blinds/ancient/epic_flip.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/ancient/epic_fossil.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/ancient/epic_trench.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/ancient/epic_hammer.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/ancient/epic_dagger.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/ancient/epic_straightforwardness.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/ancient/epic_sand.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/ancient/epic_bellows.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/ancient/epic_hook.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/ancient/epic_wall.lua")()

	NFS.load(mod_path .. "data/blindside/blinds/exotic/legendary_magnet.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/exotic/legendary_crown.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/exotic/legendary_chamber.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/exotic/legendary_stamp.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/exotic/legendary_nuke.lua")()
	NFS.load(mod_path .. "data/blindside/blinds/exotic/legendary_sword.lua")()
	--JOKERS
	NFS.load(mod_path .. "data/blindside/jokers/big/fruity_joker.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/big/plain_jane.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/big/toothy_joker.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/big/chipped_joker.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/big/game_bro.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/big/infuriating_note.lua")()
	NFS.load(mod_path .. "data/blindside/jokers/big/complementary_jokers.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/big/infuriating_notes.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/big/game_brothers.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/boss/lily.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/boss/chelsea_ramirez.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/boss/yokana_ramirez.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/boss/maya_ramirez.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/boss/railroad_crossing.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/boss/recycle_bin.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/boss/energy_compressor.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/boss/riif_roof.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/boss/fat_joker.lua")()
	NFS.load(mod_path .. "data/blindside/jokers/boss/fiendish_joker.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/boss/oxy.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/boss/goob.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/cursed/monopoly_money.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/cursed/blacklist.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/cursed/spy.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/cursed/rotten_egg.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/cursed/hashtur.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/cursed/impound_notice.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/legendary/megatron.lua")()
	NFS.load(mod_path .. "data/blindside/jokers/legendary/whitenight.lua")()
	
	NFS.load(mod_path .. "data/blindside/jokers/ancient/niko.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/ancient/sundae_cookie.lua")()	
	NFS.load(mod_path .. "data/blindside/jokers/ancient/moonlight_cookie.lua")()
	NFS.load(mod_path .. "data/blindside/jokers/ancient/white_lily_cookie.lua")()
	NFS.load(mod_path .. "data/blindside/jokers/ancient/unik.lua")()	
	
	NFS.load(mod_path .. "data/blindside/jokers/exotic/effarcire.lua")()
	NFS.load(mod_path .. "data/blindside/jokers/exotic/redeo.lua")()
	NFS.load(mod_path .. "data/blindside/jokers/exotic/facile.lua")()
	NFS.load(mod_path .. "data/blindside/jokers/exotic/exponentia.lua")()
	NFS.load(mod_path .. "data/blindside/jokers/exotic/formidiulosus.lua")()
	

	--rituals
	NFS.load(mod_path .. "data/blindside/rituals/erosion.lua")()
	NFS.load(mod_path .. "data/blindside/rituals/caldera.lua")()
	NFS.load(mod_path .. "data/blindside/rituals/augment.lua")()
	NFS.load(mod_path .. "data/blindside/rituals/mirror.lua")()
	NFS.load(mod_path .. "data/blindside/rituals/repetition.lua")()
	NFS.load(mod_path .. "data/blindside/rituals/bind.lua")()
	NFS.load(mod_path .. "data/blindside/rituals/backstab.lua")()
	NFS.load(mod_path .. "data/blindside/rituals/kill.lua")()
	--NFS.load(mod_path .. "data/blindside/rituals/fuckyouinparticularthehunger.lua")()
	
	--Spy (Curse tag)
	--
	NFS.load(mod_path .. "data/blindside/rituals/pentatope.lua")()
	NFS.load(mod_path .. "data/blindside/rituals/portal.lua")()

	--TAGS
	NFS.load(mod_path .. "data/blindside/tags/gore.lua")()
	NFS.load(mod_path .. "data/blindside/tags/pentagram.lua")()	
	NFS.load(mod_path .. "data/blindside/tags/landslide.lua")()	
	NFS.load(mod_path .. "data/blindside/tags/downscale.lua")()
	NFS.load(mod_path .. "data/blindside/tags/soul.lua")()	
	NFS.load(mod_path .. "data/blindside/tags/handcuffs.lua")()	

	NFS.load(mod_path .. "data/blindside/tags/peak.lua")()
	NFS.load(mod_path .. "data/blindside/tags/greedy.lua")()
	NFS.load(mod_path .. "data/blindside/tags/multiplicative.lua")()	
	NFS.load(mod_path .. "data/blindside/tags/recursive.lua")()	
	NFS.load(mod_path .. "data/blindside/tags/balance.lua")()
	NFS.load(mod_path .. "data/blindside/tags/cursed.lua")()	

	NFS.load(mod_path .. "data/blindside/tags/dethroning.lua")()
	NFS.load(mod_path .. "data/blindside/tags/super_booster.lua")()
	NFS.load(mod_path .. "data/blindside/tags/shield.lua")()
	NFS.load(mod_path .. "data/blindside/tags/reel.lua")()
	NFS.load(mod_path .. "data/blindside/tags/cult.lua")()
	NFS.load(mod_path .. "data/blindside/tags/wrench.lua")()

	NFS.load(mod_path .. "data/blindside/price_tags/hiking_boots.lua")()
	NFS.load(mod_path .. "data/blindside/price_tags/tent_camp.lua")()
	NFS.load(mod_path .. "data/blindside/price_tags/summoning_circle.lua")()
	NFS.load(mod_path .. "data/blindside/price_tags/sapient_sacrifice.lua")()

	NFS.load(mod_path .. "data/blindside/relics/hiking_boots.lua")()
	NFS.load(mod_path .. "data/blindside/relics/tent_camp.lua")()
	NFS.load(mod_path .. "data/blindside/relics/summoning_circle.lua")()
	NFS.load(mod_path .. "data/blindside/relics/sapient_sacrifice.lua")()

	--cinemas
	NFS.load(mod_path .. "data/blindside/cinema/propaganda.lua")()
	NFS.load(mod_path .. "data/blindside/cinema/disaster.lua")()

	--trims
	NFS.load(mod_path .. "data/blindside/trims/locked.lua")()
	NFS.load(mod_path .. "data/blindside/trims/explosive.lua")()

	--need to manually add to bld_obj_enhancements still
	BLINDSIDE.addToPool('bld_obj_enhancements','unik_blindside_explosive')
	BLINDSIDE.addToPool('bld_obj_enhancements','unik_blindside_locked')

	-- BLINDSIDE.addToPool('bld_obj_blindside','tag_unik_blindside_dethroning')
	-- BLINDSIDE.addToPool('bld_obj_blindside','tag_unik_blindside_recursive')
	-- BLINDSIDE.addToPool('bld_obj_blindside','tag_unik_blindside_soul')
	-- BLINDSIDE.addToPool('bld_obj_blindside','tag_unik_blindside_landslide')
	-- BLINDSIDE.addToPool('bld_obj_blindside','tag_unik_blindside_downscale')
	-- BLINDSIDE.addToPool('bld_obj_blindside','tag_unik_blindside_gore')
	-- BLINDSIDE.addToPool('bld_obj_blindside','tag_unik_blindside_pentagram')
	-- BLINDSIDE.addToPool('bld_obj_blindside','tag_unik_blindside_handcuffs')
	-- BLINDSIDE.addToPool('bld_obj_blindside','tag_unik_blindside_multiplicative')
	-- BLINDSIDE.addToPool('bld_obj_blindside','tag_unik_blindside_peak')
	-- BLINDSIDE.addToPool('bld_obj_blindside','tag_unik_blindside_shield')
	-- BLINDSIDE.addToPool('bld_obj_blindside','tag_unik_blindside_cult')
	-- BLINDSIDE.addToPool('bld_obj_blindside','tag_unik_blindside_balance')
	-- BLINDSIDE.addToPool('bld_obj_blindside','tag_unik_blindside_cursed')
	-- BLINDSIDE.addToPool('bld_obj_blindside','tag_unik_blindside_wrench')
	-- BLINDSIDE.addToPool('bld_obj_blindside','tag_unik_blindside_greedy')
	-- BLINDSIDE.addToPool('bld_obj_blindside','tag_unik_blindside_reel')
	-- BLINDSIDE.addToPool('bld_obj_blindside','tag_unik_blindside_super_booster')

	-- BLINDSIDE.addToPool('bld_obj_blindside','c_unik_blindside_pentatope')
	-- BLINDSIDE.addToPool('bld_obj_blindside','c_unik_blindside_portal')
	-- BLINDSIDE.addToPool('bld_obj_blindside','c_unik_blindside_erosion')
	-- BLINDSIDE.addToPool('bld_obj_blindside','c_unik_blindside_bind')
	-- BLINDSIDE.addToPool('bld_obj_blindside','c_unik_blindside_augment')
	-- BLINDSIDE.addToPool('bld_obj_blindside','c_unik_blindside_mirror')
	-- BLINDSIDE.addToPool('bld_obj_blindside','c_unik_blindside_repetition')
	-- BLINDSIDE.addToPool('bld_obj_blindside','c_unik_blindside_kill')
	-- BLINDSIDE.addToPool('bld_obj_blindside','c_unik_blindside_backstab')
	-- BLINDSIDE.addToPool('bld_obj_blindside','c_unik_blindside_caldera')

	-- BLINDSIDE.addToPool('bld_obj_blindside','v_unik_blindside_hiking_boots')
	-- BLINDSIDE.addToPool('bld_obj_blindside','v_unik_blindside_tent_camp')
	-- BLINDSIDE.addToPool('bld_obj_blindside','v_unik_blindside_summoning_circle')
	-- BLINDSIDE.addToPool('bld_obj_blindside','v_unik_blindside_sapient_sacrifice')

	-- BLINDSIDE.addToPool('bld_obj_blindside','tag_unik_blindside_hiking_boots_relic')
	-- BLINDSIDE.addToPool('bld_obj_blindside','tag_unik_blindside_tent_camp_relic')
	-- BLINDSIDE.addToPool('bld_obj_blindside','tag_unik_blindside_summoning_circle_relic')
	-- BLINDSIDE.addToPool('bld_obj_blindside','tag_unik_blindside_sapient_sacrifice_relic')
	-- BLINDSIDE.addToPool('bld_obj_relics','tag_unik_blindside_hiking_boots_relic')
	-- BLINDSIDE.addToPool('bld_obj_relics','tag_unik_blindside_tent_camp_relic')
	-- BLINDSIDE.addToPool('bld_obj_relics','tag_unik_blindside_summoning_circle_relic')
	-- BLINDSIDE.addToPool('bld_obj_relics','tag_unik_blindside_sapient_sacrifice_relic')

	-- BLINDSIDE.addToPool('bld_obj_blindside','c_unik_everest')
	-- BLINDSIDE.addToPool('bld_obj_blindside','c_unik_aconcagua')
	-- BLINDSIDE.addToPool('bld_obj_blindside','c_unik_charleston')
	-- BLINDSIDE.addToPool('bld_obj_blindside','c_unik_denali')
	-- BLINDSIDE.addToPool('bld_obj_blindside','c_unik_elbrus')
	-- BLINDSIDE.addToPool('bld_obj_blindside','c_unik_elbert')
	-- BLINDSIDE.addToPool('bld_obj_blindside','c_unik_kosciuszko')
	-- BLINDSIDE.addToPool('bld_obj_blindside','c_unik_mitchell')
	-- BLINDSIDE.addToPool('bld_obj_blindside','c_unik_narodnaya')
	-- BLINDSIDE.addToPool('bld_obj_blindside','c_unik_whitney')

	-- BLINDSIDE.addToPool('bld_obj_blindside_and_vanilla','c_unik_everest')
	-- BLINDSIDE.addToPool('bld_obj_blindside_and_vanilla','c_unik_aconcagua')
	-- BLINDSIDE.addToPool('bld_obj_blindside_and_vanilla','c_unik_charleston')
	-- BLINDSIDE.addToPool('bld_obj_blindside_and_vanilla','c_unik_denali')
	-- BLINDSIDE.addToPool('bld_obj_blindside_and_vanilla','c_unik_elbrus')
	-- BLINDSIDE.addToPool('bld_obj_blindside_and_vanilla','c_unik_elbert')
	-- BLINDSIDE.addToPool('bld_obj_blindside_and_vanilla','c_unik_kosciuszko')
	-- BLINDSIDE.addToPool('bld_obj_blindside_and_vanilla','c_unik_mitchell')
	-- BLINDSIDE.addToPool('bld_obj_blindside_and_vanilla','c_unik_narodnaya')
	-- BLINDSIDE.addToPool('bld_obj_blindside_and_vanilla','c_unik_whitney')

	-- BLINDSIDE.addToPool('bld_obj_blindside','p_unik_summit_1')
	-- BLINDSIDE.addToPool('bld_obj_blindside','p_unik_summit_2')
	-- BLINDSIDE.addToPool('bld_obj_blindside','p_unik_summit_3')
	-- BLINDSIDE.addToPool('bld_obj_blindside','p_unik_summit_4')

	-- BLINDSIDE.addToPool('bld_obj_blindside_and_vanilla','p_unik_summit_1')
	-- BLINDSIDE.addToPool('bld_obj_blindside_and_vanilla','p_unik_summit_2')
	-- BLINDSIDE.addToPool('bld_obj_blindside_and_vanilla','p_unik_summit_3')
	-- BLINDSIDE.addToPool('bld_obj_blindside_and_vanilla','p_unik_summit_4')

	-- BLINDSIDE.addToPool('bld_obj_blindside','j_unik_blindside_pink_bow')
	-- BLINDSIDE.addToPool('bld_obj_blindside','j_unik_blindside_faerie_tiara')
	-- BLINDSIDE.addToPool('bld_obj_blindside','j_unik_blindside_celestial_nightcap')
	-- BLINDSIDE.addToPool('bld_obj_blindside','j_unik_blindside_cat_hat')
	-- BLINDSIDE.addToPool('bld_obj_blindside','j_unik_blindside_sundae_hat')
	-- BLINDSIDE.addToPool('bld_obj_blindside','j_unik_blindside_tic_tac_toe_board')
	-- BLINDSIDE.addToPool('bld_obj_blindside','j_unik_blindside_microwave')
	BLINDSIDE.addToPool('bld_obj_excludejokers','bl_unik_blindside_complementary_jokers')
	BLINDSIDE.addToPool('bld_obj_excludejokers','bl_unik_blindside_complementary_jokers2')
	BLINDSIDE.addToPool('bld_obj_excludejokers','bl_unik_blindside_infuriating_notes')
	BLINDSIDE.addToPool('bld_obj_excludejokers','bl_unik_blindside_infuriating_notes2')
	BLINDSIDE.addToPool('bld_obj_excludejokers','bl_unik_blindside_game_brothers')
	BLINDSIDE.addToPool('bld_obj_excludejokers','bl_unik_blindside_game_brothers2')
	
	
	NFS.load(mod_path .. "data/blindside/trinkets/pink_bow.lua")()	
	NFS.load(mod_path .. "data/blindside/trinkets/faerie_tiara.lua")()	
	NFS.load(mod_path .. "data/blindside/trinkets/celestial_nightcap.lua")()	
	NFS.load(mod_path .. "data/blindside/trinkets/cat_hat.lua")()	
	NFS.load(mod_path .. "data/blindside/trinkets/sundae_hat.lua")()	
	
	NFS.load(mod_path .. "data/blindside/trinkets/tic_tac_toe_board.lua")()	
	NFS.load(mod_path .. "data/blindside/trinkets/microwave.lua")()	
	

	--stakes
	NFS.load(mod_path .. "data/blindside/stakes/greed.lua")()	
	NFS.load(mod_path .. "data/blindside/stakes/endless.lua")()	
	NFS.load(mod_path .. "data/blindside/stakes/tic_tac_toe.lua")()	
	NFS.load(mod_path .. "data/blindside/stakes/mountain.lua")()	
	NFS.load(mod_path .. "data/blindside/stakes/polychrome.lua")()	
	
	NFS.load(mod_path .. "data/blindside/stakes/shining_glitter.lua")()	
	NFS.load(mod_path .. "data/blindside/stakes/steel.lua")()	
	--decks
	NFS.load(mod_path .. "data/blindside/decks/shitty.lua")()	
	NFS.load(mod_path .. "data/blindside/decks/persimmon.lua")()	
	NFS.load(mod_path .. "data/blindside/decks/endless.lua")()	
end


NFS.load(mod_path .. "data/stickers/mad.lua")() 

if (SMODS.Mods["entr"] or {}).can_load then
	NFS.load(mod_path .. "data/overrides/entropy_recipes.lua")() 
	
end
if JokerDisplay then
	NFS.load(mod_path .. "data/jokerdisplay/rescoring_calc.lua")() 
	NFS.load(mod_path .. "data/jokerdisplay/rescoring_jokers.lua")() 
	NFS.load(mod_path .. "data/jokerdisplay/ancient.lua")() 
	NFS.load(mod_path .. "data/jokerdisplay/legendary.lua")() 
	NFS.load(mod_path .. "data/jokerdisplay/common.lua")() 
	NFS.load(mod_path .. "data/jokerdisplay/uncommon.lua")() 
	NFS.load(mod_path .. "data/jokerdisplay/rare.lua")() 
	NFS.load(mod_path .. "data/jokerdisplay/editions.lua")() 
	NFS.load(mod_path .. "data/jokerdisplay/detrimental.lua")() 
end

if UNIK.has_bos() then
	NFS.load(mod_path .. "data/overrides/pwx_stuff.lua")() 
end

NFS.load(mod_path .. "data/misc/tag_squish.lua")()

NFS.load(mod_path .. "data/overrides/smods_fixes.lua")()
---
---Indigo ICBM: Gain X1 Mult per hand played, lose X1 mult if hand exceeds 3X requirements.
---Persimmon Placard: All cards are debuffed, held debuffed cards each give X1 mult and $1. Increase Xmult by +X0.1 per played debuffed card
---Raspberry Racket: If Money < $50 per hand, set money to $50. Increase this by $2 per Dollar Card scored.
---Maroon Magnet: Convert all held cards to steel cards, scored Steel Cards give X2 mult
---Jaundice Jack: Gain X0.4 Mult per discarded Jack.
---Black Bat: All other Jokers (except Black Bat) are debuffed, ^1.25 Mult per debuffed Joker.
---Septic Seance: Create a negative shortcut, seance, paved joker and/or four fingers if you don't already on blind select. Create an ://EXPLOIT if played hand is not a straight flush.
---Purple Pentagram: All Boss Blinds are the Decision. Destroy all Cursed Jokers and gain X2 Mult per destroyed Cursed Joker.
---Salmon Steps: ^1.75 Chips. All Mult is added to Chips instead. 
---
---Epic Blinds:
---Epic Collapse: Rankless and suitless cards each give ^1.1 Mult.
---Epic Xenomorph Queen: If all played cards are debuffed, gain ^0.05 Mult per played debuffed card.
---Epic Artesian: Gain ^Mult proportionate to X0.0001 the reroll cost per reroll. ($2 --> 0.0002, so it's encouraged to not have free rerolls))
---Epic Jollyless: Destroy all Jolly and M jokers per blind select, gain ^0.1 Mult per destroyed Jolly/M Joker. Destroy all played cards if hand does not contain a pair.
---Epic Box: Common Jokers each give ^1.1 Mult.
---Epic Decision: Gain ^1 Mult per Lartceps card used this run. Lartceps packs may spawn.
---Epic Reed: (3 randomly selected ranks) each give X3 Mult when scored
---Epic Sand: Create a Quintuple Tag per discard.
---Epic Miser: Gains ^0.2 Mult if the shop is not intereacted with.
---Epic Sink: Gains ^0.1 Mult if discarded hand contains a flush.
---Epic Confrontation: Held face cards give X3 Mult.
---Epic Whole: Scored ranks previously played in last hand permanently gain X0.15 Mult.
---
---Beast Blinds:
---
---Legendary Blinds:
---Legendary Vessel: All Boss Blinds become Legendary Vessel, gains ^Mult (capped at ^0.5) based on (Digits in score) x 0.001
---Legendary Nuke: Gain ^^0.01 Chips if hand does not defeat the boss. Resets if score exceeds ^2 requirements.
---Legendary Magnet: Convert played face cards into Steel Red Seal Steel Kings and these permanently gain ^0.01 Mult (when held).
---Legendary Sword: If played hand contains only 1 card, scored card gives ^1.5 Mult.
---Legendary Tornado: Mark the last 3 cards to be drawn from deck. Scored marked cards give ^1.5 Mult.
--partner ideas:
--Microwave (Lily): Click to destroy up to 1 selected card per ante. --> Click to destroy up to 1 selected card per round.
--Crossdress (UNIK): First scored 7 gives X1.57 Chips --> first scored 7 gives X2.7 Chips
--Pop (Poppy): Retrigger rightmost card at 0 discards --> retrigger rightmost card 2 times at 0 discards
--Stars (Moonlight): 3 in 4 chance to not retrigger levelups once. --> 1 in 2 chance to not retrigger levelups once.
--Cube (Cube Joker): gains 5 chips if hand contains exactly 4 cards --> gains 9 chips if hand contains exactly 4 cards

--TODO:
--Blind fixes:
--Epic Decision (open booster pack when selecting blind, but make it much less janky)
--The Vice/Epic Vice (Dedicated boss blind spawn system)
--


--April fools events:
-- Every ancient Joker is resdesigned to look like Ancient Joker or
-- Only Ancient Jokers can spawn from awakening (randomizes per run)
-- Not winning small blind on the first hand in round 1 will instantly kill you on the spot (with a special message)
-- all eternal stickers are replaced with TAW and lockpick is automatically banished in the run.
-- playing a 7 and a 10 together has a 1 in 700 chance to spawn UNIK
-- playing a 6 and a 9 together brings up the url to my furaffinity profile
-- playing a 4 and a 2 together levels up hand
--playing a 6 and a 7 together instatly kills you
-- "Ancient Ancient Ancient Joker" can spawn in the ancient joker pool (create 5 disposable negative ancient jokers on cashout)
---April fools can be toggled between: off, on and always active (not recommended)
