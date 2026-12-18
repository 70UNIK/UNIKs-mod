return {
    descriptions = {
        Back={
            b_ghost = {
                name="Ghost Deck",
                text={
                    "Start with {C:dark_edition,T:v_unik_spectral_merchant}Spectral Merchant",
                    "and a {C:spectral,T:c_hex}Hex{} card",
                },
            },
            b_unik_polychrome = {
                name = "Polychrome Deck",
                text = {
                    "Start with a",
                    "{C:dark_edition,T:c_unik_prism}Prism{} and {C:spectral,T:c_deja_vu}Deja Vu",
                },
                unlock = {
                    "Play a hand containing",
                    "{C:attention}#1# {C:dark_edition}Polychrome{} card#<s>1#"
                }
            },
            b_unik_steel = {
                name = "Steel Deck",
                text = {
                    "Start with a",
                    "{C:dark_edition,T:c_unik_foundry}Foundry{} and {C:spectral,T:c_deja_vu}Deja Vu",
                },
                unlock = {
                    "Hold at least",
                    "{C:attention}#1# {C:dark_edition}Steel{} editioned card#<s>1#"
                }
            },
            b_unik_shining_glitter = {
                name = "Glittergrid Deck",
                text = {
                    "Start with a",
                    "{C:dark_edition,T:c_unik_sparkle}Sparkle{} and {C:spectral,T:c_deja_vu}Deja Vu",
                },
                unlock = {
                    "Play a hand containing",
                    "{C:attention}#1# {C:dark_edition}Glittergrid{} card#<s>1#"
                }
            },
            --Foil deck:
            --add foil to 3 selected cards
            --Holographic deck:
            --Add Holographic to 2 selected cards
            
            --Earn $2 per hand lost, earn $1 per discard lost. Earn no interest
            b_unik_greed = {
                name = "Greed Deck",
                text = {
                    "{C:money}$#1#{s:0.85} per {C:blue}Hand{} lost in round",
                    "{C:money}$#2#{s:0.85} per {C:red}Discard{} lost in round",
                    "Earn no {C:attention}Interest",
                },
                unlock = {
                    "Win a run with any",
                    "deck on at least",
                    "{V:1}#1#{} difficulty", --shitty stake
                }
            },
            b_unik_mountain = {
                name = "Mountain Deck",
                text = {
                    "{C:unik_summit}Summit{} cards may",
                    "appear in the shop",
                    "Start with an {C:unik_summit,T:c_unik_everest}Everest{}",
                },
                unlock = {
                    "Discover every", --win persimmon stake
                    "{C:unik_summit}Summit Card"
                }
            },
            b_unik_pink_deck = {
                name = "Pink Deck",
                text = {
                    "{C:unik_unik_color}UNIK's mod{} {C:attention}Jokers",
                    "appear at {C:attention}#1#X{} the usual rate",
                }
            },
            b_unik_haunted_deck = {
                name = "Haunted Deck",
                text = {
                    "Arcana Packs no longer appear in the shop",
                    "Spectral Packs appear at 4X the usual rate",
                }
            },
            b_unik_endless = { --+4 joker slots, win ante is 16, final boss blinds appear 4x as often
                name = "Endless Deck",
                text = {
                    "{C:attention}+#1#{} Joker slot#<s>1#",
                    "Start at Ante {C:attention}#4#",
                    "and with extra {C:money}$#5#",
                    "Win Ante is {C:red}#2#{}",
                },
                unlock = {
                    "Reach Ante level {C:attention}#2#", --14
                    "on at least {V:1}#1#{} difficulty" --persimmon stake
                }
            },
            b_unik_optimized_deck = {
                name = "Optimized Deck",
                text = {
                    "Multiplicative, Loglinear and Exponential",
                    "Scoring Operations score",
                    "in this set order after",
                    "Start with a {C:dark_edition}Negative{}",
                    "{C:unik_eternal}Eternal{} {C:attention,T:j_unik_energy_compressor}Energy Compressor{}",
                }
            },
            b_unik_tic_tac_toe = {
                name = "Tic Tac Toe Deck",
                text = {
                    "Start with a full set of",
                    "{C:spades}#1#{}, {C:hearts}#2#{},",
                    "{C:unik_noughts}#3#{} and {C:unik_crosses}#4#{}",
                },
                unlock = {
                    "Play a {C:attention}Spectrum", --Play a Spectrum containing Noughts and Crosses
                    "containing {C:unik_noughts,E:1}#1#{} and {C:unik_crosses,E:1}#2#{}"
                }
            },
            b_unik_blindside_endless = {
                name = "Endless Deck?",
                text = {
                    "???",
                    "{C:attention}+#1#{} Trinket slot#<s>1#",
                    "{C:attention}+#2#{} Hand Size",
                    "Start at Ante {C:attention}#3#",
                    "Win Ante is {C:red}#4#{}",
                }
            },
            b_unik_blindside_persimmon = {
                name = "Persimmon Deck?",
                text = {
                    "???",
                    "Create a {C:attention,T:tag_bld_maxim}Max Tag",
                    "when Joker is selected"
                }
            },
            b_unik_blindside_shitty = {
                name = "Shitty Deck?",
                text = {
                    "???",
                    "Earn {C:gold}$#1#{} whenever",
                    "a Blind is {C:red}destroyed",
					"Create a random {C:blue}Starter",
                    "Blind when Joker is {C:attention}selected"
                }
            },
            
            
        },
        BlindEdition={
            ble_unik_steel={
                name = "Steel",
                text = {
                    "Each held card increases",
                    "blind size by #1#x",
                }
            },
            
            ble_unik_positive={
                name = "Positive",
                text = {
                    "+x#1# Requirements per",
                    "Joker owned,",
                    "x#2# Requirements per",
                    "Joker above max slots"
                }
            },
            ble_unik_fuzzy={
                name = "Fuzzy",
                text = {
                    "Base chips and mult",
                    "reduced by 25%",
                }
            },
            ble_unik_corrupted={
                name = "Corrupted",
                text = {
                    "^1.05 Blind Size",
                }
            },
            ble_unik_half={
                name = "Half",
                text = {
                    "Debuff a random played card if",
                    "more than #2# cards are played",
                }
            },
            ble_unik_bloated={
                name = "Bloated",
                text = {
                    "Destroy a random played",
                    "card after play",
                }
            },
            ble_unik_shining_glitter={
                name = "Glittergrid",
                text = {
                    "+#1#x Blind Size",
                    "when Xchips or higher",
                    "operators are triggered",
                }
            }
        },
        Blind={
            --BLINDSIDE:
            bl_final_acorn = {
                name = "Amber Acorn",
                text = {
                    "Flips and Shuffles",
                    "all Joker Cards",
                    "Shuffles all Jokers,",
                    "held and played",
                    "Cards on play",
                }
            },
            bl_aij_the_spear = {
                name = "The Spear",
                text = {
                    'First scoring card',
                    'each hand is',
                    'permanently Ultradebuffed'
                },
            },
            bl_unik_blindside_oxy = {
                name = "Oxy",
                text = {
                    "Scoring a trimmed",
                    "Blind gives Joker",
                    "X#1# Mult",
                }
            },
            bl_unik_blindside_cheese = { --literally the needle
                name = "Cheese",
                text = {
                    "+1 Discard",
                    "Set hands to 0",
                    "if played hand is",
                    "not a #1#",
                }
            },
            bl_unik_blindside_energy_compressor={
                name = "Energy Compressor",
                text = {
                    "Stores X0.9 of all Mult",
                    "and Chip operations then",
                    "releases in set order",
                    "of Exponential,",
                    "Loglinear, Multiplicative",
                    "then Additive operations",
                }
            },
            bl_unik_blindside_fat_joker={
                name = "Fat Joker",
                text = {
                    "Gains +#1# Mult for every",
                    "#2# Blinds above #3#",
                    "in your Full Deck",
                    "(Currently +#4# Mult)"
                }
            },
            bl_unik_blindside_fiendish_joker = {
                name = "Fiendish Joker",
                text = {
                    "X$0.66 whenever",
                    "money changes,",
                    "rounded down"
                }
            },
            bl_unik_blindside_lily = {
                name = "Lily",
                text = {
                    "Destroy 2 random",
                    "played Blinds",
                }
            },
            bl_unik_blindside_railroad_crossing = {
                name = "Railroad Crossing",
                text = {
                    "X1.72 Mult to Joker",
                    "on first hand",
                    "Debuffs a random",
                    "Hue per hand",
                    "(Currently #1#)",
                }
            },
            bl_unik_blindside_no_standing_zone = {
                name = "No Standing Zone",
                text = {
                    "+0.25 Mult per second elapsed",
                    "between played hands",
                    "(Resets after hand)",
                    "(Currently +#1# Mult)",
                }
            },

            bl_unik_blindside_recycle_bin = {
                name = "Recycle Bin",
                text = {
                    "X#1# Mult each hand",
                    "+X#2# Mult per",
                    "Blind discarded",
                }
            },
            bl_unik_blindside_riif_roof = {
                name = "Riff-Roof",
                text = {
                    "X#1# Mult per",
                    "Trinket owned"
                }
            },
            bl_unik_blindside_maya_ramirez = {
                name = "Maya Ramirez",
                text = {
                    "Played Blinds",
                    "permanently lose",
                    "X#1# Chips",
                }
            },
            bl_unik_blindside_game_bro = {
                name = "Game Bro",
                text = {
                    "Gains +#1# Mult per hand",
                    "Increase this by #2# Mult",
                    "for every #3# Rounds",
                }
            },
            bl_unik_blindside_chipped_joker = {
                name = "Chipped Joker",
                text = {
                    "Scored Blinds permanently",
                    "lose #1# Chips and add",
                    "+X#2# Base Chips to Joker"
                }
            },
            bl_unik_blindside_game_brothers = {
                name = "Gaming Brothers",
                text = {
                    "Gains +#1# Mult",
                    "per hand",
                    "Increase this",
                    "by #2# Mult",
                    "for every",
                    "#3# Rounds",
                }
            },
            bl_unik_blindside_game_brothers2 = {
                name = "Gaming Brothers",
                text = {
                    "Gains +#1# Mult",
                    "per hand",
                    "Increase this",
                    "by #2# Mult",
                    "for every",
                    "#3# Rounds",
                }
            },
            bl_unik_blindside_catto_boi = {
                name = "Catto Boi",
                text = {
                    "X#1# Mult per hand",
                    "+X#2# Mult per Yellow",
                    "Blind scored",
                    "-X#3# Mult per Red",
                    "Blind scored",
                    "Self destructs",
                    "below X1 Mult"
                }
            },
            bl_unik_blindside_pibby = {
                name = "Pibby",
                text = {
                    "X#1# Mult per hand",
                    "+X#2# Mult per Blind",
                    "in scoring hand",
                }
            },
            bl_unik_blindside_chelsea_ramirez = {
                name = "Chelsea Ramirez",
                text = {
                    "X#1# Chips per hand",
                    "+X#2# Chips when",
                    "+Chips, XChips, ^Chips,",
                    "etc... trigger",
                }
            },
            bl_unik_blindside_yokana_ramirez = {
                name = "Yokana Ramirez",
                text = {
                    "X1.1 Chips to Joker",
                    "per Blind scored",
                }
            },
            bl_unik_blindside_toothy_joker = {
                name = "Toothy Joker",
                text = {
                    "+X0.05 Base Chips",
                    "to Joker per Cinema",
                    "card used this run",
                    "(Currently #1# used)",
                }
            },
            --cube joker + square joker
            bl_unik_blindside_square_jokers = {
                name = "Square Jokers",
                text = {
                    "+#1# Chips and",
                    "X#2# Chips per hand",
                    "+#3# Chips if hand",
                    "does not contain",
                    "exactly 4 Blinds",
                    "otherwise +X#4# Chips",
                }
            },
            bl_unik_blindside_square_jokers2 = {
                name = "Square Jokers",
                text = {
                    "+#1# Chips and",
                    "X#2# Chips per hand",
                    "+#3# Chips if hand",
                    "does not contain",
                    "exactly 4 Blinds",
                    "otherwise +X#4# Chips"
                }
            },
            --Pit jokers
            bl_unik_blindside_dandy = {
                name = 'Dandicus "Dandy" Dancifer',
                text = {
                    "#1# in #2# Blinds",
                    "are debuffed",
                    "ignoring trims",
                }
            },
            bl_unik_blindside_swabbie = {
                name = "Swabbie",
                text = {
                    "Lose $#1# per",
                    "Blind burned or",
                    "destroyed this run",
                    "(Will lose $#2#)",
                }
            },
            bl_unik_blindside_circus = {
                name = "Circus",
                text = {
                    "X#1# Mult per",
                    "Trinket owned",
                    "X#2# Mult per",
                    "Keepsake owned"
                }
            },
            bl_unik_blindside_huge = {
                name = "Huge",
                text = {
                    "X#1# Mult per hand",
                    "if hand contains",
                    "a pair this round",
                }
            },
            bl_unik_blindside_nostalgic_candy = {
                name = "Nostalgic Candy",
                text = {
                    "-#1# Hand Size",
                    "for #2# Round#<s>2#",
                }
            },
            bl_unik_blindside_sync_catalyst = {
                name = "Sync Catalyst",
                text = {
                    "Balances #1#% of",
                    "Joker Chips and",
                    "Mult per hand"
                }
            },
            bl_unik_blindside_jimbotron_9000 = {
                name = "Jimbotron 9000",
                text = {
                    "+1 Mult per hand",
                    "then ^#1# Mult once",
                    "if score exceeds",
                    "requirements this round",
                }
            },
            bl_unik_blindside_jimbotron_9000_2 = {
                name = "Jimbotron 9000",
                text = {
                    "+1 Mult per hand",
                    "then ^#1# Mult once",
                    "if score exceeds",
                    "requirements this round",
                }
            },
            --change: goob will level down all hands contaiend in played and held hands to make him a pit joker.
            bl_unik_blindside_goob = {
                name = "Goob",
                text = {
                    "Level down all",
                    "possible hands",
                    "from held Blinds",
                    "on Play"
                }
            },
            --big jokers
            bl_unik_blindside_fruity_joker = {
                name = "Fruity Joker",
                text = {
                    "Scoring an Editioned",
                    "Blind gives Joker",
                    "+#1# Mult",
                }
            },
            bl_unik_blindside_plain_jane = {
                name = "Plain Jane",
                text = {
                    "Scoring an untrimmed",
                    "Blind gives Joker",
                    "+#1# Mult",
                }
            },
            bl_unik_blindside_complementary_jokers = {
                name = "Complementary Jokers",
                text = {
                    "Scoring an Editioned",
                    "or untrimmed Blind",
                    "gives Joker",
                    "+#1# Mult",
                }
            },
            bl_unik_blindside_complementary_jokers2 = {
                name = "Complementary Jokers",
                text = {
                    "Scoring an Editioned",
                    "or untrimmed Blind",
                    "gives Joker",
                    "+#1# Mult",
                }
            },
            bl_unik_blindside_infuriating_note = {
                name = "Infuriating Note",
                text = {
                    "X#1# Mult per hand",
                    "Future copies",
                    "increase this",
                    "by X#2#",
                }
            },
            bl_unik_blindside_infuriating_notes = {
                name = "Infuriating Notes",
                text = {
                    "X#1# Mult",
                    "per hand",
                    "Future copies",
                    "increase this",
                    "by X#2#",
                }
            },
            bl_unik_blindside_infuriating_notes2 = {
                name = "Infuriating Notes",
                text = {
                    "X#1# Mult",
                    "per hand",
                    "Future copies",
                    "increase this",
                    "by X#2#",
                }
            },
            bl_unik_blindside_pavement_joker = {
                name = "Pavement Joker",
                text = {
                    "All Hands are",
                    "considered Bet",
                    "Only the leftmost",
                    "Blind scores",
                }
            },
            bl_unik_blindside_supersize={
                name = "Supersize",
                text = {
                    "Create #1# detrimental",
                    "tags per hand",
                }
            },
            bl_unik_blindside_megatron = {
               name = "Megatron",
               text = {
                    "All listed probabilities",
                    "are guaranteed",
                    "Destroy a random Trinket",
                    "or X1.75 Mult to Joker",
                    "if no Trinket owned when",
                    "a probability succeeds",
               }
            },
            bl_unik_blindside_nicol_bolas = { --his original ability copies the effect of the joker to the left 2 times, hence this.b
                name = "Nicol Bolas",
                text = {
                    "Copies the effects",
                    "of all previously",
                    "defeated Jokers",
                    "(Legendary+ Jokers excluded)",
                }
            },
            bl_unik_blindside_whitenight = {
                name = "WhiteNight",
                text = {
                    "Add 12 Apostles", --fixed 12 apostles
                    "to your deck",
                    "If scoring hand has no",
                    "Apostles, Banish a",
                    "random owned Trinket",
                    "or debuff all played Blinds",
                    "if no Trinket owned"
                }
            },
            bl_unik_blindside_monopoly_money = {
                name = "Monopoly Money",
                text = {
                    "Sell a Trinket",
                    "purchased this Ante",
                    "to double money once",
                }
            },
            bl_unik_blindside_impound_notice = {
                name = "Impound Notice",
                text = {
                    "Debuffs a random Trinket",
                    "It becomes negative and",
                    "loses debuff after",
                    "#1# rounds",
                }
            },
            bl_unik_blindside_blacklist = {
                name = "Blacklist",
                text = {
                    "Debuffs all instances",
                    "of #1# in deck",
                    "If hand contains only",
                    "a single instance of",
                    "#1#, it gains",
                    "+#2# Retrigger#<s>2#",
                    "(Blind Changes per hand)"
                }
            },
            bl_unik_blindside_ghost = {
                name = "Ghost",
                text = {
                    "Debuffs a random Trinket",
                    "It becomes Finish and",
                    "loses debuff after 2 Rounds",
                }
            },
            bl_unik_blindside_rotten_egg = {
                name = "Rotten Egg",
                text = {
                    "Double all sell",
                    "values of owned Trinkets",
                    "every hand",
                }
            },
            bl_unik_blindside_spy = {
                name = "Spy",
                text = {
                    "Create 2 Heartbreak Tags",
                    "an Imprisonment Tag",
                    "and 2 Shield Tags",
                    "when Defeated"
                }
            },
            bl_unik_blindside_hashtur={
                name = "The Joker in Yellow",
                text = {
                    "Yellow Blinds",
                    "in scoring hand",
                    "permanently gain",
                    "+2 Mult",
                }
            },
            bl_unik_blindside_unik = {
                name = "UNIK",
                text = {
                    "^#1# Chips each hand",
                    "+^#2# when a Purple",
                    "Blind is scored",
                    "All played Blinds",
                    "must contain",
                    "Purple hue",
                }
            },
            bl_unik_blindside_niko = {
                name = "Niko",
                text = {
                    "X#1# Mult to Joker",
                    "then multiply this by",
                    "X#2# when a Yellow",
                    "Blind is scored",
                    "All played Blinds",
                    "must contain",
                    "Yellow hue"
                },
            },
            bl_unik_blindside_sundae_cookie = { --Make unique: Change to: X5 Mult to Joker per blind scored, double this value whenever a blind with purple, blue or green hue is scored
                name = "Sundae Cookie",
                text = {
                    "X#1# Mult to Joker",
                    "per Blind scored",
                    "Triple this value",
                    "when a Blind containing",
                    "Purple, Blue or Green",
                    "hue is scored"
                }
            },
            bl_unik_blindside_moonlight_cookie = {
                name = "Moonlight Cookie",
                text = {
                    "X#1# Mult each hand",
                    "Takes all Mult",
                    "from all visible",
                    "hands as Xmult, then",
                    "set all statistics",
                    "of all hands to 0"
                }
            },
            bl_unik_blindside_white_lily_cookie = {
                name = "White Lily Cookie",
                text = {
                    "^#1# Mult each hand",
                    "+^#2# Mult for each",
                    "The Lily in full deck",
                    "Add The Lily for",
                    "every #4# Blind#<s>4# burned",
                    "or destroyed this run",
                    "(Will add #3#)",
                }
            },
            bl_unik_blindside_redeo = {
                name = "Redeo",
                text = {
                    "+#1# Ante per $#2#",
                    "spent this Ante",
                    "If less than",
                    "$#3# spent this", --(total money spent this run)^0.5
                    "Ante, ^#4# Ante",
                    "(Currently $#5# spent)"
                }
            }, --art in progress
            bl_unik_blindside_exponentia = {
                name = "Exponentia",
                text = {
                    "^#1# Mult each hand",
                    "Gains ^#2# Mult when any",
                    "Mult effect triggers",
                    "Immediately scores when",
                    "any Chips effect triggers",
                }
            },
            bl_unik_blindside_formidiulosus = {
                name = "Formidiulosus",
                text = {
                    "^#1# Mult each hand",
                    "+^#2# Mult per Crude",
                    "Blind in full deck",
                    "After scoring, convert",
                    "half of held and",
                    "played non-Crude Blinds",
                    "to random Crude Blinds"
                }
            },
            bl_unik_blindside_crustulum = {
                name = "Crustulum",
                text = {
                    "+^#1# Chips per",
                    "shop reroll this ante",
                    "If less than #1# rerolls",
                    "made this ante, ^^#3# Chips",
                    "to Joker when selected",
                    "(Currently #2# rerolls)"
                }
            },
            bl_unik_blindside_stellar_mortis = {
                name = "Stellar Mortis",
                text = {
                    "^#1# Mult per hand",
                    "Destroy a Mineral card",
                    "on play and gains ^#2# Mult", --^1.5 mult
                    "If no mineral card owned",
                    "hand will not score",
                }
            },
            bl_unik_blindside_facile = {
                name = "Facile",
                text = {
                    "If more than 10 Blinds",
                    "have been scored, subsequent",
                    "scored blinds this hand",
                    "give ^#1# Mult to Joker", --^3
                    "(Retriggers included)"
                }
            }, --art in progress
            bl_unik_blindside_effarcire = { --hiss tags and tech blinds will be needed, as well as those special +1 hand size when held blinds
                name = "Effarcire",
                text = {
                    "Hand Size",
                    "set to 1",
                    "Bet and Pair",
                    "not allowed"
                }
            }, --art in progress


            bl_unik_fill = {
                name = "The Fill",
                text = {
                    "All Nought cards",
                    "are debuffed",
                }
            },
            bl_unik_approval = {
                name = "The Approval",
                text = {
                    "All Cross cards",
                    "are debuffed"
                }
            },
            bl_unik_xchips_hater = {
                name = "The Hater",
                text = {
                    "Xchips and higher operations",
                    "become lower Mult operations", --in reference to "Xchips already exists, it's called mult", hence the effect.
                }
            },
            bl_unik_magician = {
                name = "The Magician",
                text = {
                    "If score exceeds #1#",
                    "redeem Magic Trick and",
                    "increase Playing Card",
                    "shop spawn rate by 3X"
                }
            },
            bl_unik_fuck_eternal_egg = {
                name = "Eternal Egg",
                text = {
                    "Open a Booster containing only",
                    "Eternal Rental Eggs on Blind Select",
                    "Skip it to Banish",
                    "a random Joker",
                }
            },
            bl_unik_hate_ball = {
                name = "Hate Ball",
                text = {
                    "If an 8 is not played",
                    "convert a random",
                    "Joker to 8 Ball",
                }
            },
            bl_unik_ravine = {
                name = "The Ravine",
                text = {
                    "After Play, gain Fuzzy",
                    "Disposable or Positive tag"
                }
            },
            bl_unik_crater = {
                name = "The Crater",
                text = {
                    "After Play, gain Triggering",
                    "Half or Corrupted tag"
                }
            },
            bl_unik_abyss = {
                name = "The Abyss",
                text = {
                    "After Play, gain Bloated",
                    "Limited Edition or Handcuffs tag"
                }
            },
            bl_unik_gun = {
                name = "The Gun",
                text = {
                    "All held Consumables",
                    "and discarded Cards",
                    "become Triggering",
                }
            },
            bl_unik_emerald_escalator = {
                name = "Emerald Escalator",
                text = {
                    "X1.2 Blind Size per",
                    "Joker trigger this Round",
                }
            },
            bl_unik_red_runner = {
                name = "Red Runner",
                text = {
                    "No hands will score until",
                    "a hand containing a",
                    "Straight is played",
                }
            },
            bl_unik_foul_flowerpot = {
                name = "Foul Flowerpot",
                text = {
                    "Create an eternal Flowerpot", 
                    "on Blind Selection",
                    "If hand does not contain",
                    "all scoring Spades, Clubs",
                    "Hearts and Diamonds cards",
                    "convert adjacent cards to Flowerpots",
                }
            },
            bl_unik_shitty_superposition={
                name = "Shitty Superposition",
                text = {
                    "Create an eternal Superposition", 
                    "on Blind Selection",
                    "If hand does not contain",
                    "a Straight and a scoring Ace",
                    "convert adjacent cards to Superpositions",
                }
            },
            bl_unik_epic_magic_trick = {
                name = "Pahataikuri", --Evil magician
                text = {
                    "If Magic Trick is not",
                    "redeemed, on Blind select, die", --will forcibly introdce magic trick voucher in store when blind is active.
                    "Magic Trick's card pool",
                    "is permanently multiplied",
                    "by X66 and voucher becomes Eternal",
                }
            },
            bl_unik_traitor = {
                name = "The Traitor",
                text = {
                    "Open a Baneful Buffoon",
                    "Pack containing Decaying",
                    "Detrimental Jokers",
                    "Skip it to Banish the",
                    "rightmost non-Eternal Joker",
                }
            },
            bl_unik_cursed = {
                name = "The Curse",
                text = {
                    "Open a Cursed Pack",
                    "Skip it to Banish",
                    "the leftmost",
                    "non-Eternal Joker"
                }
            },

            bl_cry_chromatic_fixed = {
                name = "The Chromatic",
                text = {
                    "First hand is added",
                    "to Blind Size",
                    "instead of score",
                }
            },
            bl_cry_vermillion_virus_fixed = {
                name = "Vermillion Virus",
                text = {
                    "Leftmost Joker",
                    "then next one to",
                    "it's right",
                    "replaced every hand",
                },
            },

            bl_unik_purple_pentagram={
                name = "Purple Pentagram",
				text = {
					"Create 2 Subpar and 2 Significant",
                    "Detriments on Blind Selection",
                    "for the Blind"
				},
            },
            bl_unik_indigo_icbm={
                name = "Indigo ICBM",
				text = {
					"Hands exceeding #1#",
                    "will not score",
				},
            },
            bl_unik_persimmon_placard={
                name = "Persimmon Placard",
				text = {
					"All cards are debuffed",
				},
            },
            --So I'll nerf it to debuff 4/5 of all Jokers (and also have a min 1 Joker remaining)
            bl_unik_black_bat={
                name = "Black Bat",
				text = {
					"#1# Jokers from the right",
                    "are debuffed"
				},
            },
            bl_unik_bigger_boo={
                name = "Bigger Boo",
				text = {
					"Create an eternal Ghost",
                    "on Blind Selection",
                    "and before each hand",
                    "convert Jokers adjacent",
                    "to each Ghost into Ghosts",
				},
            },
            bl_unik_red_rot={ --bos replacement for Bigger Boo, maybe have the hunter instantly explode when entering this blind as a secret.
                name = "Red Rot",
				text = {
					"Create an absolute Rot",
                    "on Blind Selection",
                    "and before each hand",
                    "convert Jokers adjacent",
                    "to each Rot into The Rot",
				},
            },
            bl_unik_raspberry_racket={
                name = "Raspberry Racket",
				text = {
					"Lose $25 per hand",
                    "if money below $25",
                    "hand will not score",
				},
            },
            bl_unik_white_wire={
                name = "White Wire",
				text = {
					"Play 1 hand with",
                    "0 discards",
				},
            },
            bl_unik_green_goalpost={
                name = "Green Goalpost",
				text = {
                    "Defeating this blind",
                    "will increase victory",
                    "requirements by 3 antes",
				},
            },
            bl_unik_green_goalpost_anticheat={ --Only appears if you somehow managed to avoid activating straddle and you have not won yet for lots of rounds. Has a (number of Green goalpost encounters)/10 to replace green goalpost, regardless of current round.
                name = "Pakotettumaalilinja", --Forced finishline: Activates straddle, sets victory requirements every1 ante (aka all blinds become finisher blinds) and increases ante by ^(number of Green goalpost encounters).
                text = {
                    "Activates Straddle,",
                    "set victory requirements",
                    "to ante 1 and increases ante",
                    "by ^#1#"
                }
            },
            --Rework:
            --You need to be in tension 33 to survive
            --Or must reroll total rerolls done this run^1.05 before this ante
            bl_unik_epic_artisan={
                name = "Artesialainenrakentaa", --literally artesian builds
				text = {
                    "Shop rerolls this ante increase",
                    "Blind requirements by ^#1#",
                    "If less than #2# rerolls are done this ante,", --"If done < 10 rerolls this ante,",
                    "On Blind Select, die", --"on Blind select, die",
                    "(Currently #3#)",
				},
            },
            bl_unik_epic_collapse={ --only appears if you have at least 5 stone cards in the deck
                name = "Romahtavatorni", --the collapsing tower
				text = {
                    "If played hand",
                    "contains a suit",
                    "or a rank, die",
				},
            },
            bl_unik_epic_box={
                name = "Murskauslaatikko", --the crushing box
				text = {
                    "Hand will not score",
                    "without having at least 60% of",
                    "owned Jokers be Common rarity",
				},
            },
            bl_unik_epic_cookie={
                name = "Pimeydenkeksi", --the cookie of darkness
                text = {
					"^#1# requirements every",
                    "click in this Ante",
                    "Skipping Blinds are banned",
                    "Destroy a random card per click,",
                    "-1 hand size every 8 clicks",
				},
                --maybe have a special interaction with White Lily Cookie (hmm dark enchantress)
            },
            bl_unik_epic_reed={
                name = "Tartunnanruoko", --Reed of infestation
				text = {
                    "If hand does not contain",
                    "scoring #1#, die", --2 random ranks accoring to your deck composition
				},
            },
            bl_unik_epic_decision={ -- Mortoninhaarukka: Morton's Fork, cause no matter what, all choices are bad. Created last due to the effort needed to create the entire "lartceps" set (baneful spectrals)
                name = "Mortoninhaarukka", -- Morton's Fork (Epic Decision)
                text = {
                    "On Blind Select,",
                    "Open an unskippable", 
                    "Lartceps Bundle Pack",
                },
            },
            bl_unik_epic_sand={
                name = "Juoksuhiekka", --quicksand
                text = {
                    "^2 Blind Size ",
                    "per tag held", 
                    "(Currently #1# Tag(s))"
                },
            },
            bl_unik_epic_height = {
                name = "Huipunkorkeus", --Height of the Summit
                text = {
                    "All scoring is added to the Blind Size",
                    "instead of Score until the final hand",
                    "+1 Hand if score is <= 0",
                    "Final Hand must be #1#",
                }
            },
            bl_unik_epic_miser={
                name = "Loputonahne", --endless miser
                text = {
                    "Next #1# Blinds must",
                    "be beaten back-to-back"
                }
            },
            bl_unik_epic_greed={ --
                name = "Ahneudenkirous", --Curse of greed
                text = {
                    "+1 Ante per $5 owned",
                }
            },
            bl_unik_epic_envy={
                name = "Kateellinenkuolema", --envious demise
                text = {
                    "^1.05 Blind Size per",
                    "Joker triggered",
                }
            },
            bl_unik_epic_beach_that_makes_you_old = {
                name = "Tuhlaamisenranta", --beach of wasting
                text = {
                    "Increase requirements by",
                    "2x per second spent this ante",
                    "Skipping blinds are banned",
                    "Every second, increase the rank of",
                    "a random held card by 1,",
                    "Aces are destroyed",
                    "Must play only Aces",
                }
            },
            bl_unik_epic_vice={ --The next 5 boss blinds become Epic+ Blinds (Vice excluded legendary blind restrictions still apply), increases by ^1.1, rounded up per each epic vice encountered.
                name = "Tukehtumisenpahe", --vice of suffocation
                text = {
                    "The next #1# Blinds",
                    "become Epic+ Blinds",
                    "(Tukehtumisenpahe Excluded)",
                }
            },
            bl_unik_epic_vader={ --Balatro goes kino
                name = "Telekineettinentyranni", --Telikinetic Tyrant (darth vader)
                text = {
                    "Set all statistics",
                    "of all mutable",
                    "Jokers to 0",
                } --Better get immutables going on.
            },
            bl_unik_epic_xenomorph_queen={ --1 in 4 chance drawn card is debuffed. If card contains undebuffed cards, die. --HARD COUNTERS DANDY --Balatro goes kino
                name = "Syövyttävämuukalainen", --Corrosive Alien
                text = {
                    "#1# in #2# chance",
                    "card is drawn debuffed",
                    "If played hand contains",
                    "undebuffed cards, die"
                }
            },
            bl_unik_epic_shackle={ --Reduce hand size by (number of empty joker slots x negative jokers owned) and destroy all negative jokers, cards and consumeables.
                name = "Kärsimyksenkahle", --Shackle of Suffering
                text = {
                    "Reduce hand size",
                    "and Joker slots by",
                    "(Empty Joker slots) + (Negative Jokers)", --LOLOLOLOLOLOL!
                    "then destroy all negative",
                    "Jokers and playing cards",
                    "including eternals",
                }
            },
            bl_unik_epic_nostalgic_pillar_flint = {
                name = "Epäpyhäfuusio", --The unholy fusion
                text = {
                    "Must play Straight Flushes",
                     --the hardest hand type to build, cannot force it as well.
                },
            },
            bl_unik_epic_confrontation = {
                name = "Uhankohtaaminen", --Confronting the menace (Epic Confrontation)
                text = {
                    "If any card held in hand",
                    "is not a face card, die",
                }
            },
            bl_unik_epic_jollyless = {
                name = "Ilotonmasennus",
                text = {
                    "Destroy all Jolly and M Jokers", --that includes jolly edition cards
                    "then destroy all cards in deck",
                    "that lack another with the",
                    "same rank and suit",
                }
            },
            bl_unik_epic_nemesis = { 
                name = "Äkillinen kuolema", --Sudden death; multiplayer exclusive "epic blind", only appears when both you and your opponent have 1 life each and it takes the place of Your Nemesis.
                text = {
                    "Play only 1 Hand",
                    "with 0 Discards",
                    "The loser dies",
                }
            },

            bl_unik_epic_bellows = {
                name = "Karjuntakuilu", --bellowing abyss
                text = {
                    "+4 Hand Size",
                    "+1 Ante per",
                    "card held on play",
                }
            },
            bl_unik_epic_bird = {
                name = "Petolintu", --bird of prey
                text = {
                    "Set all statistics of",
                    "all hands except",
                    "Straight Flush to -2",
                }
            },
            bl_unik_epic_claw = {
                name = "Verenvuotoinenkynsi", --bleeding claw
                text = {
                    "Discarded cards return to deck",
                    "Must only play cards that",
                    "have returned to deck",
                    "after discard twice",
                }
            },
            bl_unik_epic_steed = {
                name = "Epäpyhäratsu", --unholy steed
                text = {
                    "Banish a random Joker for",
                    "every card held in hand",
                    "on play, Eternals included",
                    "If no valid Jokers remaining, die",
                }
            },
            bl_unik_epic_neck = {
                name = "Murtunutkaula", --broken neck
                text = {
                    "Banish a random Joker for",
                    "every card played or",
                    "discarded, Eternals included",
                    "If no valid Jokers remaining, die",
                }
            },
            bl_unik_epic_toxin = {
                name = "Myrkyllinenjoutomaa", --toxic wasteland 
                text = {
                    "Play only 1 Hand type this round",
                    "First hand multiplies",
                    "the Blind Size instead",
                    "of adding to score"
                }
            },
            bl_unik_epic_straightforwardness = {
                name = "Tasainenviiva", --flatline
                text = {
                    "Base Chips and Mult",
                    "set to 0.01",
                    "All additive chip operations",
                    "become subtraction",
                }
            },
            bl_unik_epic_entanglement = {
                name = "Sotkeutunutmieli", --entangled mind
                text = {
                    "All but 1 card from each",
                    "suit drawn face-down",
                    "Must play exactly 4 cards",
                    "With at least 2 cards face-down",
                    "All cards must score",
                }
            },
            bl_unik_epic_steel={
                name = "Teräksinenterrori", --steel terror
                text = {
                    "Set Chips or Mult",
                    "to lower value",
                },
            },
            bl_unik_epic_spear = {
                name = "",
                text = {
                    "All cards played this Ante",
                    "are Ultradebuffed",
                    "Skipping Blinds are banned",
                    "Add Eternal and Ultradebuffed",
                    "to a random Joker on Play",
                }
            },  

            bl_unik_jaundice_jack = {
                name = "Jaundice Jack",
                text = {
                    "If a Jack is not",
                    "discarded before hand,",
                    "convert a random Joker",
                    "into Hit the Road",
				},
            },
            bl_unik_septic_seance = {
                name = "Septic Séance",
                text = {
					"Create an eternal Séance", 
                    "on Blind Selection",
                    "If hand is not a Straight Flush,",
                    "convert adjacent Jokers",
                    "into Séances",
				},
            },
            bl_unik_salmon_steps = { --literally the descending.
                name = "Salmon Steps",
                text = {
                    "Set Chips and Mult",
                    "operator to Addition",
                }
            },
            bl_unik_burgundy_brain = {
                name = "Burgundy Brain",
                text = {
                    "Must play #1# cards",
                    "All cards must score",
                }
            },
            bl_unik_bronze_bug = { --fuck you pair builds
                name = "Bronze Bug",
                text = {
                    "Destroy a random Joker",
                    "if hand does not contain",
                    "at least #1# scoring cards", --5 scoring cards
                    "(Eternals Included)",
                }
            },
            bl_unik_gabe_cant_count = {
                name = "Viridian Valve",
                text = {
                    "-1 Hand, -1 Discard, -1 Hand Size",
                    "All 3s are debuffed",
                    "Must not play 3 cards",
                    "Hand must not contain",
                    "a Three of a Kind",
                }
            },
            bl_unik_epic_whole = {
                name = "Syödäänkokonaisena", --Eaten Whole
                text = {
                    "Skipping Blinds are banned",
                    "If a hand contains a",
                    "rank previously played",
                    "this ante, die",
                }
            },
            bl_unik_epic_sink={
                name = "Uppokaivo", --Sinkhole
                text = {
                    "Half of Digits in Score is",
                    "added to Ante instead of Score",
                    "until #1# hand#<s>1# containing",
                    "a Flush are discarded",
                }
            },
            bl_cry_cube={ --I don't like cube being worse than lemon trophy. So I'll just nerf it to reduce mult by ^0.5 and blind size to be ^0.33. Still severe, but can be brute forced 
                name = "The Cube",
                text = {
                    "Mult is reduced",
                    "by ^0.33",
                },
            },
            bl_unik_epic_cube={ --an effect of this caliber should be an epic blind instead (literally chipzel challenge)
                name = "Kaaoksenkuutio", --Cube of chaos
                text = {
                    "Mult is set to <1",
                },
            },
            bl_unik_bigger_blind={
                name = "Bigger Blind", --no description, it does nothing
            },
            bl_unik_boring_blank={
                name = "Boring Blank",
                text = {
                    "Does nothing?", --yes, it really does nothing. To the point where chicot and luchador will sleep
				},
            },
            bl_unik_maroon_magnet={
                name = "Maroon Magnet",
				text = {
                    "+2 Hand Size",
					"Convert #1# in #2# unenhanced cards",
					"in deck to Steel cards",
                    "hand must not hold Steel cards",
				},
            },
            --All chips are added to ante for (Joker rarities owned)
            bl_unik_legendary_chamber={
                name = "Kidutuskammio", --The torture chamber (Legendary Chartreuse Chamber) (pokermon)
                text = {
                    "Multiply ante by",
                    "(Joker rarities owned)^0.5 per hand,",
                    "All scoring is added to",
                    "the Blind size instead of score",
                    "for the next (Joker rarities owned) hands",
                    "(Currently #1#, #2# hands)",
                },
            },
            bl_unik_legendary_horn = {
                name = "Kauhujensarvi", --Horn of horrors
                text = {
                    "All cards are",
                    "drawn face down",
                    "Hand must contain",
                    "a 3-of-a-Kind",
                }
            },
            bl_unik_legendary_magnet={
                name = "Murhaavamagneetti", --Murderous Magnet --nerfed to just not score to give more control
				text = {
                    "+6 Hand Size",
					"Add Red Seal Steel Kings",
					"equal to 3x cards in deck",
                    "Hand must not hold",
                    "or play Steel Cards",
				},
            },
            bl_unik_legendary_nuke={ --aka old nuke
                name = "Tuomiopäivänlaite", --doomsday device
                text = {
                    "If score exceeds",
                    "#1#, die",
                },
            },
            --Kiristysmaila: Extortion Racket
            bl_unik_legendary_racket={
                name = "Kiristysmaila", --Extortion Racket
				text = {
                    "Scored hand capped at #1#", --50%
					"Set money to -$666 per hand", --you gonna need lucky cards, wario or gold seals
                    "Hand will not score if money is",
                    "less than $666",
                    "If in debt after a hand, die",
				},
            },
            bl_unik_legendary_vessel={
                name = "Väkivaltainenalus", --Violent Vessel
				text = {
                    "Extremely high Blind Size",
					"If requirements reached",
                    "before last hand, die",
				},
            },
            bl_unik_legendary_trophy={
                name = "Häpeänpalkinto", --Trophy of Dishonor
				text = {
                    "If Mult, XMult or ^Mult",
					"is triggered during scoring, die",
				},  
            },            
            bl_unik_legendary_batman={
                name = "Kostonhimoinenvartija", --Vengeful Vigilante, blind size = 1
				text = {
                    "Hand will not score until",
                    "no jokers remain",
				},                  
            },
            bl_unik_legendary_sword={ --ortalab's silver sword on CRACK. X66.6 blind requirements as well and all burgulars are debuffed
                name = "Sadistinenmiekka", --Sadistic Sword
				text = {
                    "Play only 1 hand with 0 discards",
                    "X0.5 Hand Size",
                    "Extremely high Blind Size",
                    "",
				},  

            },
            --rework: Must only play the last (Current hands + 1) cards  from deck, none hand banned (currently 1), since turns out luck based tornado type is bad practice
            bl_unik_legendary_tornado={
                name = "Ylihuomenna", --Day after tomorrow
				text = {
                    "Must only play the last",
                    "(Current discards) cards", --+1 is a pity system designed to make it possible if you decide to do burgular. Very difficult but still possible.
                    "drawn from deck",
                    "(Currently #1#)",
				},                  
            },
            bl_unik_legendary_leaf={
                name = "Palavalehti", --Burning Leaf
				text = {
                    "Destroy all but 1", 
                    "random Joker",
                    "including eternals",
				},  
            },
            bl_unik_legendary_pentagram={
                name = "Kaaoksenvaltakunta",--WARHAMMER 40K WARP!
                text ={
                    "Convert 66.6% of owned Jokers",
                    "into Cursed Jokers, including",
                    "eternals and permaeternals",
                    "Every Joker has a 6 in 10 chance", 
                    "to convert into a Cursed Joker",
                    "before every hand",
                }
            },
            bl_unik_legendary_crown={ --Celeste's golden crown, but WORSE. Set requirements to highest score this run. Defeat this blind (number of hands) times, increase reqs by 2x after each defeat. If hands < 2, blind size is ^2 reqs.
                name = "Korruptionkruunu", --Corrupted Crown
                text ={
                    "Defeat this blind #1# time#2#",
                    "Set hands to 1 per attempt",
                    "Deck and discards not replenished",
                    "Per defeat, rescale blind to",
                    "highest score this run",
                }
            },
            --just like the actual gambling machine - Jacks or better
            bl_unik_video_poker={
                name = "Video Poker",
				text = {
                    "Hand Size fixed to 5",
					"Only 1 Discard per Hand",
                    "Must play all cards, High card is banned",
                    "Pairs must have scoring Jacks or better",
				},
            },
            --Edition related blinds
            bl_unik_bloon={
                name = "The Bloon",
                text = {
                    "Add Bloated to 2",
                    "random played cards and",
                    "rightmost Joker on play",
                }
            },
            bl_unik_smiley={
                name = "The Smiley",
                text = {
                    "All drawn cards",
                    "after first hand",
                    "become Positive",
                }
            },
            bl_unik_halved={
                name = "The Halved",
                text = {
                    "If hand contains >3 cards",
                    "add Half to a random Joker",
                    "and played card",
                }
            },
            bl_unik_fuzzy={
                name = "The Fuzzy",
                text = {
                    "#1# in #2# played", --3 in 5
                    "cards become Fuzzy",
                }
            },
            bl_unik_darkness={
                name = "The Darkness", --All uneditioned drawn cards become Corrupted; All owned Jokers become corrupted. Only appears if at least 2 jokers are editioned and at least 5 cards are editioned and endless only
                text = {
                    "All uneditioned Jokers", --Has legendary blind glitch FX cause pibby
                    "and cards in hand",
                    "are Corrupted after discard",
                }
            },
            bl_unik_the_replay={
                name = "The Replay",
				text = {
					"Repeats the previous",
                    "defeated blind",
				},
            },
            bl_unik_cookie={
                name = "The Cookie",
				text = {
					"+0.025x requirements every",
                    "click in this Ante",
				},
            },
            --If score exceeds 3x requirements, final boss blinds appear twice as often 
            bl_unik_vice={ --placeholder: manacle
                name = "The Vice",
				text = {
					"If score exceeds #1#",
                    "Showdown Blinds",
                    "will appear every #2#",
				},
            },
            --All consumeables and CCD cards are debuffed
            --Appears if you own at least 2 consumeables and
            --have >17 consumeables (bos *cough*)
            --Perkeo
            --Moonlight Cookie
            --Scratch
            --Observatory
            --At least 5 CCD cards in deck
            --All consumeables are debuffed

            --Epic consumer:
            --Turn 90% of cards in deck to CCD
            --Must use or all consumeables in inventory slot and no CCDs remain in deck/hand for hand to score (Excluding stuff like fusion, swabbie, artificer, etc...)
            bl_unik_consumer={
                name = "The Consumer",
				text = {
					"All consumeables",
                    "are debuffed",
				},
            },
            bl_unik_the_petard={
                name = "The Petard",
				text = {
					"If blind disabled, die",
				},
            },
            bl_unik_the_jollyless={
                name = "The Jollyless",
				text = {
					"All M Jokers and Jolly",
                    "Cards are debuffed",
                    "No pairs",
				},
            },
            bl_unik_the_poppy={
                name = "The Poppy",
				text = {
					"Hands exceeding #1#",
                    "will be multiplied",
                    "by 0.1x",
				},
            },
            bl_unik_collapse={
                name = "The Collapse",
				text = {
					"All Rankless and Suitless",
					"cards are debuffed",
				},
            },
            --exclusive to plasma deck or if you have sync catalyst
            bl_unik_sync_catalyst_fail={
                name = "The Leak",
				text = {
					"Chips and Mult are",
					"no longer balanced",
				},
            },
            bl_unik_artisan_builds={
                name = "The Artesian",
				text = {
					"Shop rerolls in this ante",
					"increase blind requirements",
                    "by +0.5x",
				},
            },
            bl_unik_wart = {
                name = "The Wart",
                text = {
                    "Creates a Subpar",
                    "Detriment on",
                    "Blind Selection"
                }
            },
            bl_unik_junction = {
                name = "The Junction",
                text = {
                    "Create a Baneful Pack containing",
                    "Significant Detriment cards",
                    "Skip it to destroy a random Joker",
                }
            },
            bl_unik_horde = {
                name = "The Horde",
                text = {
                    "Create a Mega Baneful Pack",
                    "containing Subpar Detriment cards",
                    "Skipping will Banish the Leftmost",
                    "Destructible Joker",
                }
            },
            bl_unik_puce_portal = {
                name = "Puce Portal",
                text = {
                    "Create an unskippable",
                    "Mega Baneful Pack containing",
                    "Severe Detriment cards",
                }
            }
 
        },
        --akioyoris shennanngians
        DescriptionDummy={
            dd_unik_all_unskippable_blinds={
                name = "Unskippable Ante",
                text={
                    "All blinds this ante",
                    "are unskippable",
                }
            },
            dd_unik_epic_blind={
                name = "Epic Blind",
                text={
                    "{C:red}You've should not",
                    "{C:red}have overshot...",
                }
            },
           dd_unik_legendary_blind={
                name = "Legendary Blind",
                text = {
                    "{C:unik_eye_searing_red}HELL AWAITS YOU...",
                }
            },
            dd_unik_blindside_ancient_blind = {
                name = "Ancient Joker",
                text = {
                    "Not to be confused with the",
                    "other {C:attention}Ancient Joker{},",
                    "these {C:unik_ancient}Cute Characters{}",
                    "{C:unik_eye_searing_red}will likely kill you",
                    "Shouldn't have {C:attention}overshot{} too much in",
                    "the first place..."
                }
            },
            dd_unik_blindside_cursed_blind = {
                name = "Cursed Joker",
                text = {
                    "{C:attention}Potentially helpful",
                    "Jokers for you",
                }
            },
            dd_unik_blindside_exotic_blind = {
                name = "Exotic Joker",
                text = {
                    "{C:unik_eye_searing_red}They came from Cryptid",
                    "{C:unik_eye_searing_red}to turn you into",
                    "{C:unik_eye_searing_red}nothing but crushed flesh and bone..."
                }
            }
            -- dd_akyrs_instant_death_risk={
            --     name = "Instant Death Risk",
            --     text = {
            --         "{C:red}You could straight",
            --         "{C:red}up die immediately",
            --     }
            -- }
        },
        Detriment = {
            detr_unik_border_wall = {
                name = 'Border Wall',
                text={
                    {
                         "{C:red}X#1#{} Blind size",
                    },
                    {
                         "{C:red}Self destructs{} when scoring", 
                        "above {C:attention}#2#x{} Blind requirements or",
                        "when facing {C:unik_wall_color}The Wall{}",    
                    },
                },                 
            },
            detr_unik_autocannibalism = {
                name = 'Esophagus Now',
                text={
                    {
                        "Create an {C:unik_eternal}Eternal {C:unik_detriment}Depleted{} decrementing food Joker",
                    },
                    {
                        "Add {C:unik_eternal}Eternal{} and {C:unik_detriment}Depleted{} to new and",
                        "existing decrementing food Jokers,",
                        "set values to {C:attention}self destruct values{} and",  
                        "moves them to the {X:unik_detriment,C:white}Detriment{} card area", 
                    },
                    {
                        "{C:red}Self destructs{} if none of above Jokers are owned",
                    },
                       
                },                 
            },
            detr_unik_impound_notice = {
                name="Impound Notice",
                text={
                    {
                         "{X:mult,C:white}X#1#{} Mult",
                        "{C:red}Impounds{} a random Joker on spawn",
                    },
                    {
                        "{C:attention}Sell{} to remove {C:red}Impounded{} from Joker",
                        "Selling costs {X:money,C:white}X#2#ln(x+1){} the total",
                        "{C:attention}selling price{} of {C:red}Impounded{} Joker",
                    },
                    {
                        "{C:inactive}({X:mult,C:white}X#3#{} {C:inactive}Mult and costs",
                        "{C:inactive}{C:money}$#4#{C:inactive} to sell instead",
                        "{C:inactive}if {C:red}no{C:inactive} valid Joker owned)"
                    },
                   
                    
                }
            },
            detr_unik_broken_scale = {
                name = 'Broken Scale',
                text = {
                    {
                        "Scaling {C:attention}Jokers",
                    "scale {C:red}1/3 as fast{}",
                    },
                    {
                        "{E:2,C:red}Self destructs{}",
					"after {C:attention}#2#{} rounds",
                    "{C:inactive}(Currently {C:attention}#1#/#2#{C:inactive} rounds){}",
                    },
                    
                    
                }
            },
            detr_unik_handcuffs = {
                name = 'Handcuffs',
                text={
                    {
                        "{C:red}#2#{} hand size",
                    },
                    {
                        "{E:2,C:red}Self destructs{} when hand", 
                    "size is {C:attention}above #3#{}, {C:attention}below #4#{} or",
                    "when facing {C:unik_manacle_color}The Manacle{}",  
                    },                 
                }, 
            },
            detr_unik_robert = {
                name = "Robert",
                text = {
                    {
                        "{C:green}#1# in #2#{} chance card is",
                        "drawn {C:red}face-down{}",
                        
                    },
                    {
                        "{E:2,C:red}Self destructs{} when a hand", 
                        "containing {C:attention}#3#{} or more scoring",
                        "{C:red}face-down{} cards is played",
                        "or when facing {C:unik_wheel_color}The Wheel{}",
                    },
                }
            },
            detr_unik_bloodprint = {
                name = "Bloodprint",
                text = {
                    {
                        "{C:attention}Copies{} the effect",
                        "of a random {X:unik_detriment,C:white}Detriment",
                        "when possible",
                    },
                    {
                        "If already copying, {C:attention}changes",
                        "copied {X:unik_detriment,C:white}Detriment{}",
                        "at end of round",
                        "{C:inactive,s:0.8}(Immediately changes if copied",
                        "{C:inactive,s:0.8}card is destroyed)"
                    },
                    {
                        "E:2,C:red}Self destructs{} if not copying",
                        "anything for {C:attention}#1# consecutive{} round#<s>1#"
                    }
                }
            },
            detr_unik_hook_n_discard = {
                name="Hook n' Discard",
                text={
                    {
                        "Discards {C:attention}2{} {C:attention}random{} cards per hand",
                    },
                    {
                        "{C:red}Self destructs{} after {C:attention}#1#{} {C:attention}consecutive{}",
                        "discards with only {C:attention}2{} cards",
                        "or when facing {C:unik_hook_color}The Hook{}",      
                        "{C:inactive}(Currently {C:attention}#3#{C:inactive} discard#<s>1#)",
                    },
                    
                }
            },
            
            detr_unik_ = {
                name = "",
                text = {
                    {
                        "{C:red}Debuffs{} {C:attention}#1#{} random",
                        "scoring card",
                    },
                    {
                        "{E:2,C:red}Self destructs{} after playing",
                        "{C:attention}#2#{} hand#<s>2# containing",
                        "at least {C:attention}#3#{} {C:red}Debuffed{} card#<s>3#"
                    }
                }
            },
            detr_unik_decaying_tooth = {
                name = "Decaying Tooth",
                text = {
                    {
                        "{C:red}Lose {C:gold}$#1#{} per card played",
                    },
                    {
                        "{E:2,C:red}Self destructs{} after earning",
                        "at least {C:gold}$#2#{} in a hand or",
                        "when facing {C:unik_tooth_color}The Tooth{}",
                    },
                }
            },
            detr_unik_turd_sandwich = {
                name = "Turd Sandwich",
                text = {
                    {
                        "{C:mult}#1#{} Mult and",
                        "{X:mult,C:white}X#2#{} Mult"
                    },
                    {
                        "{C:mult}+#3#{} Mult and",
                        "{X:mult,C:white}+X#4#{} Mult per",
                        "card {C:attention}discarded"
                    },
                    {
                        "{E:2,C:red}Self destructs{} at",
                        "{X:mult,C:white}X#5#{} Mult"
                    }
                }
            },
            detr_unik_giant_douche = {
                name = "Giant Douche",
                text = {
                    {
                        "{X:mult,C:white}X#1#{} Mult if", --X0.35
                        "{C:red}Discards{} are above {C:attention}#2#"
                    },
                    {
                        "{C:red}Debuffs{} drawn cards after",
                        "a {C:red}Discard{} is used"
                    },
                    {
                        "{E:2,C:red}Self destructs{} after playing",
                        "a winning hand containing",
                        "{C:attention}only{} {C:red}debuffed{} cards"
                    }
                }
            },
            detr_unik_middle_finger = {
                name = "Middle Finger",
                text = {
                    {
                        "{C:attention}Middlemost{} scoring card",
                        "gives {C:chips}#1#{} Chips and",
                        "{X:mult,C:white}X#2#{} Mult when scored"
                    },
                    {
                        "{E:2,C:red}Self destructs{} if",
                        "the middlemost card is",
                        "{C:red}Debuffed{} in {C:attention}#3#{} hand#<s>3#"
                    },
                    {
                        "{C:inactive}(Currently {C:attention}#4#/#3# {C:inactive}Hand#<s>3#)"
                    }
                }
            },
            detr_unik_monster_spawner = {
                name = "Monster Spawner",
                text = {
                    {
                        "Create {C:attention}#1#{} random {X:unik_detriment,C:white}Detriment#<s>1#{}",
                    "at end of {C:attention}Boss Blind", 
                    },
                    {
                        "{C:red}Self destructs{} after",
                    "creating {C:attention}#2#{} {X:unik_detrimental,C:white}Detriment#<s>2#{}",
                    "{C:inactive}(Currently {C:attention}#3#/#2#{C:inactive} {X:unik_detrimental,C:white}Detriment#<s>2#{C:inactive})",
                    },
                }
            },

            --subpar
            detr_unik_poop = {
                name = "Poop",
                text = {
                    {
                        "{C:mult}#1#{} Mult"
                    },
                    {
                        "{E:2,C:red}Self destructs{}",
                        "after using {C:attention}#2#{}",
                        "{C:red}Discard#<s>2#"
                    },
                    {
                        "{C:inactive}(Currently {C:attention}#3#/#2# {C:inactive}Discard#<s>2#)"
                    }
                }
            },
            detr_unik_breathalyzer = {
                name = "Breathalyzer",
                text = {
                    {
                        "{C:red}#1#{} Discard"
                    },
                    {
                        "{E:2,C:red}Self destructs{}",
                        "after {C:attention}#2# consecutive",
                        "round#<s>2# without using",
                        "a {C:red}Discard"
                    },
                    {
                        "{C:inactive}(Currently {C:attention}#3#/#2# {C:inactive}Round#<s>2#)"
                    }

                }
            },
            detr_unik_inflation = {
                name = "Inflation",
                text = {
                    {
                        "Shop prices are",
                        "{C:red}increased{} by {C:money}$#1#",
                    },
                    {
                        "{E:2,C:red}Self destructs{} after",
                        "{C:attention}skipping #2#{} Blind#<s>2#",
                    },
                    {
                        "{C:inactive}(Currently {C:attention}#3#/#2# {C:inactive}Blind#<s>2# skipped)"
                    }
                }
            },
            detr_unik_office_drone = {
                name = "Office Drone",
                text = {
                    {
                        "{C:chips}#1#{} Chips",
                        "if played hand is the",
                        "{C:attention}most played hand",
                    },
                    {
                        "{E:2,C:red}Self destructs{} after",
                        "{C:red}not{} playing the",
                        "{C:attention}most played hand",
                        "{C:attention}#2#{} time#<s>2# {C:attention}consecutively",
                    },
                    {
                        "{C:inactive}(Currently {C:attention}#3#/#2# {C:inactive}Hand#<s>2#)"
                    }

                }
            },
            detr_unik_dingo_fence = {
                name = "Dingo Fence",
                text = {
                    {
                        "{C:red}X#1#{} Blind size",
                    },
                    {
                        "{E:2,C:red}Self destructs{} after {C:attention}#2#{}",
                        "{C:attention}consecutive{} round#<s>2# with",
                        "{C:attention}0{} {C:blue}hands{} remaining"
                    },
                    {
                        "{C:inactive}(Currently {C:attention}#3#/#2# {C:inactive}Hand#<s>2#)"
                    }
                }
            },
            detr_unik_blind_booster = {
                name = "Blind Pack",
                text = {
                    {
                        "{C:attention}Booster Packs{} are",
                        "created {C:red}Face-down"
                    },
                    {
                        "{C:green}#3# in #4#{} Cards",
                        "in {C:attention}Booster Packs{} are",
                        "created {C:red}Face-down",
                        "{C:inactive,s:0.7}(Jokers excluded)"
                    },
                    {
                        "{E:2,C:red}Self destructs{} after",
                        "{C:red}not{} skipping",
                        "{C:attention}#1# consecutive{} Booster Pack#<s>1#"
                    },
                    {
                        "{C:inactive}(Currently {C:attention}#2#/#1# {C:inactive}Booster#<s>2#)"
                    }
                    
                }
            },
            detr_unik_abstraction = {
                name = "Abstraction",
                text = {
                    {
                        "{C:chips}#1#{} Chips for",
                        "each {C:attention}Joker{} held",
                        "{C:inactive}(Currently {C:chips}#2#{C:inactive} Chips)"
                    },
                    {
                        "{E:2,C:red}Self destructs{} after",
                        "{C:red}destroying{} {C:attention}#3#{} Joker#<s>3#",
                        
                    },
                    {
                        "{C:inactive}(Currently {C:attention}#4#/#3# {C:inactive}Joker#<s>3#)"
                    }
                }
            },
            detr_unik_broken_hourglass = {
                name = "Broken Hourglass",
                text = {
                    {
                        "{C:money}-$#1#{} whenever",
                        "a {C:red}Discard{} is used"
                    },
                    {
                        "{E:2,C:red}Self destructs{}",
                        "after {C:attention}#2#{} round#<s>2# ",
                        "without using {C:red}Discards",
                    },
                    {
                        "{C:inactive}(Currently {C:attention}#3#/#2# {C:inactive}Round#<s>2#)"
                    }
                }
            },
            detr_unik_emphoso = {
                name = "Emphoso",
                text = {
                    {
                        "Scored {C:attention}Face Cards",
                        "give {C:mult}#1#{} Mult"
                    },
                    {
                        "{E:2,C:red}Self destructs{} after holding ",
                        "at least {C:attention}#2#{} {C:attention}King#<s>2#{},{C:attention} Queen#<s>2#{}",
                        "or {C:attention}Jack#<s>2#{} at the end of round",
                    }
                }
            },
            detr_unik_flock_camera = {
                name = "Flock Camera",
                text = {
                    {
                        "{C:mult}#1#{} Mult if",
                        "{C:attention}Poker Hand{} has already",
                        "been played this round"
                    },
                    {
                        "{E:2,C:red}Self destructs{} after playing",
                        "the same {C:attention}Poker Hand{}",
                        "{C:attention}#2# Consecutive{} time#<s>2#"
                    },
                    {
                        "{C:inactive}(Currently {C:attention}#4# {C:attention}#3#/#2# {C:inactive}Time#<s>2#)"
                    }
                }
            },
            detr_unik_meteor_shower = {
                name = "Meteor Shower",
                text = {
                    {
                        "{C:red}Levels down{} #1# random",
                        "{C:attention}Poker Hand#<s>1#{} when",
                        "Blind is selected"
                    },
                    {
                        "{E:2,C:red}Self destructs{} after playing",
                        "a level {C:attention}#2#{} or lower",
                        "{C:attention}Poker Hand #3#{} time#<s>3#"
                    },
                    {
                        "{C:inactive}(Currently {C:attention}#4#/#3# {C:inactive}Hand#<s>3#)"
                    }
                }
            },
            detr_unik_straightjacket = {
                name = "Straightjacket",
                text = {
                    {
                        "{C:chips}#1#{} Chips if",
                        "hand does {C:red}not{} contain",
                        "a {C:attention}Straight"
                    },
                    {
                        "{E:2,C:red}Self destructs{} after",
                        "playing a hand containing",
                        "a {C:attention}Straight Flush"
                    }
                }
            },

            --severe
            detr_unik_ransomware = {
                name = "Ransomware",
                text = {
                    {
                        "All Jokers are {C:red}Ransomed",
                    },
                    {
                        "{B:1,C:white,s:0.8}Activated Ability",
                        "Use to {C:attention}remove sticker{}",
                        "from a random Joker",
                        "{C:attention}Use cost{} is {X:money,C:white}X#1#", --X0.4, so having like 5 jokers requires you to pay up x2 your money.
                        "your money when obtaining",
                        "this {X:unik_detriment,C:white}Detriment",
                    },
                    {
                        "If held after {C:attention}#2#{} Round#<s>2#",
                        "{C:red}Banish{} remaining {C:red}Ransomed{}",
                        "Jokers and {E:2,C:red}Self destruct{}",
                        "{E:2,C:red}Self destructs{} if no",
                        "{C:red}Ransomed{} Jokers remain",
                    },
                }
            },
            detr_unik_dismemberment = {
                name = "Dismemberment",
                text = {
                    {
                        "{C:red}#1#{} Hand#<s>1#", -- -1 hand
                        "{C:red}#2#{} Play Selection Limit",-- -1 selection limit'
                        "{C:red}#3#{} Hand Size",-- -1 selection limit'
                    },
                    {
                        "{E:2,C:red}Self destructs{} after",
                        "adding {C:attention}#4#{} Playing Cards",
                        "to the deck"
                    },
                    {
                        "{C:inactive}(Currently {C:attention}#5#/#4# {C:inactive}Card#<s>4#)"
                    }
                }
            },
            detr_unik_intruder = {
                name = "Intruder",
                text = {
                    {
                        "{C:mult}+#1#{} Mult"
                    },
                    {
                        "Is added to {C:attention}Joker{} slots",
                        "{C:red}Destroys{} {C:attention}random{} Jokers",
                        "until there is room",
                    },
                    {
                        "{E:2,C:red}Self destructs{} after "
                    },
                }
            },
            detr_unik_blacklist = { --it targets your most played ranks, subsequent ones depending on which ones are alraedy targeted will be targeted
                name = "Blacklist",
                text = {
                    {
                        "Hand will {E:1,C:red}not{} score if",
                        "a {C:attention}#3#{} is played or held"
                    },
                    {
                        "{E:2,C:red}Self destructs{} if no",
                        "{C:attention}#3#s{} are in deck"
                    },
                }
            },
            detr_unik_perishable_in_a_bottle = { --rework: applies perishable on the rightmost Joker without perishable sticker on at the end of the round, self destructs when a joker perishes.
                name = "Perishable in a Bottle",
                text = {
                    {
                        "Applies {C:unik_perishable}Perishable{} on the",
                        "{C:attention}leftmost{} Joker without",
                        "{C:unik_perishable}Perishable{} sticker at the",
                        "end of the round"
                    },
                    {
                        "{E:2,C:red}Self destructs{} if a",
                        "Joker {C:red}Perishes",
                    }
                }
            },
            detr_unik_wildfire = {
                name = "Wildfire",
                text = {
                    {
                        "{C:attention}All {C:attention}Enhanced{} cards are {C:red}debuffed{}", 
                    },
                    {
                        "{E:2,C:red}Self destructs{} when less than", 
                        "{C:attention}#1#{} {C:attention}Enhanced{} Card#<s>1# remain in deck",
                        "{C:inactive}(Currently {C:attention}#2#{C:inactive} {C:attention}Enhanced Card#<s>2#{C:inactive})",
                    },
                }
            },
            detr_unik_wildfire_bunc = {
                name = "Wildfire",
                text = {
                    {
                        "{C:attention}All {C:attention}Enhanced{} cards are {C:red}debuffed{}", 
                    },
                    {
                        "{E:2,C:red}Self destructs{} when less than", 
                        "{C:attention}#1#{} {C:attention}Enhanced{} Card#<s>1# remain in deck",
                        "or when facing {C:unik_flame_color}The Flame{}",      
                        "{C:inactive}(Currently {C:attention}#2#{C:inactive} {C:attention}Enhanced Card#<s>2#{C:inactive})",
                    },
                }
            },
            detr_unik_incinerator = {
                name = "Incinerator",
                text = {
                    {
                        "{C:red}Destroys{} the rightmost",
                        "destructible Joker when",
                        "{C:attention}Blind is selected"
                    },
                    {
                        "{E:2,C:red}Self destructs{} after",
                        "{C:attention}selling{} #1# Joker#<s>1#"
                    },
                    {
                        "{C:inactive}(Currently {C:attention}#2#/#1# {C:inactive}Joker#<s>1# sold)"
                    }
                }
            },
            
            detr_unik_happiness_is_mandatory = {
                name = "Happiness is Mandatory",
                text = {
                    {
                        "Add {C:unik_shitty_edition}Positive{} to a",
                        "random Joker when obtained"
                    },
                    {
                        "Add {C:unik_shitty_edition}Positive{} to a random",
                        "played card per hand",
                    },
                    {
                        "{C:red,E:2}Self destructs{} after playing",
                        "{C:attention}#1#{} scoring {C:unik_shitty_edition}Positive{} card#<s>1#",
                        "{C:inactive,s:0.6}Happiness is mandatory. Failure to be happy is treason.{}",
                    },

                }
            },
            detr_unik_xchips_hater = {
                name = "XCHIPS IS NOT VANILLA!1!11!1!!!",
                text = {
                    {
                        "{X:chips,C:white}XChips{}, {X:unik_echips,C:white}^Chips{}, etc... cards and Jokers",
                         "will {C:red}not trigger{} and are {C:red}destroyed{} instead",
                    },
                    {
                        "{C:red}Self destructs{} after {C:attention}#1#",
                        "{C:attention}consecutive{} rounds without",
                        "attempted {X:chips,C:white}XChips{}, {X:unik_echips,C:white}^Chips{}, etc... triggers",
                        "{C:inactive}(Currently {C:attention}#2#{C:inactive})",
                    },
                }
            }
        },
        Edition={            
            e_unik_positive={
                name="Positive",
                text={
                    "{C:red}#1#{} Joker slot",
                },
            },
            e_unik_positive_consumable={
                name="Positive",
                text={
                    "{C:red}#1#{} consumable slot",
                },
            },
            e_unik_positive_playing_card={
                name="Positive",
                text={
                    "{C:red}#1#{} hand size",
                },
            },
            e_unik_bloated={
                name="Bloated",
                text={
                    "{C:green}#1# in #2#{} chance card is",
                    "{E:2,C:red}destroyed{} on trigger",
                    "{C:attention}bypassing{} {C:unik_eternal}Eternals{}",
                }
            },
            e_unik_bloated_consumeable={
                name="Bloated",
                text={
                    "{C:green}#1# in #2#{} chance card",
                    "does {E:2,C:red}nothing{} on use",
                }
            },
            e_unik_fuzzy = {
				name = "Fuzzy",
				text = {
					"{E:2,C:red}??????{}",
				},
			},
            e_unik_corrupted = {
				name = "Corrupted",
				text = {
					"{X:unik_emult,C:white}^#1#{} Mult",
                    "{X:unik_echips,C:white}^#2#{} Chips",
                    "when triggered or held",
				},
			},
            e_unik_halfjoker = {
                name = "Half",
                text = {
                    "Card is {E:2,C:red}debuffed{} in scoring",
                    "when {C:attention}4 or more{} cards",
                    "are played or selected",
                }
            },
            e_unik_steel = {
				name = "Steel",
				text = {
					"{X:mult,C:white}X#1#{} Mult",
					"when held in hand",
				},
			},
            e_unik_steel_consumeable = {
				name = "Steel",
				text = {
					"{X:mult,C:white}X#1#{} Mult",
					"when held in",
                    "consumeables",
				},
			},
            e_unik_steel_joker = {
				name = "Steel",
				text = {
					"{X:mult,C:white}X#1#{} Mult",
                    "if Joker has",
                    "{C:red}not {C:attention}triggered{}",
                    "during scoring",
				},
			},
            e_unik_shining_glitter = {
                name = "Glittergrid",
				text = {
					"{X:chips,C:white}X#1#{} Chips",
				},
            },
            e_cry_fragile_fixed = {
				name = "Fragile",
				label = "Fragile",
				text = {
					"{C:white,X:mult} X#3# {} Mult",
					"{C:green}#1# in #2#{} chance this",
					"card is {C:red}destroyed",
					"when triggered",
					"{C:inactive}Unriggable{}",
				},
			},
        },
        Enhanced={
            m_unik_namta = {
                name = "Namta Card",
                text = {
                    "Has no rank or suit",
                    "{X:unik_void_color,E:2,C:red}^#3#{} Blind Size if held",
                    "Create a {X:unik_lartceps_inverse,C:unik_lartceps1}Lartceps{} card",
                    "when scored, then",
                    "{C:red,E:2}Self Destruct{}",
                }
            },
            m_unik_pink = {
                name = "Pink Card",
                text = {
                    "Chips {X:chips,C:white}Xlog_#1#(Chips){} ", --^1.07 Chips, considered a 7 and it's own suit. Destroyed if played with anything rank other than a 7.
                    "Considered a {C:attention}7{}",
                    "and it's {C:attention}own suit{}",
                    "{C:red,E:2}Destroyed{} if played",
                    "with anything",
                    "other than {C:attention}7s{}",
                }
            },
            m_unik_green = {
                name = "Green Card",
                text = {
                    "{C:mult}+#1#{} Mult",
                    "{X:mult,C:white}Xlog_#2#(Mult){}",
                    "Considered a {C:clubs}#3#{}",
                    "and it's {C:attention}own rank{}",
                    "{C:red,E:2}Destroyed{} if played",
                    "with anything",
                    "other than {C:clubs}#4#{}",
                }
            },
            m_unik_dollar = { --dollar cards. Earn +$2 when scored
                name = "Dollar Card",
                text = {
                    "{C:money}+$#1#{} when scored"
                }
            },
            m_unik_bill = {
                name = "Bill Card",
                text = {
                    "{C:money}+$#1#{} when scored",
                    "Increase this by {C:money}+$#2#{}",
                    "per {C:attention}Bill Card{} in",
                    "scoring hand",
                }
            },
            m_unik_timber = {
                name = "Timber Card",
                text = {
                    "{X:mult,C:white}X#1#{} Mult", --X1.5 mult
                    "Mult {X:mult,C:white}Xlog_#2#(Mult){}", --Xlog_50 Mult
                    "{C:green}#3# in #4#{} chance card", --1 in 4 chance
                    "is {C:red,E:2}destroyed{} after scoring",
                }
            },
            m_unik_concrete = {
                name = "Concrete Card",
                text = {
                    "{X:Chips}X#1#{} Chips",
                    "No Rank or Suit",
                }
            },
            m_wild={
                name="Wild Card",
                text={
                    "Considered {C:attention}any suit",
                    "{C:attention}Immune{} to {C:red,E:2}debuffs"
                },
            },

            --Blindside blinds
            m_unik_blindside_blossom = {
                name = "The Blossom",
                text = {
                    {
                        "{X:red,C:white}Red{} {X:dark_edition,C:white}Faded{}",
                        "While {C:attention}held in hand{},",
                        "{C:unik_copper}Rescore {C:attention}first{} scoring",
                        "Blind {C:attention}#1#{} times",
                    },


                }
            },
            m_unik_blindside_blossom_upgraded = {
                name = "The Blossom",
                text = {
                    {
                        "{X:red,C:white}Red{} {X:dark_edition,C:white}Faded{}",
                        "While {C:attention}held in hand{},",
                        "{C:unik_copper}Rescore {C:attention}first{} and {C:attention}last{}",
                        "scoring Blinds {C:attention}#1#{} times",
                    },


                }
            },
            m_unik_blindside_halved = {
                name = "The Halved",
                text = {
                    {
                    "{X:chips,C:white}Blue{}",
                    "{C:mult}+#1#{} Mult",
                    },
                    {
                    "{C:red}Debuffed{} if played",
                    "more than {C:attention}#2#{} Blinds",
                    },


                }
            },
            m_unik_blindside_descending = {
                name = "The Descending",
                text = {
                    {
                        "{X:purple,C:white}Purple{} {X:chips,C:white}Blue{}",
                        "Sets Joker {C:attention}operator{} to",
                        "{C:dark_edition}addition{} for the round",    
                        "then {C:attention}multiplies{} Joker {C:mult}Mult",
                        "by {C:attention}1/4{} of Joker {C:chips}Chips",
                        "{C:inactive}(Only if not already addition)"
                    },
                    {
					"{C:red,E:1}Self-Debuffing{} with a",
					"{C:green}#2# in #3#{} chance",
                    },
                    {
                    "{C:attention,E:1}Burns{} on success",
                    },
                }
            }, 
            m_unik_blindside_catterfly = {
                name = "The Catterfly",
                text = {
                    {
                        "{X:purple,C:white}Purple{}",
                        "When played, gains",
                        "{X:chips,C:white}X#2#{} Chips when",
                        "{C:chips}Chips{}, {X:chips,C:white}XChips{},",
                        "{X:unik_echips,C:white}^Chips{}, etc... trigger",
                        "{C:attention}once{} during hand",
                        "{C:inactive}(Itself excluded)",
                    },
                    {
                    "{C:inactive}(Currently {X:chips,C:white}X#1#{C:inactive} Chips)",
                    },
                }
            },
            m_unik_blindside_kitsune = {
                name = "The Kitsune",
                text = {
                    {
                        "{X:blue,C:white}Blue{}",
                        "{X:chips,C:white}X#1#{} Chips when",
                        "{C:attention}held in hand",
                    },
                    {
                        "{X:chips,C:white}+X#2#{} Chips when",
                        "a Blind is scored"
                    },
                    {
                        "{C:green}Retained"
                    }
                }
            },
            m_unik_blindside_prince = {
                name = "The Prince",
                text = {
                    {
                        "{X:red,C:white}Red{}",
                        "{C:mult}+#1#{} Mult",
                    },
                    {
                        "Creates a {C:attention}Dethroning",
                        "tag if in scoring hand",
                    },
                    {
                        "{C:attention}Burns"
                    }

                }
            },
            m_unik_blindside_prince_upgraded = {
                name = "The Prince",
                text = {
                    {
                    "{X:red,C:white}Red{}",
                    "{C:mult}+#1#{} Mult",
                    },
                    {
                        "Creates {C:attention}#2# {C:attention}Dethroning",
                        "tag#<s>2# if in scoring hand",
                    },
                    {
                        "{C:attention}Burns"
                    }

                }
            },
            m_unik_blindside_gun = {
                name = "The Gun",
                text = {
                    {
                    "{X:money,C:white}Yellow{}",
                    "{X:mult,C:white}X#1#{} Mult",
                    },
                    {
                    "{C:green}#2# in #3#{} chance to",
                    "{C:attention}Play{} selected Blinds",
                    "when selected"
                    },


                }
            },
            m_unik_blindside_bloon = {
                name = "The Bloon",
                text = {
                    {
                        "{X:red,C:white}Red{}",
                        "{X:mult,C:white}X#1#{} Mult",
                    },
                    {
                        "{C:green}#2# in #3#{} chance to",
                        "be {C:red}Destroyed{}",
                        "after scoring"
                    }

                } 
            },
            m_unik_blindside_stop = {
                name = "The Stop",
                text = {
                    {
                        "{X:red,C:white}Red{}",
                        "{X:mult,C:white}X#1#{} Mult",
                    },
                    {
                        "{C:red}Debuffs{} all scoring",
                        "blinds without",
                        "{X:red,C:white}Red{} Hue"
                    }


                } 
            },
            m_unik_blindside_trade = {
                name = "The Trade",
                text = {
                    {
                        "{X:money,C:white}Yellow{}",
                        "When {C:red}Discarded{},",
                        "earn {C:money}$#2#{} and",
                        "{C:red}destroys{} {C:attention}#1#{} selected",
                        "Blind#<s>1# to the right",
                    },
                    {
                        "{C:attention,E:1}Burns{} on success",
                    }

                    
                }
            },
            m_unik_blindside_cliff = {
                name = "The Cliff",
                text = {
                    {
                        "{X:dark_edition,C:white}Faded{}",
                        "Before scoring",
                        "create {C:attention}#1#",
                        "random {C:attention}Tag#<s>1#",
                    },

                }
            },

            m_unik_blindside_chromatic = {
                name = "The Chromatic",
                text = {
                    {
                        "{X:purple,C:white}Purple{}",
                        "{X:mult,C:white}X#1#{} Mult",
                        "on {C:attention}even Hands",
                        "{V:1}(#2#)"
                    },
                }
            },
            --change to only scaling once while held
            m_unik_blindside_fail = {
                name = "The Fail",
                text = {
                    {
                        "{X:purple,C:white}Purple{} {X:money,C:white}Yellow{}",
                        "All {C:green}probabilities{} will",
                        "{C:red}fail{} while {C:attention}held",
                    },
                    {
                        "Gains {X:mult,C:white}X#1#{} Mult whenever",
                        "a {C:green}probability {C:red}fails",
                        "this hand"
                    },
                    {
                        "{C:inactive}(Currently {X:mult,C:white}X#2#{C:inactive} Mult)"
                    },
                }
            },
            m_unik_blindside_fail_upgraded = {
                name = "The Fail",
                text = {
                    {
                        "{X:purple,C:white}Purple{} {X:money,C:white}Yellow{}",
                        "All {C:green}probabilities{} will",
                        "{C:red}fail{} while {C:attention}held",
                    },
                    {
                        "Gains {X:mult,C:white}X#1#{} Mult whenever",
                        "a {C:green}probability {C:red}fails",
                        "this hand"
                    },
                    {
                        "{C:inactive}(Currently {X:mult,C:white}X#2#{C:inactive} Mult)"
                    },
                }
            },
            m_unik_blindside_wrench = {
                name = "The Wrench",
                text = {
                    {
                        "{X:dark_edition,C:white}Faded{}",
                        "{C:attention}Upgrade{} a",
                        "random played Blind,",
                        "then {C:attention}burn{} it"},
                    {
					"{C:red,E:1}Self-Debuffing{} with a",
					"{C:green}#1# in #2#{} chance",
                    },
                }
            },
            m_unik_blindside_wrench_upgraded = {
                name = "The Wrench",
                text = {
                    {
                        "{X:dark_edition,C:white}Faded{}",
                        "{C:attention}Upgrade{} a",
                        "random played Blind"},
                    {
					"{C:red,E:1}Self-Debuffing{} with a",
					"{C:green}#1# in #2#{} chance",
                    },
                }
            },
            m_unik_blindside_shine = {
                name = "The Shine",
                text = {
                    {
                        "{X:purple,C:white}Purple{}",
                        "Add a random {C:dark_edition}Edition{}",
                        "to a random scoring Blind,",
                        "then {C:attention}burn{} it"},
                    {
                        "{C:red,E:1}Self-Debuffing{} with a",
                        "{C:green}#1# in #2#{} chance",
                    },
                }
            },
            m_unik_blindside_shine_upgraded = {
                name = "The Shine",
                text = {
                    {
                        "{X:purple,C:white}Purple{}",
                        "Add a random {C:dark_edition}Edition{}",
                        "to a random scoring Blind"},
					{"Always scores"},
                }
            },
            m_unik_blindside_tax = {
                name = "The Taxation",
                text = {
                    {
                        "{X:mult,C:white}X#1#{} Mult",
                        "if played hand score",
                        "is less than {C:attention}#2#%",
                        "of Joker's {C:attention}total chips",
                        "{C:inactive}(#3#)",
                    },
                    {
                        "Otherwise {C:money}+$#1#",
                    }
                }
            },
            m_unik_blindside_collapse = {
                name = "The Collapse",
                text = {
                    {
                        "{X:dark_edition,C:white}Faded{}",
                        "{C:chips}+#1#{} Chips"
                    },
                    {
                        "{C:red}Debuffs{} all other",
                        "played {X:dark_edition,C:white}Faded{} Blinds",
                    },                    
                }
            },
            m_unik_blindside_smiley = {
                name = "The Smiley",
                text = {
                    {
                        "{X:gold,C:white}Yellow",
                        "{C:money}+$#1#{} when scored"
                    },
                    {
                        "{C:red}-1{} Hand Size",
                        -- "{C:red}Handcuffs Tag{}",
                        -- "when played",
                    }
                }
            },
            m_unik_blindside_copper = {
                name = "The Copper",
                text = {
                    {
                        "{X:gold,C:white}Yellow",
                        "{X:mult,C:white}X#1#{} Mult"
                    },
                    {   
                        "{C:unik_copper}Rescores{} {C:attention}#2#{} time#<s>2#",
                        "if played and {C:attention}adjacent",
                        "to another {X:gold,C:white}Yellow{} Blind"
                    }
                }
            },
            m_unik_blindside_hurdle = {
                name = "The Hurdle",
                text = {
                    {
                        "{X:red,C:white}Red{}",
                        "{C:mult}+#1#{} Mult",
                    },
                    {
                        "{C:red}Debuffs{} the",
                        "{C:attention}leftmost{} played Blind"
                    }
                }
            },
            m_unik_blindside_diamond = {
                name = "The Diamond",
                text = {
                    {
                        "{X:gold,C:white}Yellow",
                        "Create a {C:attention}Dental",
                        "tag before scoring",
                    },
                    {
                        "{C:attention}Burns"
                    }
                }
            },
            m_unik_blindside_diamond_upgraded = {
                name = "The Diamond",
                text = {
                    {
                        "{X:gold,C:white}Yellow",
                        "Create a {C:attention}Dental",
                        "tag before scoring",
                    }
                }
            },
            m_unik_blindside_spade = {
                name = "The Spade",
                text = {
                    {
                        "{X:gold,C:white}Yellow",
                        "Create a {C:attention}Shovel",
                        "tag before scoring",
                    },
                    {
                        "{C:attention}Burns"
                    }
                }
            },
            m_unik_blindside_spade_upgraded = {
                name = "The Spade",
                text = {
                    {
                        "{X:dark_edition,C:white}Faded",
                        "Create a {C:attention}Shovel", --scored blinds give +30 chips
                        "tag before scoring",
                    }
                }
            },
            m_unik_blindside_leaf = {
                name = "The Leaf",
                text = {
                    {
                        "{X:blue,C:white}Blue",
                        "Create a {C:attention}Club", --+3 Mult per blind in scoring hand
                        "tag before scoring"
                    }
                }
            },
            m_unik_blindside_heart = {
                name = "The Heart",
                text = {
                    {
                        "{X:red,C:white}Red",
                        "Create a {C:attention}Blood", --scored blinds have a 1 in 2 chacne to give x1.5 mult
                        "tag before scoring"
                    },
					{"{C:attention,E:1}Self-Scoring{} with a",
					"{C:green}#1# in #2#{} chance"},
                }
            },
            m_unik_blindside_star = {
                name = "The Star",
                text = {
                    {
                        "{X:red,C:white}Faded",
                        "Create a {C:attention}",
                        "tag before scoring"
                    },
					{"{C:red,E:1}Self-Debuffing{} with a",
					"{C:green}#1# in #2#{} chance"},
                }
            },
            m_unik_blindside_nought = {
                name = "The Nought",
                text = {
                    {"{X:chips,C:white}Blue{}",
					"Creates a {C:unik_copper}Circles",
					"{C:unik_copper}Tag{} before scoring",},
					{"{C:red,E:1}Self-Debuffing{} with a",
					"{C:green}#1# in #2#{} chance"},
                }
            },
            m_unik_blindside_nought_upgraded = {
                name = "The Nought",
                text = {
                    {"{X:chips,C:white}Blue{}",
					"Creates a {C:unik_copper}Circles",
					"{C:unik_copper}Tag{} before scoring",},
					{"Always scores"},
                }
            },
            m_unik_blindside_cross = {
                name = "The Cross",
                text = {
                    {
                        "{X:red,C:white}Red{}",
                        "Create a {C:unik_summit}Peak Tag",
                        "before scoring"
                    },
                    {
                        "{C:attention}Burns"
                    }
                }
            },
            m_unik_blindside_cross_upgraded = {
                name = "The Cross",
                text = {
                    {
                                                "{X:red,C:white}Red{}",
                        "Create a {C:unik_summit}Peak Tag",
                        "before scoring"
                    },
                }
            },

            m_unik_blindside_onion = {
                name = "The Onion",
                text = {
                    "{X:dark_edition,C:white}Faded{}",
                    "When played,",
                    "has some",
                    "{E:1,C:unik_eye_searing_red,s:1.5}RANDOM{}",
                    "effects{E:1,C:unik_eye_searing_red,s:1.5}!!!",
                }
            },
            m_unik_blindside_onion_upgraded = {
                name = "The Onion",
                text = {
                    "{X:dark_edition,C:white}Faded{}",
                    "When played,",
                    "has some",
                    "{E:1,C:unik_eye_searing_red,s:1.5}RANDOM{}",
                    "effects{E:1,C:unik_eye_searing_red,s:1.5}!!!",
                    "{C:inactive}(Negative effect",
                    "{C:inactive}chances reduced)"
                }
            },
            
            m_unik_blindside_cat = {
                name = "The Cat",
                text = {
                    "{X:purple,C:white}Purple{} {X:red,C:white}Red{}",
                    "Before scoring, other",
                    "scoring Blinds",
                    "{C:attention}permanently gain",
                    "{X:chips,C:white}X#1#{} Chips"
                }
            },
            m_unik_blindside_tree = {
                name = "The Tree",
                text = {
                    {
                        "{X:green,C:white}Green",
                        "{C:mult}+#1#{} Mult"
                    },
                    {
                        "{C:red,E:1}Self-Debuffing{} with a",
                        "{C:green}#2# in #3#{} chance",
                    },
                    {
                        "{C:green}Numerator{} decreases",
                        "for every {C:attention}#4#{} {X:green,C:white}Green{}",
                        "Blind#<s>4# in full deck",
                    }
                }
            },
            m_unik_blindside_evergreen = {
                name = "The Evergreen",
                text = {
                    {
                        "{X:green,C:white}Green{} {X:dark_edition,C:white}Faded{}",
                        "{X:mult,C:white}X#1#{} Mult",
                    },
                    {
                        "{C:red,E:1}Self-Debuffing{} with a",
                        "{C:green}#2# in #3#{} chance",
                    },
                    {
                        "{C:green}Numerator{} decreases",
                        "for every {C:attention}#4#{} {X:green,C:white}Green{}",
                        "Blind#<s>4# in full deck",
                    }
                }                
            },
            m_unik_blindside_approval = {
                name = "The Approval",
                text = {
                    {
                         "{X:green,C:white}Green",                       
                        "{C:mult}+#1#{} Mult"
                    },
                    {
                        "{C:red}Debuffs{} all",
                        "played {X:red,C:white}Red{} Blinds",
                    }
                }
            },
            m_unik_blindside_fill = {
                name = "The Fill",
                text = {
                    {
                        "{X:red,C:white}Red",                        
                        "{C:chips}+#1#{} Chips"
                    },
                    {
                        "{C:red}Debuffs{} all",
                        "{C:attention}held{} Blinds",
                    }
                }
            },
            m_unik_blindside_vice = {
                name = "The Vice",
                text = {
                    {
                        "{X:dark_edition,C:white}Faded{}",
                        "{C:unik_copper}Rescore{} all",
                        "scored Blinds",
                    },
                    {
                        "Create a {C:red}Soul Tag",
                        "when played"
                    },
                    {
                        "Always Scores"
                    },
                },
            },
            m_unik_blindside_vice_upgraded = {
                name = "The Vice",
                text = {
                    {
                        "{X:dark_edition,C:white}Faded{}",
                        "{C:unik_copper}Rescore{} all",
                        "scored Blinds",
                    },
                    {
                        "Always Scores"
                    },
                },
            },


            m_unik_blindside_sharp = {
                name = "The Sharpened",
                text = {
                    {
                        "{X:blue,C:white}Blue{}",
                        "When played, {C:attention}Rerolls",
                        "{C:attention}#1#{} Blind#<s>1# to",
                        "the right into Blind#<s>1#",
					    "of the same {C:attention}hue{}"
                    },
                    {
                        "Always Scores"
                    },
                }
            },
            m_unik_blindside_peak = {
                name = "The Peak",
                text = {
                    {
                        "{X:blue,C:white}Blue{}",
                        "When scored, other",
                        "scoring Blinds",
                        "{C:attention}permanently gain",
                        "{C:chips}+#1#{} Chips"
                    }
                }
            },
            m_unik_blindside_artesian = {
                name = "The Artesian",
                text = {
                    {
                        "{X:blue,C:white}Blue{}",
                        "Before scoring, create",
                        "a {C:attention}Reroll Tag",

                    },
                    {
                        "{C:attention}Burns",
                    }
                }
            },
            m_unik_blindside_artesian_upgraded = {
                name = "The Artesian",
                text = {
                    {
                        "{X:blue,C:white}Blue{}",
                        "Before scoring, create",
                        "#1# {C:attention}Reroll Tag#<s>1#",

                    },
                    {
                        "{C:attention}Burns",
                    }
                }
            },
            m_unik_blindside_pickaxe = {
                name = "The Pickaxe",
                text = {
                    {
                        "{X:dark_edition,C:white}Faded{}",
                        "Before scoring, create",
                        "a {C:attention}Mining Tag",

                    },
                    {
                        "{C:attention}Burns",
                    }
                }
            },
            m_unik_blindside_pickaxe_upgraded = {
                name = "The Pickaxe",
                text = {
                    {
                        "{X:dark_edition,C:white}Faded{}",
                        "Before scoring, create",
                        "#1# {C:attention}Mining Tag#<s>1#",

                    },
                    {
                        "{C:attention}Burns",
                    }
                }
            },
            m_unik_blindside_hunter = {
                name = "The Hunter",
                text = {
                    {
                        "{X:red,C:white}Red{}",
                        "{C:red}Debuffs{} and {C:red}Destroys",
                        "{C:attention}#1#{} played Blind#<s>1#",
                        "to it's right"
                    },
                    {
                        "{C:red}+#2#{} Discard#<s>2# if successful"
                    },
                    {
                        "Always Scores"
                    },
                    {
                        "{C:attention}Burns{} on success"
                    },
                }
            },
            m_unik_blindside_shield = {
                name = "The Shield",
                text = {
                    {
                        "{X:green,C:white}Green",
                        "Create a {C:attention}Shield Tag",
                    },
                    {
                        "{C:attention}Burns"
                    }
                }
            },
            m_unik_blindside_shield_upgraded = {
                name = "The Shield",
                text = {
                    {
                        "{X:green,C:white}Green",
                        "Create a {C:attention}Shield Tag",
                        "{C:chips}+#1#{} Chips"
                    },
                    {
                        "{C:attention}Burns"
                    }
                }
            },
            m_unik_blindside_poppy = {
                name = "The Poppy",
                text = {
                    {
                        "{X:red,C:white}Red{}",
                        "{X:mult,C:white}X#1#{} Mult",
                        "if {C:attention}Hand Score{} is {C:attention}less",
                        "than {C:attention}X#2#{} requirements",
                        "{C:inactive}({C:attention}#3#{C:inactive})"
                    },
                    {
                        "{X:mult,C:white}X#4#{} Mult {C:red}otherwise",
                    }
                }
            },
            m_unik_blindside_riff = {
                name = "The Riff",
                text = {
                    {
                        "{X:chips,C:white}Blue{}",
                        "When scored, other",
                        "{C:chips}Starter{} Blinds",
                        "give {X:chips,C:white}X#1#{} Chips"
                    },
                }
            },
            m_unik_blindside_bat = {
                name = "The Bat",
                text = {
                    {
                        "{X:red,C:white}Red{} {X:money,C:white}Yellow{}",
                        "When scored, other",
                        "{C:green}Simple{} Blinds give",
                        "{X:mult,C:white}X#1#{} Mult"
                    },
                }
            },
            m_unik_blindside_fizzy ={
                name = "The Fizzy",
                text = {
                    {
                        "{X:chips,C:white}Blue{} {X:dark_edition,C:white}Faded{}",
                        "{C:attention}Retrigger{} the rightmost",
                        "played Blind for each",
                        "{C:chips}Hand{} or 2 {C:red}Discards lost",
                        "in current Round"
                    },
                    {
                        "{C:inactive}(Currently {C:attention}#1#{C:inactive} Retriggers)",
                    },
                    {"Always scores"},
                }
            },
            m_unik_blindside_fizzy_upgraded ={
                name = "The Fizzy",
                text = {
                    {
                        "{X:chips,C:white}Blue{} {X:dark_edition,C:white}Faded{}",
                        "{C:attention}Retrigger{} the rightmost",
                        "played Blind for each",
                        "{C:chips}Hand{} or 2 {C:red}discards lost",
                        "in current Round"
                    },
                    {
                        "{C:unik_rescore}Rescore the rightmost",
                        "played Blind {C:attention}#2#{} time#<s>2#"      
                    },
                    {
                        "{C:inactive}(Currently {C:attention}#1#{C:inactive} Retriggers)",
                    },
                    {"Always scores"},
                }
            },
            m_unik_blindside_hater = {
                name = "The Hater",
                text = {
                    {
                        "{X:chips,C:white}Blue{} {X:red,C:white}Red{} ",
                        "{X:mult,C:white}X#1#{} Mult",
                    },
                    {
                        "When played, all",
                        "{X:chips,C:white}XChips{} and higher",
                        "operations set {C:chips}Chips",
                        "to {C:red}-1{} instead",
                    },
                }
            },
            m_unik_blindside_lamppost = {
                name = "The Lamppost",
                text = {
                    {
                        "{X:money,C:white}Yellow{} {X:dark_edition,C:white}Faded{}",
                        "Adjacent Blinds are",
                        "{C:attention}Retriggered {C:attention}#1#{} time#<s>1#",
                        "and {C:unik_copper}Rescored{C:attention} #2#{} time#<s>2#",
                    },
                    {
                        "{C:red}Debuffs{} all played",
                        "Blinds {C:attention}not adjacent{}",
                        "to each {C:attention}Lamppost"
                    },
                    {"Always scores"},
                }
            },
            m_unik_blindside_lamppost_upgraded = {
                name = "The Lamppost",
                text = {
                    {
                        "{X:money,C:white}Yellow{} {X:dark_edition,C:white}Faded{}",
                        "Adjacent Blinds are",
                        "{C:attention}Retriggered {C:attention}#1#{} time#<s>1#",
                        "and {C:unik_copper}Rescored{C:attention} #2#{} time#<s>2#",
                    },
                    {"Always scores"},
                }
            },
            m_unik_blindside_patina = {
                name = "The Patina",
                text = {
                    {
                        "{X:money,C:white}Yellow{} {X:green,C:white}Green{}",      
                        "{C:unik_copper}Rescore{} all",
                        "scored Blinds",
                        
                    },
                    {"{C:red,E:1}Self-Debuffing{} with a",
					"{C:green}#1# in #2#{} chance"},
                }
            },
            m_unik_blindside_patina_upgraded = {
                name = "The Patina",
                text = {
                    {
                        "{X:money,C:white}Yellow{} {X:green,C:white}Green{}",      
                        "{C:unik_copper}Rescore{} all",
                        "scored Blinds",
                    },
                    {
                        "Always Scores"
                    },
                }
            },
            m_unik_blindside_zu = {
                name = "The Zu",
                text = {
                    {
                        "{X:purple,C:white}Purple{} {X:green,C:white}Green",
                        "{C:attention}Duplicates{} the leftmost",
                        "held {C:attention}consumable",
                        "{C:inactive}(Must have room)",
                        "{C:inactive,s:0.7}(Cannot copy {s:0.7,C:bld_obj_rune}Techys{s:0.7,C:inactive} or Rare Consumables)",
                    },
                    {"{C:red,E:1}Self-Debuffing{} with a",
					"{C:green}#1# in #2#{} chance"},
                    {
                        "{C:attention}Burns{} on success"
                    },
                }
            },
            m_unik_blindside_zu_upgraded = {
                name = "The Zu",
                text = {
                    {
                        "{X:purple,C:white}Purple{} {X:green,C:white}Green",
                        "{C:attention}Duplicates{} the leftmost",
                        "held {C:attention}consumable",
                        "{C:inactive}(Must have room)",
                        "{C:inactive,s:0.7}(Cannot copy {s:0.7,C:bld_obj_rune}Techys{s:0.7,C:inactive} or Rare Consumables)",
                    },
                    {
                        "Creates a {C:dark_edition}Negative{} {C:unik_perishable}Decaying",
                        "copy of the leftmost held",
                        "{C:attention}consumable{} before scoring"
                    },
                    {"{C:red,E:1}Self-Debuffing{} with a",
					"{C:green}#1# in #2#{} chance"},
                    {
                        "{C:attention}Burns{} on success"
                    },
                }
            },
            m_unik_blindside_bliss = {
                name = "The Bliss",
                text = {
                    {
                        "{X:green,C:white}Green{} {X:blue,C:white}Blue",
                        "{C:chips}+#1#{} Chips and {X:chips,C:white}X#2#{} Chips"
                    },
                    {"{C:red,E:1}Self-Debuffing{} with a",
					"{C:green}#3# in #4#{} chance"},
                }
            },
            m_unik_blindside_decepticon = {
                name = "The Decepticon",
                text = {
                    {
                        "{X:purple,C:white}Purple{} {X:dark_edition,C:white}Faded",
                        "{X:mult,C:white}X#1#{} Mult when",
                        "{C:attention}held in hand"
                    },
                    {
                        "{C:attention}Retriggers{} once",
                        "whenever a {C:green}Probability",
                        "during scoring {C:red}fails{}",
                    },
                    {
                        "{C:green}Retained"
                    }
                }
            },
            m_unik_blindside_watermelon = {
                name = "The Watermelon",
                text = {
                    {
                        "{X:red,C:white}Red{} {X:green,C:white}Green",
                        "{X:mult,C:white}X#1#{} Mult and",
                        "{C:unik_copper}Rescore{} all scored",
                        "{X:red,C:white}Red{} Blinds",
                    },
                    {
                        "{C:red}Debuffs{} and {C:red}Destroys",
                        "all held and played",
                        "{X:chips,C:white}Blue{} Blinds",
                    },
                }
            },
            m_unik_blindside_watermelon_upgraded = {
                name = "The Watermelon",
                text = {
                    {
                        "{X:red,C:white}Red{} {X:green,C:white}Green",
                        "{X:mult,C:white}X#1#{} Mult and",
                        "{C:unik_copper}Rescore{} all scored",
                        "{X:red,C:white}Red{} and {X:green,C:white}Green{} Blinds",
                    },
                }
            },
            m_unik_blindside_napkin = {
                name = "The Napkin",
                text = {
                    {
"{X:dark_edition,C:white}Faded",  
                    "{C:attention}Copies{} the effect of",
                    "the {C:attention}Leftmost{} Blind in",
                    "the current area",
                    "{C:attention}#1#{} time#<s>1#",
                    "{C:inactive}(When possible)"
                    },
                    {
                        "Always Scores"
                    }
                    
                }
            },
            m_unik_blindside_tracer = {
                name = "The Tracer",
                text = {
                    {
"{X:dark_edition,C:white}Faded",  
                    "{C:attention}Copies{} the effect of",
                    "the Blind to the {C:attention}right",
                    "in the current area",
                    "{C:attention}#1#{} time#<s>1#",
                    "{C:inactive}(When possible)"
                    },
                    {
                        "Always Scores"
                    }
                    
                }
            },
            m_unik_blindside_prison = {
                name = "The Prison",
                text = {
                    {
                        "{X:dark_edition,C:white}Faded",  
                        "{X:mult,C:white}X#1#{} Mult to Joker"
                    },
                    {
                        "After played in",
                        "scoring hand {C:attention}#2#{} time#<s>2#,",
                        "create {C:purple}The Cage",
                        "and {C:red,E:2}Self-Destruct",
                        "{C:inactive}(Can overflow)",
                    },
                    {"{C:attention}Unique"},
                    {"{C:attention}Burns"},
                }
            },
            m_unik_blindside_earthmover = {
                name = "The Earthmover",
                text = {
                    {
                                                "{X:dark_edition,C:white}Faded",  
                        "{X:unik_emult,C:white}^#1#{} Mult to Joker"
                    },
                    {
                        "After played in",
                        "scoring hand {C:attention}#2#{} time#<s>2#,",
                        "create {C:unik_ancient}The Pentatope",
                        "and {C:red,E:2}Self-Destruct",
                        "{C:inactive}(Can overflow)",
                    },
                    {"{C:attention}Unique"},
                    {"{C:attention}Burns"},
                }

            },
            m_unik_blindside_panopticon = {
                name = "The Panopticon",
                text = {
                    {
                                                "{X:dark_edition,C:white}Faded",  
                        "{X:unik_ee_chips,C:white}^^#1#{} Chips to Joker"
                    },
                    {

                        "After played in",
                        "scoring hand {C:attention}#2#{} time#<s>2#,",
                        "create {C:unik_exotic}The Portal",
                        "and {C:red,E:2}Self-Destruct",
                        "{C:inactive}(Can overflow)",
                    },
                    {"{C:attention}Unique"},
                    {"{C:attention}Burns"},
                }

            },  
            m_unik_blindside_pinned = {
                name = "The Pinned",
                text = {
                    {
                        "{X:gold,C:white}Yellow",
                        "{X:red,C:white}X#1#{} Mult"
                    },
                    {
                        "{C:red}Always{} at the",
                        "{C:attention}leftmost{} position"
                    },
                    
                }
            },
            m_unik_blindside_catalyst = {
                name = "The Catalyst",
                text = {
                      {"{X:purple,C:white}Purple{}",
					"Creates a {C:purple}Balance",
					"{C:purple}Tag{} before scoring",},
					{"{C:red,E:1}Self-Debuffing{} with a",
					"{C:green}#1# in #2#{} chance"},
                }
            },
            m_unik_blindside_scrum = {
                name = "The Scrum",
                text = {
                    {
                        "{X:purple,C:white}Purple{}",
                        "{X:mult,C:white}X#1#{} Mult if",
                        "it has a {C:attention}modifier",
                    },
                    {
                        "{C:attention}Multi-Upgradable"
                    },
                }
            },
            --that cuthulu cultist in dead god cult comes to mind, where it redirects all upgrades itself instead
            --+1 mult and X1.25 Mult, increases by 2 and x1.25
            m_unik_blindside_greed= {
                name = "The Greed",
                text = {
                    {
                        "{X:green}Green{}",
                        "{C:mult}+#1#{} Mult and {X:mult,C:white}X#2#{} Mult",
                    },
                    {
                        "{C:green}#3# in #4#{} chance to {C:attention}redirect",
                        "{C:attention}upgrade{} to self if another",
                        "Blind attempts to {C:attention}upgrade{}",
                        "{C:inactive,s:0.8}(Even if {C:attention}burned{}, {C:red}discarded{} or {C:attention}in deck{})",
                        "{C:inactive,s:0.8}(Cannot take from other Greeds)"
                    },
                    {
                        "{C:attention}Multi-Upgradable"
                    },
                }
            },
            -- yeah ppg
            -- something like rescoring 
            --2 --> 4
            m_unik_blindside_bubbles = {
                name = "The Bubbles",
                text = {
                    "{X:blue,C:white}Blue{} {X:gold,C:white}Yellow{}",
                    "While {C:attention}held in hand",
                    "{C:unik_copper}Rescores{} adjacent Blinds",
                    "held in hand {C:attention}#1#{} time#<s>1#"
                }
            },
            m_unik_blindside_bubbles_upgraded = {
                name = "The Bubbles",
                text = {
                    "{X:blue,C:white}Blue{} {X:gold,C:white}Yellow{}",
                    "While {C:attention}held in hand",
                    "{C:attention}Retriggers{} and {C:unik_copper}Rescores{}",
                    "adjacent Blinds held",
                    "in hand {C:attention}#1#{} time#<s>1#"
                }
            },
            
            m_unik_blindside_upgrade = {
                  name = "The Upgrade",
                text = {
                    {
                        "{X:green,C:white}Green{}",
                        "{C:mult}+#1# {}Mult and ",
                        "{C:chips}+#2#{} Chips",
                    },
                    {
                        "{C:green}#3# in #4#{} chance to",
                        "{C:attention}Upgrade{} self",
                        "before scoring",
                    },
                    {
                        "{C:attention}Multi-Upgradable"
                    },
                }
            },
            m_unik_blindside_catalyst_upgraded = {
                name = "The Catalyst",
                text = {
                      {"{X:purple,C:white}Purple{}",
					"Creates a {C:purple}Balance",
					"{C:purple}Tag{} before scoring",},
					{"Always Scores"},
                }
            },
            --ice card from all in jest
            m_unik_blindside_ice = {
                name = "The Freeze",
                text = {
                    {
                        "{X:chips,C:white}Blue", 
                        "{X:chips,C:white}X#1#{} Chips"
                    },
                    {
                        "{C:attention}+#2#{} Hand Size",
                        "while held in hand"
                    },
                    {
                        "{C:attention}Ignores{} card",
                        "selection limit"
                    },
                    {"Always Scores"}
                }
            },
            m_unik_blindside_ice_upgraded = {
                name = "The Freeze",
                text = {
                    {
                        "{X:chips,C:white}Blue", 
                        "{X:chips,C:white}X#1#{} Chips",
                        "when played or held"
                    },
                    {
                        "{C:attention}+#1#{} Hand Size",
                        "while held in hand"
                    },
                    {
                        "{C:attention}Ignores{} card",
                        "selection limit"
                    },
                    {"Always Scores"},
                    {"{C:green}Retained"}
                }
            },
            m_unik_blindside_magician = {
                name = "The Magician",
                text = {
                    {
                        "{X:chips,C:white}Blue", 
                        "Create {C:attention}#1#{} random",
                        "{C:chips}Starter{} Blind#<s>1#",
                        "in hand"
                    },
                    {"Always scores"},
                    {"{C:red}Stubborn"},
                    {"{C:green}Retained"},
                }
            },
            m_unik_blindside_magician_upgraded = {
                name = "The Magician",
                text = {
                    {
                        "{X:chips,C:white}Blue", 
                        "Makes an {C:attention}Upgraded",
                        "{C:attention}Copy{} of another",
                        "random scoring Blind",
                    },
                    {"Always scores"},
                    {"{C:attention}Burns"},
                }
            },
            m_unik_blindside_impatience = {
                name = "The Impatience",
                text = {
                    {
                        "{X:purple,C:white}Purple",
                        "While held, {C:yellow}selecting{} a",
                        "Blind has a {C:green}#1# in #2#",
                        "chance to {C:attention}Play{}",
                        "selected Blinds"
                    },
                    {
                        "{C:attention}Burns{} when triggered"
                    },
                    {"{C:red}Stubborn"},
                }
            },
            m_unik_blindside_impatience_upgraded = {
                name = "The Impatience",
                text = {
                    {
                        "{X:purple,C:white}Purple",
                        "{X:mult,C:white}X#3#{} Mult"
                    },
                    {
                        "{C:green}#1# in #2#{} chance to",
                        "{C:attention}Play{} selected cards",
                        "when selected"
                    },
                }
            },
            m_unik_blindside_goblin = {
                name ="The Goblin",
                text = {
                    {
                        "{X:green,C:white}Green", 
                        "{C:red}Banish{} a random",
                        "Trinket {C:attention}before{} play",
                    },
                    {"{C:attention}Burns"},
                    {"{C:red}Stubborn"},
                    {"{C:green}Retained"},
                }
            },
            m_unik_blindside_goblin_upgraded = {
                name ="The Goblin",
                text = {
                    {
                        "{X:green,C:white}Green", 
                        "Add {C:dark_edition}Shiny{}",
                        "to a random",
                        "Trinket {C:attention}before{} play",
                        "then {C:red}Debuff{} it",
                    },
                    {"{C:attention}Burns"},
                }
            },
            m_unik_blindside_corpo ={
                name = "The Corpo",
                text = {
                    {
                        "{X:dark_edition,C:white}Faded",  
                        "{C:red}+#1#{} Mult to Joker",
                        "{C:red}#2#{} Mult",
                        "{C:money}-$#3#{}"
                    },
                    {"{C:green}Retained"},
                    {"{C:attention}Burns"},
                }
            },
            m_unik_blindside_corpo_upgraded ={
                name = "The Corpo",
                text = {
                    {
                         "{X:dark_edition,C:white}Faded",                        
                        "{C:red}#1#{} Mult to Joker",
                        "{C:red}+#2#{} Mult",
                        "{C:money}$#3#{}"
                    },
                    {"{C:attention}Burns"},
                }
            },
            m_unik_blindside_lily = {
                name = "The Lily",
                text = {
                    {
                        "{X:dark_edition,C:white}Faded{} {X:red,C:white}Red", 
                        "{X:unik_emult,C:white}^#1#{} Mult to Joker",
                    },
                    {"Always scores"},
                }
            },
            m_unik_blindside_apostle = {
                name = "The Apostle",
                text = {
                    {
                        "{X:dark_edition,C:white}Faded{}", 
                        "{X:mult,C:white}X#1#{} Mult",
                        "to Joker"
                    },
                    {"{C:red}Stubborn"},
                }
            },
            m_unik_blindside_ai_brainrot = {
                name = "The Slop",
                text = {
                    {
                        "{X:dark_edition,C:white}Faded", 
                        "Create {C:attention}#1# {X:black,C:white}Crude{}",
                        "Blind#<s>1# in hand",
                    },
                    {
                        "{C:red}Banishes{} all held",
                        "non-{X:black,C:white}Crude{} Blinds",
                    },
                    {"Always scores"},
                    {"{C:red}Stubborn"}, 
					{"{C:red}Forced to",
					"{C:red}be selected",},
                    {"{C:red}Self-Destructs"},
                }
            },
            m_unik_blindside_ai_brainrot_upgraded = {
                name = "The Slop",
                text = {
                    {
                        "{X:dark_edition,C:white}Faded", 
                        "Create {C:attention}#1# upgraded",
                        "{X:black,C:white}Crude{} Blind#<s>1# in hand",
                    },   
                    {"Always scores"},
                    {"{C:attention}Burns"},
                }
            },
            m_unik_blindside_taw = {
                name = "The Taw",
                text = {
                    {
                        "{X:purple,C:white}Purple",
                        "{C:attention}Copies{} itself to",
                        "hand if {C:red}Destroyed"
                    },
                    {
                        "{C:attention}Unrerollable{}"
                    },
                    {
                        "{C:red}Cannot{} be {C:attention}Burned",
                    },
                }
            },
            m_unik_blindside_taw_upgraded = {
                name = "The Taw",
                text = {
                    {
                                "{X:purple,C:white}Purple",
                        "{X:red,C:white}X#1#{} Mult"
                    },
                                        {
                        "{C:attention}Copies{} itself to",
                        "hand if {C:red}Destroyed"
                    },
                    {
                        "{C:red}Cannot{} be {C:attention}Burned",
                    },
                }
            },
            m_unik_blindside_landlord = {
                name = "The Landlord",
                text = {
                    {
                        "{X:gold,C:white}Yellow",
                        "{C:red}Lose{} {C:money}$#1#{} per",
                        "Trinket owned"
                    },
                                        {
                        "{C:red}Stubborn"
                    },
                    {
                        "{C:attention}Burns"
                    }
                }
            },
            m_unik_blindside_landlord_upgraded = {
                name = "The Landlord",
                text = {
                    {
                        "{X:gold,C:white}Yellow",
                        "{C:money}+$#1#{} per",
                        "Trinket owned"
                    },
                                        {
                        "{C:red}Stubborn"
                    },
                    {
                        "{C:attention}Burns"
                    }
                }
            },
            m_unik_blindside_vomit = {
                name = "The Vomit",
                text = {
                    {
                        "{X:green,C:white}Green",
                        "{C:green}#1# in #2#{} chance",
                        "for {X:unik_emult,C:white}^#3#{} Mult",
                        "to Joker"
                    },
                    {
                        "{C:attention}Burns"
                    }
                }
            },
            m_unik_blindside_close = {
                name = "The Close",
                text = {
                    {
                        "{X:red,C:white}Red",
                        "{C:red}Debuffs{} all blinds",
                        "not adjacent to",
                        "each {C:attention}Close"
                    },
                    {
                        "Always Scores"
                    }
                }
            },
            m_unik_blindside_close_upgraded = {
                name = "The Close",
                text = {
                    {
                        "{X:red,C:white}Red",
                        "Adjacent Blinds are",
                        "{C:unik_copper}Rescored{} {C:attention}#1#{} time#<s>1#",
                    },
                    {
                        "Always Scores"
                    }
                }
            },
            m_unik_blindside_blacklist = {
                name = "The Blacklist",
                text = {
                    {
                                                "{X:red,C:white}Red",
                        "When {C:attention}held,",
                        "{X:unik_eqchips,C:white}=#2#{} Chips and",
                        "{X:unik_eqmult,C:white}=#1#{} Mult",
                        "then {C:attention}Burns"
                    },
                    {
                        "{C:red}Stubborn"
                    }
                }
            },
            m_unik_blindside_blacklist_upgraded = {
                name = "The Blacklist",
                text = {
                    {
                                                "{X:red,C:white}Red",
                        "When {C:attention}held,",
                        "{C:chips}+#4#{} Chips and",
                        "{C:mult}+#3#{} Mult",
                        "then {C:attention}Burns"
                    },
                    {
                        "{C:red}Stubborn"
                    }
                }
            },
            m_unik_blindside_robot = {
                name = "The Robot",
                text = {
                    {
                        "{X:chips,C:white}Blue", 
                        "{C:attention}Play{} selected cards",
                        "when selected"
                    },
                    {"{C:attention}Burns"}, 
                    {"Always scores"},
                    {"{C:red}Stubborn"}, 
					{"{C:red}Forced to",
					"{C:red}be selected",},
                }
            },
            m_unik_blindside_robot_upgraded = {
                name = "The Robot",
                text = {
                    {
                        "{X:chips,C:white}Blue", 
                        "{X:chips,C:white}X#1#{} Chips",
                    },
                    {
                        "Before scoring, {C:blue}+#2#{} hand#<s>2#",
                    },
                    {
                        "{C:green}Retain{} all held",
                        "Blinds {C:attention}this hand"
                    },
                    {
                        "{C:attention}Play{} selected cards",
                        "when selected"
                    },
                    {"Always scores"},
                    {"{C:attention}Burns"}, 
                    {"{C:red}Stubborn"}, 
					{"{C:red}Forced to",
					"{C:red}be selected",},
                }
            },
            m_unik_blindside_nut = {
                name = "The Nut",
                text = {
                    {
                        "{X:gold,C:white}Yellow",
                        "{C:attention}Shuffles{} all Blinds",
                        "and Trinkets",
                        "while {C:attention}held{} on play",
                    },
                    {
                        "{C:attention}Floor{} {C:gold}money{} to {C:red}$#1#",
                        "when scored",
                    },
                    {
                        "{C:red}Stubborn"
                    },
                    {"Always scores"},
                    {"{C:green}Retained"},
                }
            },
            m_unik_blindside_nut_upgraded = {
                name = "The Nut",
                text = {
                    {
                        "{X:gold,C:white}Yellow",
                        "{C:gold}+$#2#{} while held",
                    },
                    {
                        "{C:attention}Shuffles{} all Blinds",
                        "and Trinkets",
                        "while {C:attention}held{} on play",
                    },
                    {"Always scores"},
                    {"{C:green}Retained"},
                }
            },
            m_unik_blindside_dandy = {
                name = "The Dandy",
                text = {
                    {"{X:red,C:white}Red{} {X:dark_edition,C:white}Faded{} {X:blue,C:white}Blue{}",
					"{X:green,C:white}Green{} {X:money,C:white}Yellow{} {X:purple,C:white}Purple{}"},
					{"{X:red,C:white}X#1#{} Mult",
					"{X:blue,C:white}X#2#{} Chips"},
                    {
                        "When played,",
                        "{C:attention}prevents{} itself and",
                        "other Blinds from",
                        "being {C:red}debuffed{} by",
                        "{C:attention}external{} means",
                    },
                }
            },
            --literally cryptid circus,
            --X1.5 mult per premium, X1.75 mult per exquisite, X2.25 mult per legendary, X3 mult per ancient or exotic rarity.
            m_unik_blindside_circus = {
                name = "The Circus",
                text = {
                    {
                        "{X:red,C:white}Red{}",
                        "When scored,",
                    },
                    {
                        "Other {C:red}Premium{} Blinds give {X:red,C:white}X#1#{} Mult",
                        "Other {C:unik_exquisite}Exquisite{} Blinds give {X:red,C:white}X#2#{} Mult",
                        "Other {C:purple}Legendary{} Blinds give {X:red,C:white}X#3#{} Mult",
                        "Other {C:unik_ancient}Ancient{} and {C:unik_exotic}Exotic{} Blinds",
                        "give {X:red,C:white}X#4#{} Mult"
                    }
                }
            },
            m_unik_blindside_jail = {
                name = "The Jail",
                text = {
                    {
                        "{X:dark_edition,C:white}Faded{}",
                        "{C:mult}+#1#{} Mult and {C:chips}+#2#{} Chips"
                    },
                    {
                        "Create an {C:attention}Imprisonment Tag",
                        "once per ante",
                        "{C:inactive}({C:attention}Active!{C:inactive})"
                    },
                    {
                        "{C:attention}Burns",
                    }
                },
            },
            m_unik_blindside_jail_inactive = {
                name = "The Jail",
                text = {
                    {
                        "{X:dark_edition,C:white}Faded{}",
                        "{C:mult}+#1#{} Mult and {C:chips}+#2#{} Chips"
                    },
                    {
                        "{C:inactive}Create an {C:attention}Imprisonment Tag",
                        "{C:inactive}once per ante",
                        "{C:inactive}(Inactive)"
                    },
                    {
                        "{C:attention}Burns",
                    }
                },
            },
            m_unik_blindside_dragon = {
                name = "The Dragon",
                text = {
                    {
                        "{X:green,C:white}Green",
                        "{X:mult,C:white}X#1#{} Mult",
                        "when held in hand",
                    },
                    {
                        "{C:green}#2# in #3#{} chance",
                        "{C:attention}+#4#{} hand size",
                        "while held in hand",
                        "{C:inactive}({V:1}#5#{C:inactive})"
                    },
                    {
                        "{C:green}Retained"
                    },
                }
            },
            m_unik_blindside_brilliance = {
                name = "The Brilliance",
                text = {
                      {
                        "{X:gold,C:white}Yellow",
                        "{C:gold}+$#1#{}",
                    },
                    {
                        "Create {C:attention}#2# Battery Tag#<s>2#",
                        "before scoring"
                    },
                    {
                        "{C:attention}Burns"
                    },
                }
            },
            --x3 score on final hand
            m_unik_blindside_end = {
                name = "The End",
                text = {
                    {
                        "{X:purple,C:white}Purple",
                        "{X:purple,C:white}X#1#{} Score",
                        "on {C:attention}Final{} hand",
                    },
                    {
                        "Otherwise {X:mult,C:white}X#2#{} Mult",
                        "and {C:attention}Burns"
                    },
                    {
                        "{C:green}Retained"
                    }
                }
            },
            m_unik_blindside_end_active = {
                name = "The End",
                text = {
                    {
                        "{X:purple,C:white}Purple",
                        "{X:purple,C:white}X#1#{} Score",
                        "on {C:attention}Final{} hand",
                        "{C:inactive}({C:attention}Active!{C:inactive})"
                    },
                    {
                        "Otherwise {X:mult,C:white}X#2#{} Mult",
                        "and {C:attention}Burns"
                    },
                    {
                        "{C:green}Retained"
                    }
                }
            },
            m_unik_blindside_end_inactive = {
                name = "The End",
                text = {
                    {
                        "{X:purple,C:white}Purple",
                        "{X:inactive,C:white}X#1#{C:inactive} Score",
                        "{C:inactive}on Final hand",
                        "{C:inactive}(Inactive{C:inactive})"
                    },
                    {
                        "Otherwise {X:mult,C:white}X#2#{} Mult",
                        "and {C:attention}Burns"
                    },
                    {
                        "{C:green}Retained"
                    }
                }
            },
            m_unik_blindside_ranges = {
                name = "The Ranges",
                text = {
                    {
                        "{X:purple,C:white}Purple",
                        "Create a {C:unik_summit}Summit Card",
                        "when scored",
                        "{C:inactive}(Must have room)"
                    },
                    {
                        "{C:red}Debuffs{} all played",
                        "{X:red,C:white}Red{} and {X:blue,C:white}Blue{} Blinds"
                    },
                    {
                        "{C:attention}Burns"
                    },
                },
            },
            m_unik_blindside_frost = { --cerulean bell sidegrade, literally ice cards from all in jest
                name = "The Frost",
                text = {
                    {
                        "{X:blue,C:white}Blue",
                        "{C:blue}+#1#{} Chips"
                    },
                    {
                        "{C:attention}Ignores{} play",
                        "selection limit",
                        "when {C:attention}selected"
                    },
                    {
                        "Always Scores"
                    }
                }
            },
            m_unik_blindside_emerald_escalator = {
                name = "Emerald Escalator",
                text = {
                    {
                        "{X:green,C:white}Green",
                        "{X:purple,C:white}X#1#{} Score",
                    },
                    {
                        "{X:purple,C:white}+X#2#{} Score",
                        "when scored",
                        "{C:inactive}(Resets after hand)"
                    },
                    {
                        "{C:green}Retained"
                    },
                    {
                        "{C:attention}Returns to hand",
                        "{C:attention}after play"
                    }
                }
            },
            m_unik_blindside_salmon_steps = { --x0.75 chips to joker and sets operator to addition, subtraction maay be problematic due to a couple of ancient/exotic jokers reliant on mult operations
                name = "Salmon Steps",
                text = {
                    {
                        "{X:red,C:white}Red",
                        "Sets Joker {C:attention}operator{}",
                        "to {C:dark_edition}Addition",
                        "for the round",
                    },
                    {
                        "{C:attention}Burns"
                    }
    
                }
            },
            m_unik_blindside_salmon_steps_upgraded = { --x0.75 chips to joker and sets operator to addition, subtraction maay be problematic due to a couple of ancient/exotic jokers reliant on mult operations
                name = "Salmon Steps",
                text = {
                    {
                        "{X:red,C:white}Red",
                        "{X:chips,C:white}X#1#{} Chips to Joker",
                    },
                    {
                        "Reduces Joker {C:attention}operator{}",
                        "by {C:dark_edition}Addition",
                        "for the round",
                    },
                    {
                        "{C:attention}Burns"
                    }
    
                }
            },
            m_unik_blindside_persimmon_placard = {
                name = "Persimmon Placard",
                text = {
                    {
                        "{X:gold,C:white}Yellow",
                        "{X:mult,C:white}X#1#{} Mult and {C:money}+$#2#",
                    },
                    {
                        "{C:red}Debuffs{} all other",
                        "played Blinds"
                    },
                    {
                        "{C:unik_copper}Rescores{} once for",
                        "each {C:red}debuffed{} Blind",
                        "in scoring hand",
                    }
                }
            },
            m_unik_blindside_bronze_bug = {
                name = "Bronze Bug",
                text = {
                    {
                        "{X:dark_edition,C:white}Faded",
                        "If hand at least {C:attention}#1#",
                        "scoring Blind#<s>1#, all scoring",
                        "Blinds are {C:attention}retriggered{C:attention} #2#{} time#<s>2#",
                        "and {C:unik_copper}rescored{C:attention} #3# {}time#<s>3#"
                    },
                    {
                        "Otherwise {C:red}debuffs",
                        "{C:attention}all{} played Blinds,",
                        "itself included"
                    },
                    {
                        "Always Scores"
                    }
                }
            },
            m_unik_blindside_purple_pentagram = {
                name = "Purple Pentagram",
                text = {
                    {
                        "{X:purple,C:white}Purple",
                        "{X:red,C:white}X#1#{} Mult"
                    },
                    { --unblueprintable
                        "When scored",
                        "create a {C:bld_obj_ritual}Backstab",
                        "{C:inactive}(Must have room)",
                    }
                }
            },
            --blue finisher
            m_unik_blindside_blue_ball={
                
            },
            
            m_unik_blindside_epic_straightforwardness = {
                name = "Tasainenviiva",
                text = {
                    {
                        "{X:chips,C:white}Blue{} {X:gold,C:white}Yellow",
                        "{X:unik_echips,C:white}^#1#{} Chips",
                        "to Joker",
                    },
                    {"{C:attention}Burns"},
                }
            },
            m_unik_blindside_epic_sand = {
                name = "Juoksuhiekka",
                text = {
                    {"{X:money,C:white}Yellow{} {X:chips,C:white}Blue{}",
					"{X:mult,C:white}X#1#{} Mult and",
                "Mult {X:mult,C:white}Xlog_#2#(Mult)"},

					{"{C:unik_copper}Rescores{} once for",
					"every {C:attention}#3#{} Tag#<s>3# held",
					"{C:inactive}(Currently {C:attention}#4#{C:inactive} time#<s>4#)"},
                }
            },
            --^0.95 Mult after scoring, increases by ^0.05 Mult
            m_unik_blindside_epic_wall = {
                name = "Ylitsepääsemätönseinä",
                text = {
                    {"{X:purple,C:white}Purple{} {X:green,C:white}Green{}",
                    "Gains {X:unik_emult,C:white}^#2#{} Mult",
                    "and {X:mult,C:white}X#4#{} Mult",
					"after being played"},
					{"{C:inactive}(Currently {X:unik_emult,C:white}^#1#{C:inactive} Mult",
                "{C:attention}after scoring{C:inactive} and",
                 "{X:mult,C:white}X#3#{C:inactive} Mult)"},
                }
            },
            m_unik_blindside_epic_bellows = {
                name = "Karjuntakuilu",
                text = {
                    {
                        "{X:money,C:white}Yellow{} {X:chips,C:white}Blue{}",
                        "{X:mult,C:white}X#1#{} Mult and",
                        "Mult {X:mult,C:white}Xlog_#2#(Mult)",
                        "while held in hand"
                    },
                    {
                        "{C:unik_copper}Rescores{} once and",
                        "{C:attention}+#3#{} hand size",
                            "while held in hand",
                    },
                    {"{C:green}Retained"},
                }
            },
            m_unik_blindside_epic_hammer = { 
                name = "Epäoikeudenmukaisuudenvasara", --Hammer of Injustice
                text = {
                    {
                        "{X:dark_edition,C:white}Faded{} {X:green,C:white}Green{}",
                        "While {C:attention}held in hand{},",
                        "{C:unik_copper}rescore {C:attention}first{} scoring",
                        "Blind for every",
                        "{C:attention}#1#{} Blind#<s>1# held",
                        "{C:inactive}(Currently {C:attention}#2#{C:inactive} rescore#<s>2#)"
                    },
                    {
                        "{C:attention}+#3#{} hand size",
                            "while held in hand",
                    },
                },
            },
            m_unik_blindside_epic_hammer_upgraded = { 
                name = "Epäoikeudenmukaisuudenvasara", --Hammer of Injustice
                text = {
                    {
                        "{X:dark_edition,C:white}Faded{} {X:green,C:white}Green{}",
                        "While {C:attention}held in hand{},",
                        "{C:unik_copper}rescore {C:attention}first{} and {C:attention}last",
                        "scoring Blinds for every",
                        "{C:attention}#1#{} Blind#<s>1# held",
                        "{C:inactive}(Currently {C:attention}#2#{C:inactive} rescore#<s>2#)"
                    },
                    {
                        "{C:attention}+#3#{} hand size",
                            "while held in hand",
                    },
                },
            },
            m_unik_blindside_epic_dagger = {
                name = "Murhantikari", --Dagger of murder, X1 Mult, +X1 Mult per item Banished this run, creates a KILL when scored (must have room), 
                text = {
                    {
                        "{X:red,C:white}Red{} {X:dark_edition,C:white}Faded{}",
                        "{X:mult,C:white}+X#1#{} Mult per {C:attention}unique",
                        "item {C:red}banished{} this run",
                       
                    },
                    {
                         "{C:inactive}(Currently {X:mult,C:white}X#2#{C:inactive} Mult)"
                    },
                    {
                        "When scored",
                        "create a {C:bld_obj_ritual}K I L L",
                        "{C:inactive}(Must have room)",
                    },
                }
            },
            m_unik_blindside_epic_fossil = {
                name = "Mätäneväfossiili", --Decaying fossil
                text = {
                    {
                        "{X:green,C:white}Green{} {X:red,C:white}Red{}",
                        "When {C:attention}held{}, played Poker Hand",
                        "{C:mult}Mult{} and {C:chips}Chips{} are",
                        "multiplied by {X:purple,C:white}X#1#"
                    },
                    {
                        "{C:attention}Burns{} when held"
                    }
                }
            },
            m_unik_blindside_epic_mouth = {
                name = "Nälänhädänkynnyksellä" --Mouth of Famine, X0.25 Mult to Joker, when played or held, all calculations that increase Joker Mult or Chips decrease it instead, burns when triggered.
            },

            m_unik_blindside_epic_flip = {
                name = "Ylösalaisin", --upside down
                text = {
                    {"{X:green,C:white}Green{} {X:purple,C:white}Purple{}",
                        "{X:mult,C:white}X#5#{} Mult",
                        "or {X:chips,C:white}X#6#{} Chips"
                    },
                    {
                        "{C:green}#1# in #2#{} chance for",
                        "{X:unik_emult,C:white}^#3#{} Mult or",
                        "{X:unik_echips,C:white}^#4#{} Chips",
                        "{C:attention}after scoring"
                    },
                    {"Always Scores"}
                }
            },
            m_unik_blindside_epic_hook = {
                name = "Verenvuotokoukku",
                text = {
                    {"{X:red,C:white}Red{} {X:chips,C:white}Blue{}",
                    "{X:red,C:white}X#3#{} Mult and",
                    "{C:red}+#2#{} Discards"},
                    {
                        "{X:unik_emult,C:white}^#1#{} Mult",
                        "{C:attention}after scoring"
                    },
                    {"{C:attention}Burns{} all",
                        "held Blinds"
                    },
                    {"{C:attention}Burns"},
                }
            },
            --^1.25 Chips after scoring, increase by ^0.15, resets at ^1.25
            --change to 
            m_unik_blindside_epic_trench = {
                name = "Merenkaivanto", --trench of the ocean
                text = {
                    {
                        "{X:chips,C:white}Blue{} {X:dark_edition,C:white}Faded",
                        "Gains {C:white,X:unik_echips}^#1#{} Chips",
                        "and {X:chips,C:white}X#4#{} Chips",
					    "when scored"
                    },
					{
                        "{C:attention}Resets{} to {C:white,X:unik_echips}^#2#",
                        "and {C:white,X:chips}X#5#",
                        "each round"
                    },
                    {
                        "{C:inactive}(Currently {X:unik_echips,C:white}^#3#{C:inactive} Chips",
                        "{C:attention}after scoring{C:inactive} and",
                        "{X:chips,C:white}X#6#{C:inactive} Chips)"
                    },
                },
            },

            m_unik_blindside_epic_blossom = {
                name = "Kukoistavasankaritar", --blossoming heroine
                text = {
                    {
                        "{X:red,C:white}Red{} {X:dark_edition,C:white}Faded",
                        "While {C:attention}held in hand{},",
                        "{C:unik_copper}Rescore {C:attention}first{}",
                        "scoring Blind for every",
                        "{C:attention}#2# {X:red,C:white}Red{} or {X:dark_edition,C:white}Faded{} Blind#<s>2#",
                        "in your full deck"
                    },
                    {
                        "{C:inactive}(Currently {C:attention}#1#{C:inactive} Rescore#<s>1#)"
                    },
                }
            },
            m_unik_blindside_epic_blossom_upgraded = {
                name = "Kukoistavasankaritar", --blossoming heroine
                text = {
                    {
                        "{X:red,C:white}Red{} {X:dark_edition,C:white}Faded",
                        "While {C:attention}held in hand{},",
                        "{C:unik_copper}Rescore {C:attention}first{} and {C:attention}last",
                        "scoring Blind for every",
                        "{C:attention}#2# {X:red,C:white}Red{} or {X:dark_edition,C:white}Faded{} Blind#<s>2#",
                        "in your full deck"
                    },
                    {
                        "{C:inactive}(Currently {C:attention}#1#{C:inactive} Rescore#<s>1#)"
                    },
                }
            },
            m_unik_blindside_epic_manacle = {
                name = "",
            },
            --scaling ^chips
            m_unik_blindside_legendary_golden_crown = {
                name = "Korruptionkruunu",
                text = {
                    {
                        "{X:money,C:white}Yellow{} {X:chips,C:white}Blue{}",
                        "Gains {X:unik_echips,C:white}^#2#{} Chips",
                        "if hand is {C:attention}at least{}",
                        "your {C:attention}best hand{} this run",
                        "{C:inactive}({C:attention}#3#{C:inactive})",
                    },
                    {
                        "{C:inactive}(Currently {X:unik_echips,C:white}^#1#{C:inactive} Chips)"
                    }
                }
            },
            --^0.5 chips to joker and ^0.5 mult to joker
            m_unik_blindside_legendary_violet_vessel = {

            },
            --^1.1 mult when held, draws 1 card from deck when drawn
            m_unik_blindside_legendary_maroon_magnet = {
                name = "Murhaavamagneetti",
                text = {
                    {
                        "{X:red,C:white}Red{} {X:chips,C:white}Blue",
                        "{X:unik_emult,C:white}^#1#{} Mult when",
                        "held in hand"
                    },
                    --handsize bonus is too op
                                        {"{C:green}Retained"},
                }
            },
            --I made it still destroy held and played blinds regardless to retain some challenge of using this and that locked blind will be useful.
            m_unik_blindside_legendary_indigo_icbm = {
                name = "Tuomiopäivänlaite",
                text = {
                    {
                        "{X:purple,C:white}Purple{} {X:green,C:white}Green{}",
                        "{X:unik_emult,C:white}^#1#{} Mult"
                    },
                    {
                        "If hand score",
                        "exceeds {C:attention}^#2#{} requirements",
                        "{C:inactive}({C:attention}#3#{C:inactive})",
                        "{C:red,E:2}Destroy{} {C:attention}all{} other",
                        "played and held Blinds",
                    },
                }
            },
            m_unik_blindside_legendary_indigo_icbm_upgraded = {
                name = "Tuomiopäivänlaite",
                text = {
                    {
                        "{X:purple,C:white}Purple{} {X:green,C:white}Green{}",
                        "{X:unik_emult,C:white}^#1#{} Mult"
                    },
                    {
                        "If hand score",
                        "exceeds {C:attention}^#2#{} requirements",
                        "{C:inactive}({C:attention}#3#{C:inactive})",
                        "{C:red,E:2}Destroy{} {C:attention}all{} other",
                        "played and held Blinds",
                    },
                }
            },
            m_unik_blindside_legendary_sapphire_stamp = {
                name = "Paheksunnanleima", --Stamp of disapproval, low exponents but free handsize and card selection limit.
                text = {
                    {
                        "{X:blue,C:white}Blue{} {X:gold,C:white}Yellow{}",
                        "{X:chips,C:white}X#1#{} Chips and",
                        "Chips {X:chips,C:white}Xlog_#2#(Chips)",
                    },
                    {
                        "{C:attention}+#3#{} Card Selection",
                        "Limit when played",
                        "or held in hand"
                    },
                    {
                        "{C:attention}+#4#{} Hand Size",
                        "when held in hand"
                    },
                    {
                        "{C:green}Retained"
                    },
                    {
                        "{C:attention}Returns to hand",
                        "{C:attention}after play"
                    }
                },
            },
            m_unik_blindside_legendary_sapphire_stamp_upgraded = {
                name = "Paheksunnanleima", --Stamp of disapproval, low exponents but free handsize and card selection limit.
                text = {
                    {
                        "{X:blue,C:white}Blue{} {X:gold,C:white}Yellow{}",
                        "{X:chips,C:white}X#1#{} Chips and",
                        "Chips {X:chips,C:white}Xlog_#2#(Chips)",
                        "when played or held"
                    },
                    {
                        "{C:attention}+#3#{} Card Selection",
                        "Limit when played",
                        "or held in hand"
                    },
                    {
                        "{C:attention}+#4#{} Hand Size",
                        "when held in hand"
                    },
                    {
                        "{C:green}Retained"
                    },
                    {
                        "{C:attention}Returns to hand",
                        "{C:attention}after play"
                    }
                },
            },
            --rework: change into a blueprint type effect, but only if <= 2 blinds played.
            m_unik_blindside_legendary_silver_sword = {
                name = "Sadistinenmiekka",
                text = {
                    {
                        "{X:dark_edition,C:white}Faded{} {X:blue,C:white}Blue{}",
                        "{C:attention}Copies{} the {C:attention}rightmost",
                        "Blind {C:attention}#2#{} time#<s>2#",
                    },
                    {
                        "Increase copies by {C:attention}#3#",
                        "when played"
                    },
                    {"{C:green}Retained"},
                    {"Always Scores"}
                },
            },
            m_unik_blindside_legendary_silver_sword_upgraded = {
                name = "Sadistinenmiekka",
                text = {
                    {
                        "{X:dark_edition,C:white}Faded{} {X:blue,C:white}Blue{}",
                        "{C:attention}Copies{} the {C:attention}rightmost",
                        "Blind {C:attention}#2#{} time#<s>2#",
                    },
                    {
                        "{C:unik_copper}Rescore{} this Blind",
                        "{C:attention}#1#{} time#<s>1#"
                    },
                    {
                        "Increase copies by {C:attention}#3#",
                        "when played"
                    },
                    {"{C:green}Retained"},
                    {"Always Scores"}
                },
            },
            --
            --green, ^1 Mult then +^0.03 Mult --> ^0.04 based on number of base blind hues in played hand
            m_unik_blindside_legendary_chartuese_chamber = {
                name = "Kidutuskammio",
                text = {
                    {
                        "{X:green,C:white}Green{} {X:purple,C:white}Purple",
                        "{X:unik_emult,C:white}^#1#{} Mult then",
                        "{X:unik_emult,C:white}+^#2#{} Mult for",
                        "each {C:attention}unique base{} hues",
                        "from other blinds in scoring hand",
                    },
                }
            },
        },
        Rotarot = {
            c_unik_rot_crossdresser={
                name = "{E:mf_rotarot_title}The Crossdresser!",
                text = {
                    "Enhances {C:attention}#1#{} selected",
                    "card into a",
                    "{C:attention}Green Card",
                }
            },
            c_unik_rot_oligarch={
                name = "{E:mf_rotarot_title}The Oligarch!",
                text = {
                    "Enhances {C:attention}#1#{} selected",
                    "card#<s>1# into",
                    "{C:attention}Bill Cards",
                }
            },
            c_unik_rot_wheel_of_misfortune={ --3 in 4 chance to add a detrimental edition and banana to a joker, otherwise add a random modded edition.
                name = '{E:mf_rotarot_title}The Evocation!',
                text = {
                    "{C:green}#1# in #2#{} chance to add a",
                    "random {C:red}detrimental{} {C:unik_shitty_edition}edition{} to",
                    "a random Joker",
                    "otherwise apply a random",
                    "non-detrimental {C:dark_edition}edition{} to a random Joker",
                    "{C:inactive}All editions are weighted equally...{}"
                }
            }
        },
        Colour = {
            c_unik_spectral_blue={
                name = "{E:mf_colour_title}Spectral Blue",
                text = {
                    "Create a random {C:dark_edition}Negative{}",
                    "{C:spectral}Spectral{} card for every",
                    "{C:attention}#4#{} rounds this has been held",
                    "{C:inactive}(Currently {C:attention}#1#{C:inactive}, {}[{C:attention,f:mf_emoji}#2#{C:inactive,f:mf_emoji}#3#{}]{C:inactive})",
                }
            },
            --uniks mod, morefluff and paperback
            c_unik_lavender={
                name = "{E:mf_colour_title}Lavender",
                text = {
                    "Create a random {C:dark_edition}Negative{}",
                    "{C:paperback_minor_arcana}Minor Arcana{} card for every",
                    "{C:attention}#4#{} rounds this has been held",
                    "{C:inactive}(Currently {C:attention}#1#{C:inactive}, {}[{C:attention,f:mf_emoji}#2#{C:inactive,f:mf_emoji}#3#{}]{C:inactive})",
                }
            },
            --
            
        },
        Joker={
            -- Trinkets --
            ['j_bld_matryoshka'] = {
				["name"] = "Matryoshka",
				["text"] = {
					"When Joker is selected,",
					"create {C:attention}2{} copies of the",
					"last consumed positive {C:attention}Tag",
                    "{C:inactive}({X:unik_detrimental,C:white}Cursed{C:inactive} and {C:dark_edition} Wrench",
                    "{C:inactive}Tags excluded)",
					"{C:inactive}(Currently: {C:attention}#1#{C:inactive})"
				}
			},
            --keepsakes
            ---ancient joker headgear, etc...
            j_unik_blindside_pink_bow = {
                name = "{C:unik_unik_color,f:unik_five_by_five,s:0.8} Pink Bow",
                text = {
                    "{X:chips,C:white}X#1#{} Chips if",
                    "{C:attention}scoring hand{} contains",
                    "at least {C:attention}#2#{} Blinds",
                    "containing {X:purple,C:white}Purple{} hue",
                }
            },
            j_unik_blindside_cat_hat = {
                name = "Cat Hat",
                text = {
                    "{C:attention}First{} scored Blind",
                    "gives {X:mult,C:white}X#1#{} Mult if",
                    "containing {X:gold,C:white}Yellow{}, {X:red,C:white}Red",
                    "or {X:dark_edition,C:white}Faded{} hue",
                }
            },
            j_unik_blindside_sundae_hat = {
                name = "Sundae Hat",
                text = {
                    "{C:attention}First{} scored Blind",
                    "gives {X:mult,C:white}X#1#{} Mult if",
                    "containing {X:green,C:white}Green{}, {X:blue,C:white}Blue",
                    "or {X:purple,C:white}Purple{} hue",
                }
            },
            j_unik_blindside_celestial_nightcap = {
                name = "Celestial Nightcap",
                text = {
                    "{C:attention}Poker Hands{} gain",
                    "{C:mult}+#1#{} Mult and {C:chips}+#2#{} Chips", --+5 chips and +0.5 mult
                    "when {C:attention}levelled up",
                }
            },
            j_unik_blindside_faerie_tiara = {
                name = "Faerie Tiara",
                text = {
                    {
                        "{X:mult,C:white}X#1#{} Mult if",
                        "a {C:bld_trinket}Trinket{} was",
                        "{C:red}destroyed {C:attention}this ante",
                        "{V:1}(#2#)",
                    },
                    {
                        "{C:attention}Create{} a copy of",
                        "a {C:bld_trinket}Trinket",
                        "if it's {C:red}destroyed",
                        "{C:inactive}(Itself included)",
                        "{C:inactive}(Must have room)",
                    },


                }
            },
            j_unik_blindside_microwave = {
                name = "Microwave",
                text = {
                    "{B:1,C:white,s:0.8}Activated Ability",
                    "{C:red}Destroy{} up to {C:attention}#1#",
                    "selected Blind#<s>1# {C:attention}anytime",
                    "{C:inactive}(Once before cashout)",
                    "{V:2}(#2#)",
                }
            },
            j_unik_blindside_red_bow = {
                name = "Red Bow",
                text = {
                    "{C:unik_copper}Rescore{} a random",
                    "played Blind {C:attention}#1#{} time#<s>1#"
                }
            },
            j_unik_blindside_tic_tac_toe_board = {
                name = "Tic Tac Toe Board",
                text = {
                    "Creates a {C:unik_copper}Circles Tag{}",
                    "and a {C:unik_summit}Peak Tag{} when",
					"deck is {C:attention}reshuffled"
                }
            },
            

            -- Blindside Taunt "Jokers" --
            j_unik_blindside_taunt_oxy_pwx={
                name = "YOU SHOULDNT SEE THIS",
                text = {
                    "YOU SHOULDNT SEE THIS"
                }
            },
            j_unik_blindside_fiendish_joker_bunc={
                name = "YOU SHOULDNT SEE THIS",
                text = {
                    "YOU SHOULDNT SEE THIS"
                }
            },
            --ironic for a bos crossmod element, this will be styled more like an exotic joker
            --initially does nothing in case you dont want to suffer
            --wonderous
            j_unik_bos_hellgate_off = {
                name = "Hellgate",
                text= {
                    "{C:inactive}Does nothing?",
                    "{C:unik_eye_searing_red,E:2}TURN IT ON IF YOU DARE",
                    "{C:inactive}(This action cannot be undone)",
                    "{C:inactive}Sell this to Banish self",
                    "{C:inactive}and create another Wonderous",
                    "{C:inactive}Joker instead"
                }
            },
            j_unik_bos_hellgate = {
                name = "Hellgate",
                text= {
                    "Gains {X:unik_void_color,C:unik_emult}^^^#1#{} Mult for every",
                    "{X:unik_void_color,C:unik_eye_searing_red}Epic+{} {X:unik_void_color,C:unik_eye_searing_red}Blind{} defeated",
                    "{C:red}All{} Boss Blinds become",
                    "{X:unik_void_color,C:unik_eye_searing_red}Epic+{} {X:unik_void_color,C:unik_eye_searing_red}Blinds",
                    "{C:inactive}(Currently {X:unik_void_color,C:unik_emult}^^^#2# {C:inactive}Mult)",
                    "{C:unik_eye_searing_red,s:0.7}At this point, scoring becomes secondary.",
                    "{C:unik_eye_searing_red,s:0.7}Look what you have done.",
                    "{C:unik_eye_searing_red,s:0.7}Face your conseqences.",
                }
            },

            j_paperback_jimbocards_collection = {
                name = "Jimbocards",
                text = {
                "When obtained, destroy all Jokers and",
                "create {C:attention}#1#{} random {C:dark_edition}Negative{} Jokers.",
                "All purchases cost {C:money}$#2#{} less.",
                "Clear each {C:attention}Ante{} in {C:attention}#3#{} hands, or you {S:1.1,C:red,E:2}lose{}",
                "{C:inactive}({C:attention}#4#{C:inactive} hands left)",
                "{C:unik_eye_searing_red}Always {X:unik_void_color,E:2,C:unik_eye_searing_red}TAW{}",
                },
                unlock = { --N/A
                    "Reach Ante",
                    "level {E:1,C:attention}#1#",
                }
            },


            -- The rest --
            j_unik_geofruit = {
                name = "Geofruit",
                text = {
                    {
                        "Scored cards",
                        "give {C:chips}+#1#{} Chips"
                    },
                    {
                        "{C:red}Destroyed{} after",
                        "scoring {C:attention}#2#{} card#<s>2#"
                    },
                    
                }
            },
            j_unik_boulder_colorado = {
                name = "Boulder, Colorado",
                text = {
                    {
                        "{C:unik_copper}Rescore{} all played",
                        "{C:attention}Rankless and Suitless{}",
                        "Cards {C:attention}#1#{} time#<s>1#"
                    }
                },
                unlock = { --N/A
                    "Trigger a single ",
                    "{C:attention}Rankless and Suitless",
                    "card {C:attention}#1#{} times",
                }
            },
            j_unik_red_circle_of_death = {
                name = "..!",
                text = {
                    {
                        "On the {C:attention}Final Hand",
                        "if hand does {C:red}not",
                        "meet requirements",
                        "{X:unik_ee_mult,C:white}!Mult{} then",
                        "{C:red,E:2}Self-Banish"
                    }
                },
                unlock = {
                    "{C:red}Die{} to a",
                    "{C:attention}Finisher Blind"
                }
            },

            j_unik_shovelware = {
                name = "Shovelware",
                text = {
                    "If hand contains at",
                    "least {C:attention}#2#{} scoring {V:1}#1#,",
                    "create a {C:dark_edition}Negative{} {C:unik_perishable}Decaying",
                    "{C:blue}Common{} or {C:green}Uncommon{} Joker",
                    "with {C:money}$#3#{} sell value",
                    "and set to {C:attention}#4#{} Rounds"
                },
                unlock = {
                    "{C:red}Destroy{} {C:attention}#1#{}", --
                    "{C:spades}Spade{} Cards",
                    "in one run",
                }
            },
            j_unik_go_back_to_the_club = {
                name = "Go Back to the Club",
                text = {
                    "Scored {V:1}#1#{} give",
                    "{C:money}$#2#{}, but {C:red}#3#{} Mult",
                    "{s:0.5,C:inactive,E:2}So go back to the cluuuuuuuub."
                },
                unlock = {
                    "{C:red}Destroy{} {C:attention}#1#{}", --
                    "{C:clubs}Club{} Cards",
                    "in one run",
                }
            },
            j_unik_hexahedron = {
                name = "Hexahedron",
                text = {
                    "For every {C:attention}#1#{} {V:1}#4#{} scored",
                    "a random {C:attention}Joker{} permanently",
                    "gains {X:mult,C:white}X#3#{} Mult",
                    "{C:inactive}({C:attention}#2#{C:inactive}/{C:attention}#1# {V:1}#4#{C:inactive})"
                },
                unlock = {
                    "{C:red}Destroy{} {C:attention}#1#{}", --
                    "{C:diamonds}Diamond{} Cards",
                    "in one run",
                }
            },
            j_unik_no_mercy = {
                name = "No Mercy",
                text = {
                    "Played and scoring {V:1}#3#{}",
                    "have a {C:green}#1# in #2#{} chance",
                    "to {C:red,E:2}destroy{} a random",
                    "{C:attention}non-{V:1}#4#{} card {C:attention}held in hand"
                },
                unlock = {
                    "{C:red}Destroy{} {C:attention}#1#{}", --
                    "{C:hearts}Heart{} Cards",
                    "in one run",
                }
            },

            --Since the uncommon pool is getting pretty big, maybe these should be commons given their simpler/similar designs vs the "suit jokers with references"
            j_unik_blue_screen_of_death = {
                name = "Blue Screen of Death",
                text = {
                    {
                        "{C:mult}+#3#{} Mult if",
                        "played hand contains",
                        "at least {C:attention}#1#{} {V:1}#2#"
                    },
                    {
                        "{C:red}Debuffs{} all played {V:1}#2#" ,
                    },
                }
            },
            j_unik_red_screen_of_death = {
                name = "Red Screen of Death",
                text = {
                    {
                        "Scored cards give {C:mult}+#3#{} Mult",
                        "if played hand contains",
                        "at least {C:attention}#1#{} {V:1}#2#"
                    },
                    {
                        "{C:red}Debuffs{} all played {V:1}#2#" ,
                    },
                }
            },
            j_unik_black_screen_of_death = {
                name = "Black Screen of Death",
                text = {
                    {
                        "{C:chips}+#3#{} Chips if",
                        "played hand contains",
                        "at least {C:attention}#1#{} {V:1}#2#"
                    },
                    {
                        "{C:red}Debuffs{} all played {V:1}#2#" ,
                    },
                }
            },
            j_unik_yellow_screen_of_death = {
                name = "Yellow Screen of Death",
                text = {
                    {
                        "{C:money}+$#3#{} if played hand contains",
                        "at least {C:attention}#1#{} {V:1}#2#"
                    },
                    {
                        "{C:red}Debuffs{} all played {V:1}#2#" ,
                    },
                }
            },
            j_unik_green_screen_of_death = {
                name = "Green Screen of Death",
                text = {
                    {
                        "Retrigger {C:attention}#3# random",
                        "{C:attention}Undebuffed{} played cards",
                        "if played hand contains",
                        "at least {C:attention}#1#{} {V:1}#2#"
                    },
                    {
                        "{C:red}Debuffs{} all played {V:1}#2#" ,
                    },
                }
            },
            j_unik_pink_screen_of_death = {
                name = "Pink Screen of Death",
                text = {
                    {
                        "Scored cards {C:attention}Permanently{}",
                        "gain {C:mult}+#3#{} Mult",
                        "if played hand contains",
                        "at least {C:attention}#1#{} {V:1}#2#"
                    },
                    {
                        "{C:red}Debuffs{} all played {V:1}#2#" ,
                    },
                }
            },
            --white screen of death, scored cards +chips, --real, dell
            --brown screen of death, 1 in 2 chance to not create a tarot card, --fictional
            --purple screen of death, +chips and +mult, --real, vmware
            --orange screen of death, 1 in 2 chance for scored cards to not give $2 --fictional
            --nyancat screen of death (mintys 3s),  X2 mult if contains at least 3 3s. --real, MEMZ virus

            j_unik_goob = {
                name = "Goob",
                text = {
                    {
                        "On the first hand,",
                        "{C:planet}levels up{} the",
                        "{C:attention}highest{} visible Poker hand",
                        "based on {C:attention}held cards"
                    },
                    {
                        "{C:inactive}(Will level up",
                        "{C:attention}#1#{C:inactive})",
                    },
                    {
                        "{C:unik_caption,s:0.7,E:1}#2#{}",
                        "{C:dark_edition,s:0.7,E:2}Floating Sprite by : 70UNIK{}",
                        "{C:unik_ancient,s:0.7,E:2}Origin : Dandy's World{}",
                    },
                    
                }
            },
            j_unik_pink_chocolate = {
                name = "Pink Chocolate",
                text = {
                    {
                        "Only {C:unik_unik_color}UNIK's mod{} {C:attention}Jokers",
                        "and {C:spectral}Spectrals{} may appear",
                    },
                    {
                        "Only {C:unik_unik_color}UNIK's mod{} and {C:attention}vanilla",
                        "{C:attention}Booster Packs{} may appear"
                    },
                    {
                        "{C:red}Self Destructs{} after",
                        "adding {C:attention}#1#{} {C:attention}Jokers{} or",
                        "using {C:attention}#1#{} {C:spectral}Spectrals",
                        "{C:inactive}(Values shared)"
                    },
                }
            },

            j_unik_lucky_seven = {
                name = 'Lucky 7',
                text = {
                    "Each played {C:attention}7{} gives", 
                    "{C:mult}+#1#{} Mult and a",
                    "{C:green}#2# in #3#{} chance",
                    "to win {C:money}$#4#",
                }
            },
            j_unik_yes_nothing = {
                name = 'Yes! Nothing',
                text={
                    "Sets all {C:green,E:1,s:1.1}listed{}",
                    "{C:green,E:1,s:1.1}probabilities{} to {C:attention}0{}",
                    "{C:inactive}(ex: {C:green}2 in 3{C:inactive} -> {C:green}0 in 3{C:inactive})",
                },
            },
            j_unik_711 = {
                name = '7/11',
                text = {
                    "Scored {C:attention}7s{} and {C:attention}Aces{}", 
                    "give {X:chips,C:white}X#1#{} Chips",
                }
            },
            j_unik_gt710 = {
                name = 'GT 710',
                text = {
                    "If hand contains", 
                    "a scoring {C:attention}7{} and {C:attention}10{},",
                    "earn {C:money}$#1#{}",
                }
            },
            j_unik_riif_roof = {
                name = 'Riif-Roof',
                text={
                    "{C:blue}Common{} Jokers",
                    "each give {X:mult,C:white} X#1# {} Mult",
                    "{C:inactive,s:0.7}ROOF! ROOF!{}",
                },
                unlock = { --(firstdeck)  --DONE
                    "Own {C:attention}#1#", --Baseball Card
                    "while only having",
                    "{C:blue}Common{} Jokers"
                }
            },
            j_unik_recycler = {
                name = 'Recycle Bin',
                text={
					"This Joker gains",
					"{X:mult,C:white} X#2# {} Mult per",
					"card {C:attention}discarded{}",
					"{C:inactive}(Currently {X:mult,C:white} X#1# {C:inactive} Mult)",
                },
                unlock = { --DONE
                    "Have {C:attention}#1#{} get {C:red}eaten",
                }
            },
            j_unik_happiness = {
                name = 'Happiness is Mandatory',
                text = {
                    {
                        "Add {C:unik_shitty_edition}Positive{} to a random",
                        "played card and Joker per hand",
                        
                    },
                    {
                        "{C:red,E:2}Self destructs{} after playing",
                        "{C:attention}#1#{} scoring {C:unik_shitty_edition}Positive{} cards",
                        "{C:inactive,s:0.6}Happiness is mandatory. Failure to be happy is treason.{}",
                    },

                }
            },
            j_unik_the_plant = {
                name = 'Piranha Plant',
                text = {
                    {
                        "All {C:attention}face{} cards are {C:red}debuffed{}", 
                        
                    },
                    {
                        "{C:red}Self destructs{} when less than", 
                        "{C:attention}#1# face{} card(s) remain in deck or",
                        "{C:unik_plant_color}The Plant{} is triggered",
                        "{C:inactive}(Currently {C:attention}#2#{C:inactive} Face Card(s))",
                    },
                    {
                        "{C:unik_caption,s:0.7,E:1}Grawr Charble Grawr!{}",
                        "{C:dark_edition,s:0.7,E:2}Floating Sprite by : 70UNIK{}",
                        "{C:unik_ancient,s:0.7,E:2}Origin : Super Mario Bros.{}",
                    },


                }                
            },
            j_unik_handcuffs = {
                name = 'Handcuffs',
                text={
                    {
                        "{C:red}#2#{} hand size",
                    },
                    {
                        "{C:red}Self destructs{} when hand", 
                    "size is {C:attention}above #3#{}, {C:attention}below #4#{} or",
                    "{C:unik_manacle_color}The Manacle{} is triggered",  
                    },
                    
                                      
                },                 
            },
            j_unik_border_wall = {
                name = 'Border Wall',
                text={
                    {
                         "{C:red}X#2#{} Blind size",
                    },
                    {
                         "{C:red}Self destructs{} when scoring", 
                        " above {C:attention}#3#x{} Blind requirements or",
                        "{C:unik_wall_color}The Wall{} is triggered",    
                    },
                   
                                   
                },                 
            },
            --Patronizing joker, but way more crass and ragged
            j_unik_goading_joker = {
                name = 'Goading Joker',
                text={
                    {
                        "{C:attention}All {C:spades}Spade{} cards are {C:red}debuffed{}", 
                    },
                    {
                        "{C:red}Self destructs{} when less than", 
                        "{C:attention}#1#{} {C:spades}Spade{} card(s) remain in deck or",
                        "{C:unik_goad_color}The Goad{} is triggered",      
                        "{C:inactive}(Currently {C:attention}#2#{C:inactive} {C:spades}Spade(s){C:inactive})",
                    },
                    
                    
                },                 
            },
            j_unik_headless_joker = {
                name = 'Headless Joker',
                text={
                    {
                        "{C:attention}All {C:hearts}Heart{} cards are {C:red}debuffed{}", 
                    },
                    {
                        "{C:red}Self destructs{} when less than", 
                        "{C:attention}#1#{} {C:hearts}Heart{} card(s) remain in deck or",
                        "{C:unik_head_color}The Head{} is triggered",      
                        "{C:inactive}(Currently {C:attention}#2#{C:inactive} {C:hearts}Heart(s){C:inactive})",
                    },
                    
                },                 
            },
            j_unik_broken_window = {
                name = 'Broken Window',
                text={
                    {
                               "{C:attention}All {C:diamonds}Diamond{} cards are {C:red}debuffed{}",               
                    },
                    {
                        "{C:red}Self destructs{} when less than", 
                        "{C:attention}#1#{} {C:diamonds}Diamond{} card(s) remain in deck or",
                    "{C:unik_window_color}The Window{} is triggered",      
                    "{C:inactive}(Currently {C:attention}#2#{C:inactive} {C:diamonds}Diamond(s){C:inactive})",
                       
                    },
                    
                },                 
            },
            --a caveman club smashing a club ace
            j_unik_caveman_club = {
                name = 'Caveman Club',
                text={
                    {
                        "{C:attention}All {C:clubs}Club{} cards are {C:red}debuffed{}", 
                    },
                    {
                        "{C:red}Self destructs{} when less than", 
                        "{C:attention}#1#{} {C:clubs}Club{} card(s) remain in deck or",
                        "{C:unik_club_color}The Club{} is triggered",      
                        "{C:inactive}(Currently {C:attention}#2#{C:inactive} {C:clubs}Club(s){C:inactive})",
                        "{C:inactive,s:0.6}We are going to beat you to death.{}",
                    },
                    
                    
                },                 
            },
            --Space joker but has a broken arm, fitting the theme
            j_unik_broken_arm = {
                name = 'Broken Arm',
                text={
                    {
                        "{C:red}Levels down{} played {C:attention}poker hand{}", 
                        "by {C:attention}#1#{} level {C:attention}before{} each hand",
                    },
                    {
                        "{C:red}Self destructs{} when a level 1", 
                        "hand is played {C:attention}#2#{} times {C:attention}consecutively{}",
                        "or {C:unik_arm_color}The Arm{} is triggered",   
                        "{C:inactive}(Currently {C:attention}#3#{C:inactive} Hand(s))",
                    },

                },                 
            },
            --Basically instead of being "eaten", popcorn and ice cream become negative, ramen becomes < 1.0X, Turtle bean reduces hand size.
            -- Right now it only supports those 4, since they self destruct at a certain value (1 or 0)
            j_unik_autocannibalism = {
                name = 'Esophagus Now',
                text={
                    {
                        "Create an {C:attention}Eternal Depleted{} decrementing food Joker", 
                    },
                    {
                        "Add {C:attention}Eternal and Depleted{} to new and",
                        "existing decrementing food Jokers and",
                        "set values to {C:attention}self destruct values{}",   
                    },
                    {
                        "{C:red}Self destructs{} if none of above Jokers are owned",
                    },
                       
                },                 
            },
            j_unik_moonlight_cookie = { --capped at X1
                name = 'Moonlight Cookie',
                text = {
                    {
                        "{X:chips,C:white}X#1#{} Chips and {X:mult,C:white}X#1#{} Mult",
                        "to Poker Hand per level {C:attention}gained{}", 
                    },
                    {
                        "Gives {X:mult,C:white}Xmult{} equal to",
                        "Played Poker Hand {C:mult}Mult",
                        "{C:inactive}(Will give {X:mult,C:white}X#3#{C:inactive} Mult)"
                    },
                    {
                        "{C:unik_caption,s:0.7,E:1}#2#{}",
                        "{C:dark_edition,s:0.7,E:2}Floating Sprite by : 70UNIK{}",
                        "{C:unik_ancient,s:0.7,E:2}Origin : Cookie Run{}",
                    },
                },
                unlock = {
                    "{E:1,s:1.3,C:unik_ancient}?????",
                }
            },
            j_unik_moonlight_cookie_ancient = { --capped at X1
                name = 'Ancient Moonlight Cookie',
                text = {
                    {
                        "{X:chips,C:white}X#1#{} Chips and {X:mult,C:white}X#1#{} Mult",
                        "to Poker Hand per level {C:attention}gained{}", 
                    },
                    {
                        "Gives {X:mult,C:white}Xmult{} equal to",
                        "Played Poker Hand {C:mult}Mult",
                        "{C:inactive}(Will give {X:mult,C:white}X#3#{C:inactive} Mult)"
                    }
                },
                unlock = {
                    "{E:1,s:1.3,C:unik_ancient}?????",
                }
            },
            j_unik_scratch = { 
                name = 'Scratch',
                text = {
                    "{C:cry_code}Code{} cards {C:attention}in your consumable area{}", 
                    "each give {C:mult}+#1#{} Mult",
                }
            },
            j_unik_unik = { --mainline: ^0.03 chips
                name = '{C:unik_unik_color,f:unik_five_by_five}UNIK',
                text = {
                    {
                        "This Joker gains {X:unik_echips,C:white}^#1#{} Chips", 
                        "for each {C:attention}7{} in scoring hand", --Remove retriggers cause otherwise he becomes extremely powerful fast with retriggers, makes him more in line with Alice
                        "{C:inactive}(Currently {X:unik_echips,C:white}^#2#{C:inactive} Chips)",
                        "{C:inactive,s:0.7}(Caps at {X:unik_echips,C:white,s:0.7}^#4#{C:inactive,s:0.7} Chips)",
                    },
                    {
                        "{C:unik_caption,s:0.5,E:1,f:unik_five_by_five}#3#{}",
                        "{C:dark_edition,s:0.7,E:2}Character and Floating Sprite by : 70UNIK{}",
                        "{C:unik_ancient,s:0.7,E:2}Origin : Just Shapes and Beats{}",
                    },

                },
                unlock = {
                    "{E:1,s:1.3,C:unik_ancient}?????",
                }
            },
            j_unik_unik_capped = {
                name = '{C:unik_unik_color,f:unik_five_by_five}UNIK',
                text = {
                    {
                        "{X:unik_echips,C:white}^#2#{C:inactive} Chips", 
                    },
                    {
                        "{C:unik_caption,s:0.7,E:1,f:unik_five_by_five}#3#{}",
                        "{C:dark_edition,s:0.7,E:2}Character and Floating Sprite by : 70UNIK{}",
                        "{C:unik_ancient,s:0.7,E:2}Origin : Just Shapes and Beats{}",
                    },

                },
                unlock = {
                    "{E:1,s:1.3,C:unik_ancient}?????",
                }
            },
            j_unik_unik_ancient = { --mainline: ^0.03 chips
                name = 'Ancient UNIK',
                text = {
                    {
                        "This Joker gains {X:unik_echips,C:white}^#1#{} Chips", 
                        "for each {C:attention}7{} in scoring hand", --Remove retriggers cause otherwise he becomes extremely powerful fast with retriggers, makes him more in line with Alice
                        "{C:inactive}(Currently {X:unik_echips,C:white}^#2#{C:inactive} Chips)",
                        "{C:inactive,s:0.7}(Caps at {X:unik_echips,C:white,s:0.7}^#4#{C:inactive,s:0.7} Chips)",
                    }

                },
                unlock = {
                    "{E:1,s:1.3,C:unik_ancient}?????",
                }
            },
            j_unik_unik_capped_ancient = {
                name = 'Ancient UNIK',
                text = {
                    {
                        "{X:unik_echips,C:white}^#2#{C:inactive} Chips", 
                    }

                },
                unlock = {
                    "{E:1,s:1.3,C:unik_ancient}?????",
                }
            },
            --creates a negative ancient joker when obtained, on blind select create an ancient joker (must have room), spend $10 to reroll the ancient joker's selected suit immediately.
            j_unik_ancient_ancient_joker = {
                name = 'Ancient Ancient Joker',
                text = {
                    {

                    }
                }
            },
            --Cube jokers
            j_unik_cube_joker = {  -- uncommon: gains x0.09 chips
                name="Cube Joker",
                text={
                    "This Joker gains {X:chips,C:white}X#2#{} Chips",
                    "if played hand has",
                    "exactly {C:attention}4{} cards",
                    "{C:inactive}(Currently {X:chips,C:white}X#1#{C:inactive} Chips)",
                },
            },
            j_unik_jsab_yokana = { --epic: 1.25x chips for EVERY chips, xchips or ^chips trigger (pentationals and tettrati0onals included), excluding herself (otherwise infinite loop)
            --Increases by 1.3x chips if maya and chelsea are present
                name="{C:unik_yokana_color}Yokana Ramirez{}",
                text={
                    {
                        "{X:chips,C:white}X#1#{} Chips for every",
                        "{C:attention}Joker{} triggered",
                    },
                    {
                        "{C:unik_caption,s:0.7,E:1}#2#{}",
                        "{C:dark_edition,s:0.7,E:2}Character and Floating Sprite by : 70UNIK{}",
                        "{C:unik_ancient,s:0.7,E:2}Origin : Just Shapes and Beats{}",
                    },
                    --"{C:inactive,s:0.8}If {C:unik_chelsea_color,s:0.8}Chelsea{C:inactive,s:0.8} and {C:unik_maya_color,s:0.8}Maya{C:inactive,s:0.8} are present, increase this by {X:chips,C:white,s:0.8}#2#X{}",

                },
            },
            j_unik_jsab_maya = { 
                name="{C:unik_maya_color}Maya Ramirez{}",
                text={
                    {
                        "{C:attention}Played and scoring{} cards", 
                        "permanently gain {X:chips,C:white}X#1#{} Chips",
                    },
                    {
                        "{C:unik_caption,s:0.7,E:1}#2#{}",
                        "{C:dark_edition,s:0.7,E:2}Character and Floating Sprite by : 70UNIK{}",
                        "{C:unik_ancient,s:0.7,E:2}Origin : Just Shapes and Beats{}",
                    },
                },
            },
            
            j_unik_jsab_chelsea = { --epic: gains x0.07 chips for EVERY chips, xchips or ^chips trigger (pentationals and tettrati0onals included)
            --Increases by 1.3x if maya and yokana are present
                name="{C:unik_chelsea_color}Chelsea Ramirez{}",
                text={
                    {
                        "This Joker gains {X:chips,C:white}X#2#{} Chips when",
                        "{C:chips}Chips{}, {X:chips,C:white}XChips{} or {X:unik_echips,C:white}^Chips{}, etc... trigger",
                        "{C:inactive}(Currently {X:chips,C:white}X#1#{C:inactive} Chips)",
                    },
                    {
                        "{C:unik_caption,s:0.7,E:1}#3#{}",
                        "{C:dark_edition,s:0.7,E:2}Character and Floating Sprite by : 70UNIK{}",
                        "{C:unik_ancient,s:0.7,E:2}Origin : Just Shapes and Beats{}",
                    },
                },
            },
            j_unik_ghost_trap = {
                name="Ghost Trap",
                text={
                    {
                        "{B:1,C:white,s:0.8}Activated Ability",
                        "{C:red,E:2}Destroy{} a random {X:unik_detriment,C:white}Detriment",
                        "and gain {X:mult,C:white}X#1#{} Mult"
                    },
                    {
                        "{C:attention}(Active!)",
                        "{C:inactive}(Cooldown of {C:attention}#3# {C:inactive}Round#<s>3#)",
                        "{C:inactive}(Currently {X:mult,C:white}X#2#{C:inactive} Mult){}"
                    },
					
                    
                },
            },
            j_unik_ghost_trap_inactive = {
                name="Ghost Trap",
                text={
                    {
                        "{B:1,C:white,s:0.8}Activated Ability",
                        "{C:red,E:2}Destroy{} a random {X:unik_detriment,C:white}Detriment",
                        "and gain {X:mult,C:white}X#1#{} Mult"
                    },
                    {
                        "{C:inactive}(Active after {C:attention}#4# {C:inactive}Round#<s>4#)",
                        "{C:inactive}(Currently {X:mult,C:white}X#2#{C:inactive} Mult){}"
                    },
					
                    
                },
            },
            j_unik_lily_sprunki = {
                name="Lily",
                text={
                    {
                        "{B:1,C:white,s:0.8}Activated Ability",
                        "{C:red,E:2}Destroy{} up to {C:attention}#3#{} selected card#<s>3#",
                        "{C:inactive}(once until next cashout)",
                        "{V:2}(#1#)",
                    },
                    {
                        "{C:unik_caption,s:0.7,E:1}#2#{}",
                        "{C:dark_edition,s:0.7,E:2}Floating Sprite by : 70UNIK{}",
                        "{C:dark_edition,s:0.7,E:2}Character by : Kaeofthekae{}",
                        "{C:dark_edition,s:0.7,E:2}Design partially by : u/Medical_Coffee7039{}",
                        "{C:unik_ancient,s:0.7,E:2}Origin : SPRUNKI (?){}",
                    },
                },    
                unlock = { --DONE
                    "Redeem {C:red}#1#",
                }             
            },
            j_unik_lily_sprunki2 = {
                name="Lily",
                text={
                    {
                        "{B:1,C:white,s:0.8}Activated Ability",
                        "{C:red,E:2}Destroy{} up to {C:attention}#1#{} selected card#<s>1#",
                        "{C:inactive}(once until next cashout)",
                        "{C:inactive}(#1#)",
                    },
                    {
                        "{C:unik_caption,s:0.7,E:1}#2#{}",
                        "{C:dark_edition,s:0.7,E:2}Floating Sprite by : 70UNIK{}",
                        "{C:dark_edition,s:0.7,E:2}Original Character by : Kaeofthekae{}",
                    },
                },    
                unlock = { --DONE
                    "Redeem {C:red}#1#",
                }             
            },
            j_unik_1_5_joker = {
                name="One-and-a-Half Joker",
                text={
                    "{C:mult}+#1#{} Mult if played hand contains",
                    "{C:attention}#3#{} or more cards",
                },
                unlock = {  --DONE
                    "Own {C:attention}#1#",
                    "while facing",
                    "{C:attention}The Psychic{}"
                }
            },
            j_unik_1_5_joker_exp = {
                name="One-and-a-Half Joker",
                text={
                    {
                           "{C:mult}+#1#{} Mult if played hand contains",
                    "{C:attention}#3#{} or more cards",
                    },
                    {
                        "Each played card above {C:attention}#3#{} cards",
                    "increases this by {C:mult}+#2#{} Mult",
                    },
                 
                    
                },
                unlock = {  --DONE
                    "Own {C:attention}#1#",
                    "while facing",
                    "{C:attention}The Psychic{}"
                }
            },
            j_unik_no_standing_zone = {
                name="No Standing Zone",
                text={
                    {
                        "{X:mult,C:white}X#1#{} Mult, decreases by",
                        "{X:mult,C:white}X#2#{} every {C:attention}second{}",
                        
                    },
                    {
                        "Resets at {X:mult,C:white}X#3#{} Mult at",
                        "start and end of {C:attention}Round{}",
                        
                    },
                    {
                        "Becomes {C:red}Impound Notice{} at {X:mult,C:white}X1{} mult",
                    "or when {C:attention}sold{} in Blind",
                    "{C:inactive,s:0.7}(Hover off and on again to see the new Xmult){}",
                    },
                    
                    
                    
                }, 
            },
            j_unik_impounded = {
                name="Impound Notice",
                text={
                    "{X:mult,C:white}X#1#{} Mult {C:attention}after scoring{}",
                    "{C:red}Impounds{} a random Joker on spawn",
                    "{C:attention}Sell{} to remove {C:red}Impounded{} from Joker",
                    "Selling costs {X:money,C:white}X#2#ln(x+1){} the total",
                    "{C:attention}selling price{} of {C:red}Impounded{} Joker",
                    "{C:inactive,s:0.7}(Costs {C:money,s:0.7}$#3#{C:inactive,s:0.7} if no valid Joker owned){}",
                }
            },
            j_unik_impounded_modest = {
                name="Impound Notice",
                text={
                    "{C:red}Impounds{} a random Joker on spawn",
                    "{C:attention}Sell{} to remove Impounded from Joker",
                    "Selling costs {X:money,C:white}X#2#{} the total",
                    "{C:attention}selling price{} of Impounded Joker",
                    "{C:inactive,s:0.7}(Costs {C:money,s:0.7}$#3#{C:inactive,s:0.7} if no valid Joker owned){}",
                }
            },
            j_unik_rancid_smoothie = {
                name="Rancid Smoothie",
                text={
                    {
                        "{X:unik_emult,C:white}^#1#{} Mult {C:attention}after scoring{}",
                    },
                    {
                        "Selling will {C:red}divide{} values",
					"of owned jokers by {C:attention}#2#{}",
                    },
                    
                    
                }
            },
            j_unik_hook_n_discard = {
                name="Hook n' Discard",
                text={
                    {
                        "Discards {C:attention}2{} {C:attention}random{} cards per hand",
                    },
                    {
                        "{C:red}Self destructs{} after {C:attention}#1#{} {C:attention}consecutive{}",
                        "discards with only {C:attention}2{} cards",
                        "or {C:unik_hook_color}The Hook{} is triggered",      
                        "{C:inactive}(Currently {C:attention}#3#{C:inactive} discards)",
                    },
                    
                }
            },
            j_unik_vampiric_hammer = {
                name="Vampiric Hammer",
                text={
                    {
                         "{C:red}Remove{} card {C:attention}enhancements{} after scoring",
                    },
                    {
                        "{C:red}Self destructs{} when less than", 
                        "{C:attention}#1#{} {C:attention}Enhanced{} card(s) remain in deck or",
                        "{C:unik_orta_hammer_color}The Hammer (Ortalab){} is triggered",      
                        "{C:inactive}(Currently {C:attention}#2#{C:inactive} enhanced cards)",
                    },
                   
                    
                }
            },
            j_unik_monster_spawner = {
                name="Monster Spawner",
                text={
                    {
                        "Create {C:attention}1{} {X:unik_detrimental,C:white}Detrimental{} Joker",
                    "at end of Boss Blind", 
                    },
                    {
                        "{C:red}Self destructs{} after",
                    "creating {C:attention}#1#{} {X:unik_detrimental,C:white}Detrimental{} Jokers",
                    "{C:inactive}(Currently {C:attention}#2#{C:inactive} {X:unik_detrimental,C:white}Detrimental{C:inactive} Joker(s))",
                    },
                    
                    
                }               
            },
            j_unik_soul_fragment = {
                name="Soul Fragment",
                text={
                    "Sell this card to create a random",
                    "{C:unik_perishable}Perishable{} {C:legendary}Legendary{} Joker", 
                    "with {C:money}$0{} sell value",
                }               
            },

            j_unik_a_taste_of_power = {
                name="A Taste of Power",
                text={
                    "Sell this card to create a random",
                    "{C:unik_perishable}Decaying {C:unik_ancient}Ancient{} Joker", 
                    "with {C:money}$0{} sell value",
                }             
            },
            j_unik_white_lily_cookie = {
                name = 'White Lily Cookie',
                text = {
                    {
                        "{C:attention}Prevents{} Joker {C:red}destruction{} once",
                        
                    },
                    {
                        "Gains {X:unik_emult,C:white}^#2#{} Mult when this happens",
                        "{C:inactive}(Currently {X:unik_emult,C:white}^#1#{C:inactive} Mult)",
                        "{C:inactive}(Copies become {C:dark_edition}Negative{C:inactive} if no room)",
                        "{C:inactive,s:0.8}(Creates a new copy instead if contains decrementing values)",
                        "{C:inactive,s:0.7}(Caps at {X:unik_emult,C:white,s:0.7}^#3#{C:inactive,s:0.7} Mult)",
                    },
                    {
                        "{C:unik_caption,s:0.7,E:1}#4#{}", --TODO: adjustable quotes, for 
                        "{C:dark_edition,s:0.7,E:2}Floating Sprite by : 70UNIK{}",
                        "{C:unik_ancient,s:0.7,E:2}Origin : Cookie Run{}",
                    }

                },
                unlock = {
                    "{E:1,s:1.3,C:unik_ancient}?????",
                }
            },
            j_unik_white_lily_cookie_ancient = {
                name = 'Ancient White Lily Cookie',
                text = {
                    {
                        "{C:attention}Prevents{} Joker {C:red}destruction{} once",
                        
                    },
                    {
                        "Gains {X:unik_emult,C:white}^#2#{} Mult when this happens",
                        "{C:inactive}(Currently {X:unik_emult,C:white}^#1#{C:inactive} Mult)",
                        "{C:inactive}(Copies become {C:dark_edition}Negative{C:inactive} if no room)",
                        "{C:inactive,s:0.8}(Creates a new copy instead if contains decrementing values)",
                        "{C:inactive,s:0.7}(Caps at {X:unik_emult,C:white,s:0.7}^#3#{C:inactive,s:0.7} Mult)",
                    }

                },
                unlock = {
                    "{E:1,s:1.3,C:unik_ancient}?????",
                }
            },
            j_unik_white_lily_cookie_capped = {
                name = 'White Lily Cookie',
                text = {
                    {
                        "{X:unik_emult,C:white}^#1#{C:inactive} Mult",
                    },
                    {
                        "{C:attention}Prevents{} Joker {C:red}destruction{} once",
                        "{C:inactive}(Copies become {C:dark_edition}Negative{C:inactive} if no room)",
                        "{C:inactive,s:0.8}(Creates a new copy instead if contains decrementing values)"
                    },
                    {
                        "{C:unik_caption,s:0.7,E:1}#4#{}", --TODO: adjustable quotes, for 
                        "{C:dark_edition,s:0.7,E:2}Floating Sprite by : 70UNIK{}",
                        "{C:unik_ancient,s:0.7,E:2}Origin : Cookie Run{}",
                    }

                },
                unlock = {
                    "{E:1,s:1.3,C:unik_ancient}?????",
                }
            },
            j_unik_white_lily_cookie_capped_ancient = {
                name = 'Ancient White Lily Cookie',
                text = {
                    {
                        "{X:unik_emult,C:white}^#1#{C:inactive} Mult",
                    },
                    {
                        "{C:attention}Prevents{} Joker {C:red}destruction{} once",
                        "{C:inactive}(Copies become {C:dark_edition}Negative{C:inactive} if no room)",
                        "{C:inactive,s:0.8}(Creates a new copy instead if contains decrementing values)"
                    },

                },
                unlock = {
                    "{E:1,s:1.3,C:unik_ancient}?????",
                }
            },
            --no longer broken
            j_unik_coupon_codes = {
                name="Coupon Codes",
                text={
                    {
                        "Once per round,",
                        "obtain a {C:attention}Voucher Tag{}",
                        "and a {C:attention}Coupon Tag{} after",
                        "purchasing {C:attention}#1#{}",
                        "items above {C:money}$#3#{}",
                        "{C:inactive}(Currently #2#/#1# items)",
                    },
                },
            },
            j_unik_coupon_codes_inactive = {
                name="Coupon Codes",
                text={
                    {
                        "Once per round,",
                        "obtain a {C:attention}Voucher Tag{}",
                        "and a {C:attention}Coupon Tag{} after",
                        "purchasing {C:attention}#1#{}",
                        "items above {C:money}$#3#{}",
                        "{C:inactive}(Inactive)",
                    },
                },
            },
            j_unik_vessel_kiln = { --overrides get tag function to instead generate Violet vessel, negating the benefit of this Joker. It's chips cause ceramic.
                name="Vessel Kiln",
                text={
                    "{X:chips,C:white}X#1#{} Chips",
                    "All skip Tags",
                    "become {C:purple}Vessel Tags{}",
                }    
            },
            j_unik_noon = { --this would suck on black deck or with 3 hands...
                name="Noon",
                text={
                    "{C:red}+#1#{} Mult",
                    "if {C:red}not{} the {C:attention}first{}",
                    " or {C:attention}last{} hand",
                }    
            },

            
            j_unik_extra_credit_alice = { 
                name = 'Alice',
                text = {
                    {
                        "Gains {X:mult,C:white}X#1#{} Mult if",
                        "hand contains a scoring",
                        "{C:attention}Odd{} and {C:attention}Even{} card",
                        "{C:inactive}(Currently {X:mult,C:white}X#2#{C:inactive} Mult)"
                    },
                    {
                        "{C:unik_caption,s:0.7,E:1}Teehee! It's time I join in on the fun!{}",
                        "{C:dark_edition,s:0.7,E:2}Floating Sprite by : 70UNIK{}",
                        "{C:dark_edition,s:0.7,E:2}Character by : KittyKnight{}",
                        "{C:unik_ancient,s:0.7,E:2}Origin : Balatro - Extra Credit{}",
                    },
                }, 
                unlock = { --test
                    "{E:1,s:1.3}?????"
                }
            }, 
            j_unik_foundation = {
                name = 'Foundation',
                text = {
                    "After playing {C:attention}#2#{} hands",
                    "sell this card to create",
                    "a {C:attention}random{} {C:unik_ancient}Ancient{} Joker",
					"{C:inactive}(Currently #1#/#2#){}",
                    "{C:inactive,E:1,s:0.7}It will be worth it in the end!{}",
                },
                unlock = { --done
                    "Obtain an",
                    "{C:unik_ancient}Ancient{} Joker"
                }
            },
            j_unik_broken_scale = {
                name = 'Broken Scale',
                text = {
                    {
                        "Scaling {C:attention}Jokers",
                    "scale {C:red}1/3 as fast{}",
                    },
                    {
                        "{E:2,C:red}Self destructs{}",
					"after {C:attention}#2#{} rounds",
                    "{C:inactive}(Currently {C:attention}#1#/#2#{C:inactive} rounds){}",
                    },
                    
                    
                }
            },
            j_unik_lockpick = {
                name = 'Lockpick',
                text = {
                    "You can now {C:red}banish",
                    "{C:unik_eternal}Eternal{} Jokers for",
                    "{E:2,C:red}negative{} sell value",
                },
                unlock = { --DONE
                    "Fill your Joker slots",
                    "with {C:unik_eternal}Eternal{} Jokers",
                }
            },
            j_unik_double_container = {
                name = "Double Container",
                text = {
                    "{C:attention}Retrigger{} all {C:attention}held{} in",
                    "consumable effects {C:attention}#1#{} time(s)",
                },
            },
            j_unik_pibby={
                name = "Pibby",
                text = {
                    {
                        "This Joker gains {X:mult,C:white}Xmult{}",
                        "equal to the {C:attention}sum of{}",
                        "scoring ranks divided by {C:attention}#1#{},",
                        "{C:inactive}(Currently {X:mult,C:white}X#2#{C:inactive} Mult)",
                    },
                    {
                        "{C:unik_caption,s:0.7,E:1}#3#{}",
                        "{C:dark_edition,s:0.7,E:2}Floating Sprite by : 70UNIK{}",
                        "{C:unik_ancient,s:0.7,E:2}Origin : Learning with Pibby{}",
                    },

                }
            },
            j_unik_lone_despot={
                name = "Lone Despot",
                text = {
                    "{X:unik_emult,C:white}^#1#{} Mult if played hand",
                    "{C:attention}only contains{} a",
                    "single {C:attention}King{}",
                },
                unlock = { --DONE
                    "Play a hand with",
                    "only a single {C:attention}King{} of {C:spades}Spades",
                }
            },
            j_unik_epic_blind_sauce = {
                name = "Epic Blind Sauce", --SUBJECT TO NAME AND  THEME CHANGE
                text = {
                    {
                        "{X:mult,C:white}X#1#{} Mult", --likely X5 or X6 Mult or ^1.25 Mult 
                    },
                    {
                         "All {C:attention}Small{} and {C:attention}Big Blinds",
                    "become {C:attention}Boss Blinds",
                    "All {C:attention}Boss Blinds{} become",
                    "{C:attention}Finisher Blinds"
                    },
                    
                   
                },
            },
            j_unik_cobblestone = {
                name = "Cobblestone",
                text = {
                    "{C:attention}Rankless and suitless",
                    "cards each give",
                    "{X:chips,C:white}X#1#{} Chips"
                },
                unlock = { --done
                    "Have at least {C:attention}#1#",
                    "{C:attention}Rankless and suitless{} cards",
                    "in your deck"
                }
            },
            j_unik_epic_riffin = {
                name = "Epic Riffin'",
                text = {
                    "When {C:attention}Boss Blind{} is selected,",
                    "create an {C:cry_epic}Epic{} {C:attention}Joker",
                    "{C:inactive}(Must have room)",
                },
                unlock = { --N/A
                    "Gain an {C:cry_epic}Epic{} Joker",
                    "from {C:attention}#1#",
                }
            },
            j_unik_riff_rare = {
                name = "Riff Rare",
                text = {
                    "When {C:attention}Big Blind{} or",
                    "{C:attention}Boss Blind{} is selected,",
                    "create a {C:red}Rare{} {C:attention}Joker",
                    "{C:inactive}(Must have room)",
                },
                unlock = { --DONE
                    "Gain a {C:red}Rare{} Joker",
                    "from {C:attention}#1#",
                }
            },
            j_unik_borg_cube = {
                name = "Borg Cube",
                text = {
                    "Other {C:dark_edition}Steel Editioned",
                    "cards give {X:mult,C:white}X#1#{} mult",
                    "when held or on Jokers",
                }
            },
            j_unik_invisible_card = {
                name = "Invisible Card",
                text = {
                    "{C:green}#1# in #2#{} chance to not",
                    "gain {C:dark_edition}+#3#{} Joker slot#<s>3#",
                    "when a {C:attention}booster pack{}",
                    "is skipped",
                    "{C:inactive}(Currently {C:dark_edition}+#4#{C:inactive} slots)",
                    "{C:inactive,s:0.8s}(Capped at {C:dark_edition}+#5#{C:inactive} slots)",
                },
                unlock = { --done
					"Skip {C:attention}#1#",
					"Booster Pack#<s>1# in",
                    "a single run",
				},
            },
            j_unik_invisible_card_full = {
                name = "Invisible Card",
                text = {
                    "{C:dark_edition}+#4#{} Joker slot#<s>4#",
                },
                unlock = { --done
					"Skip {C:attention}#1#",
					"Booster Pack#<s>1# in",
                    "a single run",
				},
            },
            --next batch of 8 base jokers
            j_unik_fat_joker = { --+2 Mult per card above (starting deck size*0.5) full deck (uncommon) [CODE DONE]
                name = "Fat Joker",
                text = {
                    "{C:mult}+#1#{} Mult per",
                    "card above {C:attention}#2#",
                    "in your full deck",
                    "{C:inactive}(Currently {C:mult}+#3#{C:inactive} Mult)"
                }
            },
            -- j_unik_notifications = { --common --too janky
            --     name = "Notifications",
            --     text = {
            --         "Gain {C:chips}+#1#{} Chip#<s>1#",
            --         "per card {C:attention}status trigger{}",
            --         "{C:inactive}(Currently {C:chips}+#2#{C:inactive} Chips)"
            --     }
            -- },
            j_unik_copycat = { --rare, immutable. Acts as a slightly buffed blueprint. [CODE DONE]
                name = "Traced Art",
                text = {
                    "Retrigger the",
                    "rightmost {C:attention}Joker{}",
                    --"{C:inactive,s:0.7}(Similar but act)", --important notice
                },
                unlock = { --DONE
                    "Discard a {C:attention}Flush Five",
                }
            },
            j_unik_skipping_stones = { --skipping stones (common) [CODE DONE]
                name = "Skipping Stones",
                text = {
                    "Retrigger all played",
                    "{C:attention}Rankless and {C:attention}Suitless{}",
                    "cards {C:attention}#1#{} time#<s>1#",
                },
                unlock = { --done
                    "Play a {C:attention}Bulwark",
                }
            },
            j_unik_chipzel = {  -- [CODE DONE]
                name = "Chipzel", --every bonus card triggered gives X1.15 chips, then increase this by 0.15 (Uncommon). Becomes rare and 0.1 in modest (literally chain lightning from extra credit)
                text = {
                    "Scored {C:attention}Bonus Cards",
                    "give {X:chips,C:white}X#1#{} Chips,",
                    "then increase this",
                    "by {X:chips,C:white}X#2#{} Chips",
                    "{C:inactive}(Resets after hand)",
                },
                unlock = { --done
                    "Play a hand with",
                    "{C:attention}#1# Bonus Card#<s>1#",
                }
            },
            j_unik_minimized = { --rare 
                name = "Minimized",
                text = {
                    {
                         "All {C:attention}Face{} cards",
                    "are considered {C:attention}Jacks",
                    },
                    {
                             "All {C:attention}numbered{} cards",
                    "are considered {C:attention}2s",
                    "{C:inactive}(Cancels out Maximized)",
                    },
                   
               
                },
                unlock = { --done
					"Play a {C:attention}Flush Five{}",
					"of {C:attention}2s",
				},
            },
            j_cry_maximized_alt = { 
				name = "Maximized",
				text = {
                    {
                        				"All {C:attention}face{} cards",
					"are considered {C:attention}Kings{},",
                    },
                    {
                        "all {C:attention}numbered{} cards",
					"are considered {C:attention}10s{}",
                    "{C:inactive}(Cancels out Minimized)",
                    },
	
					
				},
				unlock = { --N/A
					"Play a {C:attention}Flush Five{}",
					"of {C:attention}Kings",
				},
			},
            j_unik_joker_dollar = { --uncommon
                name = "Joker Dollars",
                text = {
                    {
                         "Earn {C:money}$#1#{} at", --earn $0
                    "end of round",
                    },
                    {
                        "Increase payout by {C:money}$#2#{}", --+$3 per dollar card held.
                    "for each {C:attention}Dollar Card",
                    "held after round",
                    },
                   
                    
                }
            },
            j_unik_poppy = {
                name = "Poppy", --Retrigger rightmost card for every hand or discard used
                text = {
                    {
                        "Retrigger {C:attention}rightmost",
                        "scored card for",
                        "every {C:blue}Hand{} or {C:attention}2{} {C:red}discards{}",
                        "lost in round", --that means the needle and the water will give an instant (hands - 1 or discards) triggers.
                        "{C:inactive}(Currently {C:attention}#1#{C:inactive} retriggers)", --#max 1000 retriggers.
                    },
                    {
                        "{C:unik_caption,s:0.7,E:1}#2#{}",
                        "{C:dark_edition,s:0.7,E:2}Floating Sprite by : 70UNIK{}",
                        "{C:unik_ancient,s:0.7,E:2}Origin : Dandy's World{}",
                    },
                },
                unlock = { --done
                    "Retrigger a card {C:attention}#1#{} time#<s>1#",
                }
            },
            j_unik_kouign_amann_cookie = { --Retrigger all light cards and reduce their requirements by 10% per trigger. (RARE)
                name = "Kouign Amann Cookie",
                text = {
                    {
                        "Scored {C:unik_light_suit}Light Suits",
                        "give {X:mult,C:white}X#1#{} Mult",
                       
                    },
                    {
                         "Increases by {X:mult,C:white}X#2#{} Mult",
                        "for each {C:attention}unique {C:unik_light_suit}Light Suit",
                        "in scoring hand",
                        "{C:inactive}(Capped at {X:mult,C:white}X#4#{C:inactive} Mult)",
                    },
                    {
                        "{C:unik_caption,s:0.7,E:1}#3#{}",
                        "{C:dark_edition,s:0.7,E:2}Floating Sprite by : 70UNIK{}",
                        "{C:unik_ancient,s:0.7,E:2}Origin : Cookie Run{}",
                    },


                },
                unlock = { --test
                    "Play a {C:attention}Spectrum{} with",
                    "at least {C:attention}#1# {C:unik_light_suit}Light Suits{} present",
                }
            },
            j_unik_hacker = {
                name = "Hacker",
                text = {
                    "{C:green}#1# in #2#{} chance for each played",
                    "{C:attention}2{}, {C:attention}3{}, {C:attention}4{} or {C:attention}5{} to not",
                    "create a {C:cry_code}Code Card",
                    "{C:inactive}(Must have room)"
                }
            },
            j_unik_tax_haven={
                name = "Tax Haven",
                text = {
                    {
                        "{C:attention}Remove{} all {C:unik_rental}Rental{} Stickers",
                    "on all owned",
                    "Jokers and cards",
                    },
                    {
                        "{C:red}Lose{} {C:money}$#1#{} per Sticker removed",
                    },
                    
                    
                },
                unlock = { --done
                    "{C:red}Lose {C:money}$#1#{} from",
                    "{C:unik_rental}Rental{} Jokers in",
                    "a single round"
                }
            },

            j_unik_instant_gratification={
                name = "Instant Gratification",
                text = {
                    "Earn {C:money}$#1#{} per {C:red}Discard",
                    "lost in round",
                },
                unlock = { --done
                    "Win with {C:attention}#1#",
                }
            },
            j_unik_golden_glove={
                name = "Golden Glove",
                text = {
                    "Earn {C:money}$#1#{} per {C:blue}hand",
                    "lost in round",
                }
            },
            j_unik_last_tile={
                name = "Last Tile",
                text = {
                    "Add {C:dark_edition}Glittergrid{} to scored cards",
                    "on {C:attention}final{} hand",
                    "{E:2,C:red}Self Destructs{}"
                }
            },
            j_unik_xchips_hater={
                name = "XCHIPS IS NOT VANILLA!!!!!",
                text = {
                    {
                        "{X:chips,C:white}XChips{}, {X:unik_echips,C:white}^Chips{}, etc... cards and Jokers",
                    "will {C:red}not trigger{} and are {C:red}destroyed{} instead",
                    },
                    {
                        "{C:red}Self destructs{} after {C:attention}#1#",
                    "{C:attention}consecutive{} rounds without",
                    "attempted {X:chips,C:white}XChips{}, {X:unik_echips,C:white}^Chips{}, etc... triggers",
                    "{C:inactive}(Currently {C:attention}#2#{C:inactive})",
                    },
                    
                    
                },
            },
            j_unik_robert={
                name = "Robert",
                text = {
                    {
                        "{C:green}#1# in #2#{} chance card is",
                        "drawn {C:red}face-down{}",
                        
                    },
                    {
                        "{C:red}Self destructs{} when a hand", 
                        "containing {C:attention}#3#{} or more scoring",
                        "{C:red}face-down{} cards is played",
                        "or {C:unik_wheel_color}The Wheel{} is triggered",
                    },
                    {
                        "{C:inactive,s:0.7,E:2}It now targets you, for no reason.{}",   
                        "{C:dark_edition,s:0.7,E:2}Floating Sprite by : 70UNIK{}",
                        "{C:unik_ancient,s:0.7,E:2}Origin : Rubber{}",   
                    },
                }
            },
            j_unik_abandoned_house={
                name = "Boarded-Up House",
                text = {
                    {
                        "{C:attention}First drawn{} hand is",
                    "drawn {C:red}face-down{}",
                    },
                    {
                        "{C:red}Self destructs{} when a hand", 
                    "containing {C:attention}#3# all scoring",
                    "{C:red}face-down{} cards is played",
                    "or {C:unik_house_color}The House{} is triggered",
                    },
                    
                    
                }
            },
            j_unik_decaying_tooth={
                name = "Decaying Tooth",
                text = {
                    {
                        "{C:red}Lose {C:gold}$#1#{} per card played",
                    },
                    {
                        "{C:red}Self destructs{} after earning",
                    "at least {C:gold}$#2#{} per hand or",
                    "{C:unik_tooth_color}The Tooth{} is triggered",
                    },
                    
                    
                }
            },
            j_unik_astral_bottle = {
                name = "Nostalgic Astral in a Bottle",
                text = {
                    {
                        "{X:unik_emult,C:white}^#1#{} Mult after scoring",
                    },
                    {
                        "Sell to add {C:dark_edition}Astral{} and",
                    "{C:unik_perishable}Perishable{} to a {C:attention}random{} Joker",
                    },
                    
                    
                },
            },
            

            --NEW JOKERS
            j_unik_earthmover = {
                name = "1000-THR \"Earthmover\"",
                 text = {
                    {
                        "When {C:attention}Boss Blind{} is selected",
                    "{X:unik_void_color,C:unik_eye_searing_red}^#1#{} Blind Size",
                    },
                    {
                        "After defeat, create a {C:dark_edition}negative",
                    "{C:unik_ancient}Awakening{} and {C:red,E:2}Self Destruct",
                    },
                    
                    
                },
                unlock = { --done
                    "Obtain an",
                    "{C:unik_ancient}Ancient{} Joker"
                }
            },
            j_unik_euclid = {
                name = "Euclid",
                text = {
                    "Each scored {C:attention}2{}, {C:attention}3{}, {C:attention}5{}, {C:attention}7{} or {C:attention}Ace{}",
                    "gives {C:chips}+#1#{} Chips",
                }
            },

            j_unik_D16 = {
                name = "D-16",
                text = {
                    "Gain {X:mult,C:white}X#1#{} Mult whenever",
                    "a {C:green}probability {C:attention}fails",
                    "{C:inactive}(Currently {X:mult,C:white}X#2#{C:inactive} Mult)",
                    "{C:inactive}(#3#/#4# consecutive fails...)",
                }
            },
            j_unik_megatron = {
                name = "Megatron",
                text= {
                    {
                        "{X:mult,C:white}X#1#{} Mult whenever",
                        "a {C:green}probability {C:attention}fails",
                        
                    },
                    {
                        "{C:red}Destroy{} a random Joker",
                        "or {X:unik_void_color,E:2,C:red}^#2#{} Blind Size if no",
                        "destroyable Jokers owned when",
                        "a {C:green}probability {C:attention}succeeds",
                    },
                    {
                        "{C:unik_caption,s:0.7,E:1}#3#{}",
                        "{C:dark_edition,s:0.7,E:2}Floating Sprite by : 70UNIK{}",
                        "{C:unik_ancient,s:0.7,E:2}Origin : Transformers One{}",
                    },
                },
                unlock = { --DONE
                    "{E:2,C:red}Banish {C:attention}#1#{} with",
                    "it's own effect"
                }
            },

            --V0.5
            
            j_unik_torn_dress = {
                name = "Torn Dress",
                text = {
                    "Gain {X:mult,C:white}X#1#{} Mult",
                    "whenever a {C:unik_unik}Pink Card",
                    "has been {C:attention}destroyed",
                    "{C:inactive}(Currently {X:mult,C:white}X#2#{C:inactive} Mult)",
                }
            },
            j_unik_beaver = {
                name = "Beaver",
                text = {
                    "Held {C:attention}Timber{} cards",
                    "each give {X:mult,C:white}X#1#{} Mult", --Xlog_100(Mult)
                    "and Mult {X:mult,C:white}Xlog_#2#(Mult)"
                },
                unlock = { --done
                    "Play {C:attention}#1# Timber Card#<s>1#",
                }
            },
            j_unik_niko = {
                name = "Niko",
                text = {
                    {
                        "On the {C:attention}first{} hand",
                        "the first {C:attention}#1#{} played",
                        "{C:unik_light_suit}Light Suit{} cards",
                        "permanently gain {C:attention}+#2#{} Retrigger#<s>2#"
                    },
                    {
                        "{C:unik_caption,s:0.7,E:1}#3#{}",
                        "{C:dark_edition,s:0.7,E:2}Floating Sprite by : 70UNIK{}",
                        "{C:unik_ancient,s:0.7,E:2}Origin : Oneshot{}",
                    },

                },
                unlock = { --test
                    "Win in {C:attention}#1#",
                    "With {C:attention}#2#"
                }
            }, 
            --april fools "Ancient Joker"
            j_unik_niko_ancient = {
                name = "Ancient Niko",
                text = {
                    {
                        "On the {C:attention}first{} hand",
                        "the first {C:attention}#1#{} played",
                        "{C:unik_light_suit}Light Suit{} cards",
                        "permanently gain {C:attention}+#2#{} Retrigger#<s>2#"
                    },
                },
                unlock = { --test
                    "Win in {C:attention}#1#",
                    "With {C:attention}#2#"
                }
            },
            j_unik_sundae_cookie = {
                name = "Sundae Cookie",
                text = {
                    {
                        "On the {C:attention}final{} hand", --since rescores are considered "stronger" than retriggers, makes sense for rescores to be set back.
                        "the first {C:attention}#1#{} played",
                        "{C:unik_dark_suit}Dark Suit{} cards",
                        "permanently gain {C:unik_copper}+#2# Rescore#<s>2#"
                    },
                    {
                        "{C:unik_caption,s:0.7,E:1}#3#{}",
                        "{C:dark_edition,s:0.7,E:2}Floating Sprite by : 70UNIK{}",
                        "{C:unik_ancient,s:0.7,E:2}Origin : Cookie Run - Tower of Adventures{}",
                    },

                },
                unlock = { --test
                    "Win in {C:attention}#1#",
                    "With {C:attention}#2#"
                }
            },    
            j_unik_sundae_cookie_ancient = {
                name = "Ancient Sundae Cookie",
                text = {
                    {
                        "On the {C:attention}final{} hand", --since rescores are considered "stronger" than retriggers, makes sense for rescores to be set back.
                        "the first {C:attention}#1#{} played",
                        "{C:unik_dark_suit}Dark Suit{} cards",
                        "permanently gain {C:unik_copper}+#2# Rescore#<s>2#"
                    },
                },
                unlock = { --test
                    "Win in {C:attention}#1#",
                    "With {C:attention}#2#"
                }
            },    
            j_unik_night_skyline = {
                name = "Night Skyline",
                text = {
                    {
                        "Scored {C:unik_dark_suit}Dark Suits",
                    "give {X:mult,C:white}X#1#{} Mult",
                    },
                    {
                        "Increases by {X:mult,C:white}X#2#{} Mult",
                    "for each {C:unik_dark_suit}Dark Suit",
                    "in scoring hand",
                    },
                    
                    
                }
            },
            j_unik_it_prints_money = {
                name = "IT PRINTS MONEY!!!", --meme joker cause of that meme
                text = {
                    "Played and {C:attention}unscoring",
                    "cards become {C:attention}Dollar Cards",
                }
            },
            j_unik_brownie = {
                name = "Brownie",
                text = {
                    {
                        "Scored {C:attention}cards{} each give",
                    "{X:mult,C:white}X#1#{} Mult",
                    },
                    {
                         "Loses {X:mult,C:white}X#2#{} Mult",
                    "when triggered",
                    },
                }
            },
            j_unik_brownie_depleted = {
                name = "Brownie",
                text = {
                    {
                        "Scored {C:attention}cards{} each give",
                    "{X:mult,C:white}X#1#{} Mult",
                    },
                    {
                         "Loses {X:mult,C:white}X#2#{} Mult",
                    "when triggered",
                    },
                    {
                        "{C:red,E:2}Self Destructs{} at",
                    "{X:mult,C:white}X#3#{} Mult"
                    },
                    
                   
                    
                }
            },
            j_unik_up_n_go = {
                name = "Up & Go",
                text = {
                    "{X:mult,C:white}X#1#{} Mult for",
                    "the next {C:attention}#2#{} Round#<s>2#"
                }
            },
            j_unik_better_riffin = {
                name = "Better Riffin'",
                text = {
                    "Create an {C:uncommon}Uncommon Joker",
                    "when {C:attention}Blind{} is selected",
                    "{C:inactive}(Must have room)",
                },
                unlock = { --DONE
                    "Obtain an {C:uncommon}Uncommon{} Joker",
                    "from {C:attention}#1#"
                }
            },
            j_unik_double_up = {
                name = "Supersize",
                text = {
                    "When a {C:attention}Tag{} is obtained",
                    "create {C:attention}#1#{} copies of it",
                }
            },
            --11
            j_unik_lobotomy_needle = {
                name = "Lobotomy Needle",
                text = {
                    {
                        "{C:attention}X#1#{} Blind Size and",
                    "set {C:blue}Hands{} to {C:red}1{}",
                    },
                    {
                        "{C:red,E:2}Self destructs{} after",
                    "playing {C:attention}#1#{} Hands",
                    "or {C:unik_needle_color}The Needle{} is triggered",  
                    },
                    
                    
                }
            },
             j_unik_base_camp = {
                name = "Base Camp",
                text = {
                    {
                        "Gains {C:attention}double{} the bonuses of",
                    "all {C:unik_summit}Summit{} cards",
                    "used this run",
                    },
                    {
                        "{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult, {C:chips}+#2#{C:inactive} chips,",
                    "{C:inactive}{X:mult,C:white}X#3#{C:inactive} Mult, {X:chips,C:white}X#4#{C:inactive} chips,",
                    "{C:inactive}{C:gold}$#7#{C:inactive} after round)",
                    "{C:inactive,s:0.8}(Money is X1)",
                    },
                    
                    
                }
            },
            j_unik_base_camp1 = {
                name = "Base Camp",
                text = {
                    {
                        "Gains {C:attention}double{} the bonuses of",
                    "all {C:unik_summit}Summit{} cards",
                    "used this run",
                    },
                    {
                        "{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult, {C:chips}+#2#{C:inactive} chips,",
                    "{C:inactive}{X:mult,C:white}X#3#{C:inactive} Mult, {X:chips,C:white}X#4#{C:inactive} chips,",
                    "{C:inactive}{C:gold}$#7#{C:inactive} after round)",
                    "{C:inactive,s:0.8}(Money is X1)",
                    },
                    
                    
                }
            },
            j_unik_base_camp2 = {
                name = "Base Camp",
                text = {
                    {
                        "Gains {C:attention}double{} the bonuses of",
                    "all {C:unik_summit}Summit{} cards",
                    "used this run",
                    },
                    {
                        "{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult, {C:chips}+#2#{C:inactive} chips,",
                    "{C:inactive}{X:mult,C:white}X#3#{C:inactive} Mult, {X:chips,C:white}X#4#{C:inactive} chips,",
                    "{C:inactive}{C:gold}$#7#{C:inactive} after round,",
                    "{C:inactive}{X:unik_emult,C:white}^#5#{C:inactive} Mult)",
                    "{C:inactive,s:0.8}(Exponentials and Money are X1)",
                    },
                    
                    
                }
            },
            j_unik_base_camp3 = {
                name = "Base Camp",
                text = {
                    {
                        "Gains {C:attention}double{} the bonuses of",
                    "all {C:unik_summit}Summit{} cards",
                    "used this run",
                    },
                    {
                         "{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult, {C:chips}+#2#{C:inactive} chips,",
                    "{C:inactive}{X:mult,C:white}X#3#{C:inactive} Mult, {X:chips,C:white}X#4#{C:inactive} chips,",
                    "{C:inactive}{C:gold}$#7#{C:inactive} after round,",
                    "{C:inactive}{X:unik_echips,C:white}^#6#{C:inactive} chips)",
                    "{C:inactive,s:0.8}(Exponentials and Money are X1)",
                    },
                    
                   
                }
            },  
            j_unik_base_camp4 = {
                name = "Base Camp",
                text = {
                    {
                        "Gains {C:attention}double{} the bonuses of",
                    "all {C:unik_summit}Summit{} cards",
                    "used this run",
                    },
                    {
                        "{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult, {C:chips}+#2#{C:inactive} chips,",
                    "{C:inactive}{X:mult,C:white}X#3#{C:inactive} Mult, {X:chips,C:white}X#4#{C:inactive} chips,",
                    "{C:inactive}{C:gold}$#7#{C:inactive} after round,",
                    "{C:inactive}{X:unik_emult,C:white}^#5#{C:inactive} Mult, {X:unik_echips,C:white}^#6#{C:inactive} chips)",
                    "{C:inactive,s:0.8}(Exponentials and Money are X1)",
                    },
                    
                    
                }
            },
            --13 (12 usable)
            j_unik_multesers = { --scored cards give +10 Mult, loses 1 Mult when +chips is triggered from Jokers, immediately eaten if Xchips or higher is triggered
                name = "Multesers",
                text = {
                    {
                        "Scored cards give",
                        "{C:mult}#4##1#{} Mult, loses",
                        "{C:mult}-#2#{} Mult when {C:chips}+Chips{}",
                        "is triggered",
                    },
                    {
                        "{C:red,E:2}Destroyed{} if {X:chips,C:white}XChips{} or higher",
                    "are triggered",
                    },
                    
                }
            },
            j_unik_multesers_depleted = { --scored cards give +10 Mult, loses 1 Mult when +chips is triggered from Jokers, immediately eaten if Xchips or higher is triggered
                name = "Multesers",
                text = {
                    {
                        "Scored cards give",
                    "{C:mult}#4##1#{} Mult, loses",
                    "{C:mult}-#2#{} Mult when {C:chips}+Chips{}",
                    "is triggered",
                    },
                    {
                         "{C:red,E:2}Destroyed{} if {X:chips,C:white}XChips{} or higher",
                    "are triggered or at {C:mult}#3#{} Mult",
                    },
                    
                   
                }
            },
            j_unik_welfare_payment = {
                name = "Welfare Payment",
                text = {
                    "Earn {C:gold}$#1#{} every",
                    "{C:gold}$#2#{} below the",
                    "{C:attention}Interest Limit{} at",
                    "the end of round",
                },
                unlock = { --done
                    "Redeem {C:attention}Seed Money{} while",
                    "Interest is {C:red}disabled"
                }
            },
            j_unik_preservatives = {
                name = "Preservatives",
                text = {
                    "Remove all {C:unik_perishable}Perishable",
                    "stickers from the",
                    "next {C:attention}#1#{} Jokers",
                },
                unlock = { --done
                    "Obtain a {C:unik_perishable}Perishable{} or",
                    "{C:red}Disposable{} {C:attention}#1#",
                    "or {C:attention}#2#",--blueprint or brainstorm
                }
            },  
            j_unik_stamp_spam = {
                name = "Stamp Spam",
                text = {
                    {
                        "Add random {C:attention}Seals",
                    "to all scoring cards",
                    "if played hand",
                    "contains a {C:attention}Spectrum",   
                    },
                    {
                        "{C:red,E:2}Self destructs{} after",
                    "{C:attention}#1#{} trigger#<s>1#"
                    },
                         
                    
                },
                unlock = { --test
                    "Have at least {C:attention}#1#{}",
                    "unique {C:dark_edition}seal#<s>1#{} in",
                    "your deck"
                }
            },
            j_unik_bun_bun = {
                name = "Bun Bun",
                text = {
                    {
                        "Gives {X:mult,C:white}Xmult{} equal to", --X1 + 11 x 0.05
                        "{C:attention}(1+Scoring Card's rank x #1#)",
                        "when a card is scored",
                    },
                    {
                        "{C:unik_caption,s:0.7,E:1}#3#{}",
                        "{C:dark_edition,s:0.7,E:2}Floating Sprite by : 70UNIK{}",
                        "{C:unik_ancient,s:0.7,E:2}Origin : Learning with Pibby{}",
                    },


                }
            },
            j_unik_reggie = {
                name = "Reggie",
                text = {
                    {
                        "{C:unik_copper}Rescore{} all scored",
                        "{C:unik_unik_color}Pink Cards{} {C:attention}#1#{} time",
                    },
                    {
                        "{C:unik_caption,s:0.7,E:1}#2#{}",
                        "{C:dark_edition,s:0.7,E:2}Floating Sprite by : 70UNIK{}",
                        "{C:dark_edition,s:0.7,E:2}Character by : Whygena{}",
                    },


                }
            },
            j_unik_numerical_reinforcement = {
                name = "Taped 7",
                text = {
                    "Played {C:unik_unik_color}Pink Cards{} give",
                    "{C:blue}+#1#{} Chips when",
                    "{C:attention}scored{} and are",
                    "no longer {C:red}destroyed{}",
                },
                unlock = { --DONE
                    "{C:red}Destroy{} a {C:unik_unik_color}Pink Card{}",
                    "with it's own effect"
                }
            },

            j_unik_compounding_interest = {
                name = "Compounding Interest",
                text = {
                    "Earn {X:money,C:white}$X#1#{} of your", --X0.15 of your current money, lower than to the moon, but with a MUCH HIGHER cap.
                    "{C:attention}current money{} at the",
                    "end of round",
                    "{C:inactive}(Capped at {C:money}$#2#{C:inactive})", --capped at $200, aka at $2000
                }
            },
            j_unik_antijoker = {
                name = "Antijoker",
                text = {
                    "After {C:attention}#1#{} round#<s>1#",
                    "sell this card to",
                    "add {C:dark_edition}Negative{} to a",
                    "random {C:attention}Joker",
                    "{C:inactive}(Currently {C:attention}#2#/#1#{C:inactive})"
                },
                unlock = { --DONE
                    "{C:red}Die{} due to",
                    "overusing {C:spectral}Ectoplasm"
                }
            },
            j_unik_hall_of_mirrors = {
                name = "Mirror Maze",
                text = {
                    "{C:unik_copper}Rescore{} all scored",
                    "{C:attention}Glass Cards {C:attention}#1#{} time"
                },
            },
            j_unik_perk_lottery = {
                name = "Perk Lottery",
                text = {
                    "{C:green}#1# in #2#{} chance", --1 in 2 chance
                    "to {C:red}not{} gain {C:attention}+#3#{} choice",
                    "after selecting in {C:attention}Booster Packs",
                }
            },
            j_unik_antivirus = {
                name = "Antivirus",
                text = {
                    "Playing Cards gain",
                    "{C:attention}Shielded{} when {C:attention}enhanced",
                },
                unlock = { --test
                    "Play a {C:attention}#1#{} card hand",
                    "consisting of only",
                    "{C:red}debuffed{} cards"
                }
            },
            j_unik_malicious_face = {
                name = "Malicious Face",
                 text = {
                    {
                         "When {C:attention}Boss Blind{} is selected",
                    "{C:red}X#1#{} Blind Size",
                    },
                    {
                        "After defeat, create a {C:dark_edition}negative",
                    "{C:spectral}Black Hole{} and {C:red,E:2}Self Destruct",
                    },
                   
                    
                },
            },


            j_unik_bun_bun_corrupted = {
                name = "B?N 3UN?",
                text = {
                    --misprint/Error type shit
                    --All cards in shops are corrupted,
                    --only becomes sellable after 1-10 rounds
                    --A random card played becomes corrupted
                    -- when sold, create 3 corrupted detrimental jokers.
                }
            },
            j_unik_blossom = {
                name = "Blossom",
                text = {
                    {
                        "{C:unik_copper}Rescore{} the {C:attention}first{} card {C:attention}#1#{} times",
                        "and the {C:attention}last{} scoring card {C:attention}#2#{} time",
                    },
                    {
                        "{C:unik_caption,s:0.7,E:1}#3#{}",
                        "{C:dark_edition,s:0.7,E:2}Floating Sprite by : 70UNIK{}",
                        "{C:unik_ancient,s:0.7,E:2}Origin : Powerpuff Girls{}",
                    },


                }
            },
            j_unik_energy_compressor = {
                name = "Energy Compressor",
                text = {
                    "{C:attention}Store{} all non-additive",
                    "{C:red}Mult{} and {C:chips}Chip{} effects",
                    "then release them {C:attention}in set order{} of",
                    "{X:purple,C:white}Multiplicative{}, {X:purple,C:white}Loglinear{}",
                    "{X:dark_edition,C:white}Exponential{} effects"
                }
            },
            --create a summit card if played hand contains a straight and a 10 (uncommon)
            j_unik_road_sign = {
                name = "Road Sign",
                text = {
                    "Create a {C:unik_summit}Summit{} Card if",
                    "played hand contains a",
                    "{C:attention}Straight{} and a {C:attention}10"
                }
            },

            j_unik_electroplating = {
                name = "Electroplating",
                text = {
                    "Played and scoring cards",
                    "with a {C:unik_copper}Copper Seal",
                    "permanently gain {C:attention}+#1#",
                    "{C:unik_copper}Rescore#<s>1#{} and {C:red}loses",
                    "it's seal"
                }
            },
            j_unik_splits = {
                name = "Splits", --rare, but only appears after gros michael self banishes or is banished, pseudo epic
                text = {
                    {
                        "Scored cards give",
                        "{X:red,C:white}X#1#{} Mult", --X1.75 mult
                    },
                    {
                        "Each scored card",
                        "has a {C:green}#2# in #3# chance", --1 in 100 chance
                        "to be {C:red,E:2}destroyed{} after scoring"
                    },
                    {
                        "{C:unik_caption,s:0.7,E:1}#3#{}",
                        "{C:dark_edition,s:0.7,E:2}Floating Sprite by : 70UNIK{}",
                        "{C:unik_ancient,s:0.7,E:2}Origin : FUNHOUSE{}",
                    },
                },
                unlock = { --Joker Not implemented yet
                    "{C:red}Banish{} {C:attention}Cavendish",
                }
            },

            --Bunco crossmod Jokers
            j_unik_bunc_king_minos = {
                name =  "The Corpse of King Minos", --Poly mino... gettit?
                 text = {
                    {
                        "When {C:attention}Boss Blind{} is selected",
                    "{X:unik_void_color,C:unik_eye_searing_red}^#1#{} Blind Size", -- ^1.1 Blind Size
                    "and create a {C:red}Handcuffs Tag",
                    },
                    {
                        "After defeat, create a {C:dark_edition}negative",
                    "{C:bunco_virtual_dark}The 8{} and {C:red,E:2}Self Destruct",
                    },
                    
                    
                },
            },
            j_unik_bunc_eternal_fuel = { --uncommon
                name = "Eternal Fuel",
                text = {
                    {
                        "Remove {C:red}Reactive{} from",
                    "all {C:attention}Jokers{} and cards",
                    },
                    {
                        "Gain a {C:red}Vessel Tag{}",
                    "per Sticker removed",
                    "{C:inactive,s:0.8}(Removes debuffs if present)"
                    },
                    
                    
                }
            },
            j_unik_bunc_domino_shield = { --common
                name = "Domino Shield",
                text = {
                    "{C:red}Scattering{} Jokers",
                    "{C:attention}no longer{} {C:red}destroy",
                    "adjacent Jokers",
                }
            },
            j_unik_bunc_haste = { --common
                name = "Haste",
                text = {
                    "{C:red}Hindered{} Jokers",
                    "are immediately {C:attention}removed",
                    "when {C:attention}sold",
                }
            },
            j_unik_bunc_cyborg = {
                name = "Cyborg",
                text = {
                    "{C:attention}Rescore{} all",
                    "non-Copper Cards",
                    "if a {C:attention}Copper Card",
                    "has {C:attention}rescored",
                }
            },
            j_unik_bunc_neon_rainbows={
                name = "Neon Rainbows",
                text = {
                    "Scored {C:dark_edition}Fluorescent{} cards",
                    "become {C:dark_edition}Polychrome{}",
                    "and {C:attention}Shielded",
                }
            },
            

            --spectrum shit
            j_unik_the_dynasty = {
                name = "The Dynasty",
                text = {
                "{X:mult,C:white}X#1#{} Mult if played",
                "hand contains",
                "a {C:attention}#2#"
                },
                unlock = { --test
                    "Play a {C:attention}Spectrum",
                }
            },
            j_unik_lurid_joker = {
                name = "Lurid Joker",
                text = {
                "{C:chips}+#1#{} Chips if played",
                "hand contains",
                "a {C:attention}#2#"
                },
                unlock = { --test
                    "Play a {C:attention}Spectrum",
                }
            },
            j_unik_zealous_joker = {
                name = "Zealous Joker",
                text = {
                "{C:mult}+#1#{} Mult if played",
                "hand contains",
                "a {C:attention}#2#"
                },
                unlock = { --test
                    "Play a {C:attention}Spectrum",
                }
            },
            j_unik_pavement_joker = {
                name = "Pavement Joker",
                text = {
                    "Requirements for {C:attention}Straights{},",
                    "{C:attention}Flushes{}, {C:attention}Spectrums",
                    "and {C:attention}of a Kind{} hands",
                    "are reduced by up to {C:attention}#1#",
                    "{C:attention}Rankless{} and {C:attention}Suitless card#<s>1#",
                }
            },
            j_unik_uniku = {
                name = "Uniku",
                text = {
                    "{C:attention}Retrigger{} all scored",
                    "{C:attention}7s{} #1# time#<s>1#"
                }
            },
            j_unik_ghost_joker = {
                name = "Poltergeist",
                text = {
                    "Create a {C:spectral}Spectral{} card",
                    "when {C:attention}Blind{} is selected",
                    "{C:inactive}(Must have room)",
                }
            },
            j_unik_rainbow_river = {
                name = "Rainbow River",
                text = {
                    {
                        "Add random {C:dark_edition}Editions",
                    "to all scoring cards",
                    "if played hand",
                    "contains a {C:attention}Spectrum",    
                    },
                    {
                        "{C:red,E:2}Self destructs{} after",
                    "{C:attention}#1#{} trigger#<s>1#"
                    },
                },
                unlock = { --test
                    "Have at least {C:attention}#1#{}",
                    "unique {C:dark_edition}edition#<s>1#{} in",
                    "your deck"
                }
            },

            j_unik_sacrifice = {
                name = "Sacrifice",
                text = {
                    "{C:red,E:2}Banish{} all {C:attention}sold{} Jokers",
                    "{C:inactive}(Sacrifice excluded)"
                }
            },
            --twin peaks: create 2 summit cards when a spectral card is used
            j_unik_twin_peaks = {
                name = "Twin Peaks",
                text = {
                    "Create {C:attention}#1#{} {C:unik_summit}Summit{} cards",
                    "when a {C:spectral}Spectral{} card is used",
                    "{C:inactive}(Must have room)"
                }
            },

            --NEW SUITS!!!!!
            j_unik_violent_joker = {
                name = "Violent Joker",
                text = {
                    "Played cards with",
                    "{V:1}#2#{} suit give",
                    "{C:mult}+#1#{} Mult when scored",
                }
            },
            j_unik_treacherous_joker = {
                name = "Treacherous Joker",
                text = {
                    "Played cards with",
                    "{V:1}#2#{} suit give",
                    "{C:mult}+#1#{} Mult when scored",
                }
            },
            j_unik_aquamarine = {
                name = "Aquamarine",
                text = {
                    "Played {V:1}#1#{} have a",
                    "{C:green}#2# in #3#{} chance to",
                    "{C:red}not{} be {C:unik_copper}Rescored{} #4# time#<s>4#"
                },
                unlock = {  --DONE
                    "Have at least {E:1,C:attention}#1#",
                    "cards with {E:1,C:unik_noughts}#2#",
                    "suit in your deck",
                },
            },
            j_unik_pink_salt = {
                name = "Himalyan Salt",
                text = {
                    "Scored {V:1}#1#{} have a",
                    "{C:green}#2# in #3#{} chance to",
                    "{C:red}not{} create a {C:unik_summit}Summit Card",
                    "{C:inactive}(Must have room)",
                },
                unlock = {  --DONE
                    "Have at least {E:1,C:attention}#1#",
                    "cards with {E:1,C:unik_crosses}#2#",
                    "suit in your deck",
                },
            },
            --retrigger all crosses, 1 other random suit in deck is debuffed per hand (global variable)
            j_unik_railroad_crossing = {
                name = "Railroad Crossing",
                text = {
                    {
                        "{C:unik_copper}Rescore{} all scored",
                    "{C:unik_crosses}#2#{} #1# time#<s>1#",
                    },
                    {
                        "{C:red}Debuffs{} all but {C:attention}2{} other",
                    "random suits per {C:attention}hand",
                    "{C:inactive}(Currently {V:1}#3#{C:inactive}, {V:2}#4#{C:inactive})",
                    },
                    
                    
                },
                unlock = { --test
                    "Have a deck consisting of",
                    "only {C:unik_crosses,E:1}#1#{}"
                }
            },
            --gain +0.25 Mult when a diamond is scored, gain +1 Mult when a nought is scored
            j_unik_pink_guard = {
                name = "Pink Guard",
                text = {
                    {
                        "Gain {C:mult}+#1#{} Mult when a",
                    "{C:diamonds}#2#{} is scored",
                    },
                    {
                        "Gain {C:mult}+#3#{} Mult when a",
                    "{C:unik_noughts}#4#{} is scored",
                    },
                    {
                        "{C:inactive}(Currently {C:mult}+#5#{C:inactive} Mult)",
                    },
                    
                    
                    
                },
                unlock = { --test
                    "Play a {C:attention}non-Spectrum{} hand",
                    "containing a {C:unik_noughts}#1#",
                    "and a {C:diamonds}#2#"
                }
            },
            --gains X0.075 mult  when a cross is scored, loses X0.1 mult and a 1 in 3 chance to self destruct when a nought or a heart is scored 
            j_unik_vaggie = {

            },
            --gains X0.05 mult when a diamond is scored, loses X0.1 mult and a 1 in 5 chance to self destruct when a heart or a spade is scored
            j_unik_catto_boi = {
                name = "Catto Boi",
                text = {
                    {
                        "{X:mult,C:white}+X#1#{} Mult when a {C:diamonds}#2#{} scores",
                        "{X:mult,C:white}-X#3#{} Mult when a {C:hearts}#4#{} or {C:spades}#5#{} scores",
                        
                    },
                    {
                        "{E:2,C:red}Destroyed{} if falls below {X:mult,C:white}X#6#{} Mult",
                        "{C:inactive}(Currently {X:mult,C:white}X#7#{C:inactive} Mult)"
                    },
                    {
                        "{C:unik_caption,s:0.7,E:1}#8#{}",
                        "{C:dark_edition,s:0.7,E:2}Floating Sprite by : 70UNIK{}",
                        "{C:unik_ancient,s:0.7,E:2}Origin : Catto Boi{}",
                    },
                },
                unlock = { --test
                    "Have a deck consisting of",
                    "only {C:diamonds,E:1}#1#{}"
                }
            },
            j_unik_landfill = {
                name = "Landfill",
                text = {
                    {
                        "{C:chips}+#1#{} Chips per",
                    "played {C:attention}unscoring{} card",
                    },
                    {
                        "{C:chips}#2#{} Chips per card scored",
                    "{C:inactive}(Currently {C:chips}+#3#{C:inactive} Chips)"
                    },
                    
                    
                }
            },
            j_unik_tic_tac = {
                name = "Tic Tac",
                text = {
                    {
                        "Scoring {C:unik_light_suit}Light Suits{} become {C:unik_noughts}#1#",
                    "Scoring {C:unik_dark_suit}Dark Suits{} become {C:unik_crosses}#2#",
                    },
                    {
                        "{E:2,C:red}Destroyed{} after {C:attention}#3#{} trigger#<s>3#",
                    },
                },
                unlock = { --test
                    "Obtain both {C:unik_noughts}#1#{}",
                    "cards and {C:unik_crosses}#2#{} cards"
                }
            },
            j_unik_mountain_dew = {
                name = "Mountain Dew",
                text = {
                    "Create a {C:attention}Double Tag",
                    "when a {C:unik_summit}Summit Card{} is used",
                    "{E:2,C:red}Destroyed{} after {C:attention}#1#{} trigger#<s>1#",
                }
            },


            --more buffs
            j_drunkard = {
                name="Drunkard",
                text={
                    "Gain {C:red}+#1#{} Discard#<s>1# when",
                    "{C:attention}Blind{} is selected",
                },
            },
            j_merry_andy = {
                name="Merry Andy",
                text={
                        "Gain {C:red}+#1#{} Discard#<s>1# when",
                    "{C:attention}Blind{} is selected",
                        "{C:red}#2#{} hand size",
                },
                unlock={
                    "Win a run in {E:1,C:attention}#1#",
                    "or fewer rounds",
                },

            },

            j_mr_bones={
                name="Mr. Bones",
                text={
                    "Prevents Death",
                    "if chips scored",
                    "are at least {C:attention}X#1#",
                    "the Blind Size",
                    "{C:inactive}({C:attention}#2#{C:inactive})",
                    "{s:1.1,C:red,E:2}self destructs{}",
                },
                unlock={
                    "Lose {C:attention,E:1}#1#{} runs",
                    "{C:inactive}(#2#)",
                },
            },
            j_gros_michel = {
                name="Gros Michel",
                text={
                    "{C:mult}+#1#{} Mult",
                    "{C:green}#2# in #3#{} chance to",
                    "{C:red}Self-Banish",
                    "at end of round",
                },
            },
            j_matador = {
                name = "Matador",
                text = {
                    "Earn {C:money}$#1#{} whenever",
                    "the Boss Token {C:attention}Wiggles",
                    "{C:inactive}(Once before each hand)"
                }
            },
            -- j_flower_pot = {
            --     name = "Flower Pot",
            --     text = {
            --         {
            --             "{X:mult,C:white}X#1#{} Mult{} if poker hand",
            --             "contains at least {C:attention}#2#",
            --             "{C:attention}unique{} suits across",
            --             "{C:attention}#3#{} scoring cards"
            --         },
                    
            --     }
            -- },
            j_four_fingers = {
                name = "Four Fingers",
                text={
                    "All {C:attention}Flushes{}, ",
                    "{C:attention}Straights{} and",
                    "{C:attention}Spectrums{} can be",
                    "made with {C:attention}1{} less card",
                },
            },

            j_bunc_crop_circles_noughts = {
                name = "Crop Circles",
                text = {
                    {
                        'Base suit {C:clubs}Clubs{} give {C:mult}+#1#{} Mult,',
                    'Base suit {C:unik_noughts}Noughts{} give {C:mult}+#3#{} Mult,',
                    },
                    {
                        '{C:attention}8s{} give {C:mult}+#2#{} Mult,',
                    '{C:attention}Qs{}, {C:attention}10s{}, {C:attention}9s{}, {C:attention}6s{} give {C:mult}+#3#{} Mult'
                    },
                    
                    
                }
            },
            j_bunc_crop_circles_noughts_exotic = {
                name = "Crop Circles",
                text = {
                    {
                        'Base suit {C:bunc_fleurons}Fleurons{} give {C:mult}+#4#{} Mult,',
                    'Base suit {C:clubs}Clubs{} give {C:mult}+#1#{} Mult,',
                    'Base suit {C:unik_noughts}Noughts{} give {C:mult}+#3#{} Mult,',
                    },
                    {
                        '{C:attention}8s{} give {C:mult}+#2#{} Mult,',
                    '{C:attention}Qs{}, {C:attention}10s{}, {C:attention}9s{}, {C:attention}6s{} give {C:mult}+#3#{} Mult'
                    },
                    
                    
                }
            },


            --paperback
            j_unik_lush_forest = {
                name = "Lush Forest",
                text = {
                    "{C:unik_noughts}#1#{} give {X:mult,C:white}X#2#{} Mult when scored",
                    "Increases by {X:mult,C:white}X#3#{} Mult for each",
                    "consecutively scored {C:unik_noughts}#4#{}",
                    "{C:inactive}(Resets after each hand played)",
                },
            },
            j_unik_shibazakura = {
                name = "Shibazakura",
                text = {
                    "{C:unik_crosses}#1#{} give {X:mult,C:white}X#2#{} Mult when scored",
                    "Increases by {X:mult,C:white}X#3#{} Mult for each",
                    "consecutively scored {C:unik_crosses}#4#{}",
                    "{C:inactive}(Resets after each hand played)",
                },
            },
            j_unik_nem_nuong = {
                name = "Nem Nuong",
                text = {
                    "Scored {C:unik_crosses}Crosses{} give {C:mult}+#1#{} Mult",
                    "{C:green}#2# in #3#{} chance this card is",
                    "{C:red}destroyed{} at end of round",
                }
            },
            j_unik_meaty_stick={
                name = "Meaty Stick",
                text = {
                    "Gives {X:mult,C:white}X#1#{} Mult for every",
                    "{C:attention}\"Stick\"{} Joker you have",
                    "{C:inactive}(Currently {X:mult,C:white}X#2#{C:inactive} Mult)",
                },
                unlock = {
                    "{C:red}Eat{} {C:attention,E:1}#1#{}",
                }
            },
            j_unik_bo_la_lot={
                name = "Bo La Lot",
                text = {
                    "Scored {C:unik_noughts}Noughts{} give {C:mult}+#1#{} Mult",
                    "{C:green}#2# in #3#{} chance this card is",
                    "{C:red}destroyed{} at end of round",
                }
            },
            j_unik_charred_stick={
                name = "Charred Stick",
                text = {
                    "Gives {X:mult,C:white}X#1#{} Mult for every",
                    "{C:attention}\"Stick\"{} Joker you have",
                    "{C:inactive}(Currently {X:mult,C:white}X#2#{C:inactive} Mult)",
                },
                unlock = {
                    "{C:red}Eat{} {C:attention,E:1}#1#{}",
                }
            },
            j_unik_cosmopolitan = {
                name = "Cosmopolitan",
                text = {
                    "The next {C:attention}#1#{} played and scored {V:1}#2#{}",
                    "permanently gain {C:attention}+#3#{} retrigger#<s>3# when scored",
                    "{C:inactive}(Once per Joker)"
                },
                unlock = {
                    "Play {C:attention,E:1}#1# {C:unik_crosses,E:1}#2#",
                    "Flushes in one run"
                }
            },
            j_unik_midori_sour = {
                name = "Midori Sour",
                text = {
                    "The next {C:attention}#1#{} played and scored {V:1}#2#{}",
                    "permanently gain {C:unik_copper}+#3#{} {C:unik_copper}rescore#<s>3#{} when scored",
                    "{C:inactive}(Once per Joker)"
                },
                unlock = {
                    "Play {C:attention,E:1}#1# {C:unik_noughts,E:1}#2#",
                    "Flushes in one run"
                }
            },


            j_bunc_jmjb = {
                name = 'Joker Man & Jester Boy Trading Card No. 54',
                text = {
                    'All cards in {C:attention}Standard Packs{}',
                    'have an {C:attention}Enhancement{}',
                    '{C:attention}Seal{}, {C:dark_edition}Edition',
                    'and are all {C:attention}Shielded',
                },
                unlock = { --N/A
                    'Open {E:1,C:attention}#1#',
                    'Booster Packs',
                    '{C:inactive}(#2#)'
                }
            },


            --Cult card crossmod
            j_unik_cult_of_xmult = {
                name = "Cult of Xmult",
                text = {
                    "Scored {C:attention}Cult Cards{} give",
                    "{X:mult,C:white}Xmult{} equal to",
                    "{C:attention}1 + level of played hand x 0.1{}",
                }
            },

            --END NEW

            --crossmod
            j_unik_weetomancer={ --rare, paperback
                name = "Weetomancer",
                text = {
                    "Create a {C:paperback_minor_arcana}Minor Arcana{} card",
                    "when {C:attention}Blind{} is selected",
                    "{C:inactive}(Must have room)",
                }
            },
            --dichrome celestial
            j_unik_binary_asteroid={
                name = "Binary Asteroid",
                text = {
                    "When {C:attention}Blind{} is selected,",
                    "other {C:dark_edition}Dichrome{} cards",
                    "give {C:attention}+#1#{C:chips} Hand#<s>1#{} or {C:mult}Discard#<s>1#",
                    "{C:inactive}(Whichever is lower)",
                }
            },




            --Finity boss blinds
            j_unik_eternal_egg={
                name = "Eternal Egg",
                text = {
                    {
                        "{C:attention}Eggcellent Buffoon Packs{}",
                        "may spawn in the shop",
                        "{C:unik_eternal}Eternal {C:attention}Eggs{} give {X:unik_emult,C:white}^#1#{} Mult",
                    },
                    {
                        "{C:unik_caption,s:0.7,E:1}#2#{}",
                        "{C:dark_edition,s:0.7,E:2}Floating Sprite by : 70UNIK{}",
                        "{C:unik_ancient,s:0.7,E:2}Origin : Balatro{}",
                    },


                }
            },
            j_unik_indigo_icbm={
                name = "Indigo ICBM",
                text = {
                    "Gains {X:unik_emult,C:white}^#1# Mult{} when hand played", --gains 0.1
                    "{C:red}Resets{} if hand score exceeds",
                    "{C:attention}#1#", --3x requirements
                    "{C:inactive}(Currently {X:unik_emult,C:white}^#2#{C:inactive} Mult)", --hard to use unless you spam the tax.
                }
            },
            j_unik_maroon_magnet={
                name = "Maroon Magnet",
                text = {
                    "Unenhanced cards become",
                    "Steel Cards",
                    "Held Steel Cards give",
                    "{X:mult,C:white}X#1#{} Mult", --X2 mult
                }
            },
            j_unik_green_goalpost={
                name = "Green Goalpost",
                text = {
                    "Gains {X:mult,C:white}X#1#{} Mult if hand",
                    "is {C:attention}not{} the winning hand",
                    "{C:unik_caption,s:0.7,E:1}HEY! THAT'S A FOUL!{}",
                    "{C:dark_edition,s:0.7,E:2}Floating Sprite by : 70UNIK{}",
                }
            },
            j_unik_septic_seance={
                name = "Septic Seance",
                text = {
                    "Create a {C:dark_edition}negative {C:attention}Seance",
                    "on Blind Select",
                    "Seances can {C:attention}overflow",
                    "Create a {C:dark_edition}negative {C:cry_code}://EXPLOIT",
                    "If played hand is",
                    "{C:red}not{} a {C:attention}Straight Flush",
                    "{C:unik_caption,s:0.7,E:1}Here's your fucking Seance, dumbass.{}",
                    "{C:dark_edition,s:0.7,E:2}Floating Sprite by : 70UNIK{}",
                }
            },
            j_unik_epic_xenomorph_queen={
                name = "Syövyttävämuukalainen",
                text = {
                    "First drawn hand",
                    "is {C:red}debuffed",
                    "Scored {C:red}debuffed{} cards give",
                    "{X:unik_emult,C:white}^#1#{} Mult", --^1.4 Mult
                    "{C:unik_caption,s:0.7,E:1}SCRREEEEEECCHH!!!!! SCRAAAARRRCCHH!!!{}",
                    "{C:dark_edition,s:0.7,E:2}Floating Sprite by : 70UNIK{}",
                    "{C:unik_ancient,s:0.7,E:2}Origin : Alien{}",
                },
            },
            j_unik_legendary_crown={
                name = "Korruptionkruunu",
                text = {
                    {
                        "Gains {X:unik_emult,C:white}^#1#{} Mult", --gains ^1 Mult.
                        "if hand is {C:attention}at least{}",
                        "your {C:attention}best hand{} this run",
                        "{C:inactive}({C:attention}#2#{C:inactive})",
                        "{C:inactive}(Currently {X:unik_emult,C:white}^#3#{C:inactive} Mult)",
                    },
                    {
                        "{C:unik_caption,s:0.7,E:1}#4#{}",
                        "{C:dark_edition,s:0.7,E:2}Floating Sprite by : 70UNIK{}",
                        "{C:unik_ancient,s:0.7,E:2}Origin : Celeste{}",
                    },


                }
            },


            --Grab bag jokers

            j_unik_smiley = {
                name = "The Smiley",
                text = {
                    {
                        "{C:attention}First{} Played Hand",
                    "becomes {C:unik_shitty_edition}Positive",
                    },
                    {
                        "{C:unik_shitty_edition}Positive{} cards give",
                    "{X:mult,C:white}X#1#{} Mult when scored",
                    },
                    {
                        "Decrease this by {X:mult,C:white}X#2#{}",
                    "per card held",
                    },
                    
                    
                    
                }
            },
            j_unik_halved = {
                name = "The Halved",
                text = {
                    "{X:mult,C:white}X#1#{} Mult",
                    "if played hand contains",
                    "{C:attention}#2#{} or less cards"
                }
            },
            j_unik_artesian = {
                name = "The Artesian",
                text = {
                    "This Joker gains {X:mult,C:white}X#1#{} Mult",
                    "per {C:attention}reroll{} in the shop",
                    "{C:inactive}(Currently {X:mult,C:white}X#2#{C:inactive} Mult)"
                }
            },
            j_unik_collapse = {
                name = "The Collapse",
                text = {
                    {
                        "This Joker gains {C:chips}+#1#{} Chips",
                        "per {C:attention}Rankless and",
                        "{C:attention}Suitless{} card {C:red}destroyed",    
                    },
                    {
                        "{C:red}Destroy{} all played",
                        "{C:attention}rankless and suitless{} cards",
                    },
                    {
                        "{C:inactive}(Currently {C:chips}+#2#{C:inactive} Chips)"
                    },
                    
                }
            },
            j_unik_bloon = {
                name = "The Bloon",
                text = {
                    {
                        "{C:attention}First{} Played Hand",
                    "becomes {C:unik_shitty_edition}Bloated",
                    },
                    {
                        "{C:unik_shitty_edition}Bloated{} cards give",
                    "{X:mult,C:white}X#1#{} Mult when scored",
                    },
                    
                    
                }
            },
            j_unik_poppy_gb = {
                name = "The Poppy",
                text = {
                    {
                        "Gain {X:mult,C:white}X#1#{} Mult",
                    "per hand played",
                    },
                    {
                        "{C:red}Lose{} {X:mult,C:white}X#2#{} Mult if",
                    "hand exceeds {C:attention}X3{} requirements",
                    "{C:inactive}({C:attention}#3#{C:inactive})",
                    },
                    {
                        "{C:inactive}(Currently {X:mult,C:white}X#4#{C:inactive} Mult)",
                    },
                    
                    
                    
                }
            },
            j_unik_fuzzy = {
                name = "The Fuzzy",
                text = {
                    "Scored Cards each give",
                    "{C:mult}#1#-+#2#{} Mult",
                    "{C:chips}#3#-+#4#{} Chips",
                    "and {C:gold}$#5#-+$#6#{}",
                }
            },
            j_unik_jollyless = {
                name = "The Jollyless",
                text = {
                    {
                        "{C:red}Destroy{} all {C:cry_jolly}Jolly{} and {C:cry_jolly}M{} Jokers",
                    "when Blind is selected",
                    "{C:inactive}(The Jollyless Excluded)",
                    },
                    {
                        "Gain {X:mult,C:white}X#1#{} Mult per Joker",
                    "{C:red}destroyed{} this way",
                    "{C:inactive}(Currently {X:mult,C:white}X#2#{C:inactive} Mult)",
                    },
                    
                    
                }
            },
            j_unik_gun = {
                name = "The Gun",
                text = {
                    "X#1# Mult",
                    '{C:attention}selecting{} a card has',
                    'a {C:green}#2# in #3#{} chance to',
                    'play selected cards',
                    "{C:inactive,s:0.8}Hey, I've seen this before!",
                }
            },

            j_cry_astral_in_a_bottle_but_not_cursed = {
                name = "Astral in a Bottle",
				text = {
					"When sold, apply {C:dark_edition}Astral{}",
					"and {C:purple}Limited Edition{} to",
					"a random {C:attention}Joker{}",
				},
            },
            

            j_paperback_deadringer = {
                name = "Deadringer",
                text = {
                "Retrigger scored {C:attention}#1#s{} and {C:attention}#2#s",
                "{C:attention}#4#{} time#<s>4#, and scored {C:attention}#3#s{} {C:attention}#5#{} time#<s>5#"
                }
            },

            j_unik_cloneman = {
                name = "Clone man",
				text = {
					"Each owned {C:attention}Jokers{} and {C:attention}Consumables{}",
					"appear multiple times at {C:attention}X#1#{}",
                    "the usual rate for their rarity",
					"{C:inactive}(Stacks additively)",
                    "{C:inactive,s:0.8}(Clone man excluded)",
				}, 
                unlock = { --DONE
                    "Own {C:attention}#1# #2#{} at once"
                }
            },
            --Proper depleted loc
            --Clicked cookie
            j_cry_clicked_cookie2 = {
				name = "Clicked Cookie",
				text = {
					"{C:chips}#1##2#{} Chip#<s>2#",
					"{C:chips}-#3#{} Chip#<s>3# when",
					"you {C:attention}click",
				},
			},
            j_cry_clicked_cookie_depleted = {
				name = "Clicked Cookie",
				text = {
					"{C:chips}#1##2#{} Chip#<s>2#",
					"{C:chips}-#3#{} Chip#<s>3# when",
					"you {C:attention}click",
                    "{E:2,C:red}Self destructs{} at",
                    "{C:chips}#4#{} Chip#<s>4#",
				},
			},
            --turtle bean
            j_turtle_bean={
                name="Turtle Bean",
                text={
                    "{C:attention}#3##1#{} hand size,",
                    "reduces by",
                    "{C:red}#2#{} every round",
                },
            },
            j_turtle_bean_depleted = {
                name="Turtle Bean",
                text={
                    "{C:attention}#3##1#{} hand size,",
                    "reduces by",
                    "{C:red}#2#{} every round",
                    "{E:2,C:red}Self destructs{} at",
                    "{C:attention}#4#{} hand size",
                },
            },
            --Popcorn
            j_popcorn={
                name="Popcorn",
                text={
                    "{C:mult}#3##1#{} Mult",
                    "{C:mult}-#2#{} Mult per",
                    "round played",
                },
            },
            j_popcorn_depleted={
                name="Popcorn",
                text={
                    "{C:mult}#3##1#{} Mult",
                    "{C:mult}-#2#{} Mult per",
                    "round played",
                    "{E:2,C:red}Self destructs{} at",
                    "{C:mult}#4#{} Mult",
                },
            },
            --Ice cream
            j_ice_cream={
                name="Ice Cream",
                text={
                    "{C:chips}#3##1#{} Chips",
                    "{C:chips}-#2#{} Chips for",
                    "every hand played",
                },
            },
            j_ice_cream_depleted={
                name="Ice Cream",
                text={
                    "{C:chips}#3##1#{} Chips",
                    "{C:chips}-#2#{} Chips for",
                    "every hand played",
                    "{E:2,C:red}Self destructs{} at",
                    "{C:chips}#4#{} Chips",
                },
            },
            --Ramen
            j_ramen={
                name="Ramen",
                text={
                    "{X:mult,C:white} X#1# {} Mult,",
                    "loses {X:mult,C:white} X#2# {} Mult",
                    "per {C:attention}card{} discarded",
                },
            },
            j_ramen_depleted={
                name="Ramen",
                text={
                    "{X:mult,C:white} X#1# {} Mult,",
                    "loses {X:mult,C:white} X#2# {} Mult",
                    "per {C:attention}card{} discarded",
                    "{E:2,C:red}Self destructs{} at",
                    "{X:mult,C:white} X#3# {} Mult",
                },
            },
            --fish fingers
            -- j_aij_fish_fingers={
            --     name = "Fish Fingers",
            --     text = {
            --         "{C:blue}+#1#{} Hands per round,",
            --         "loses {C:blue}-#2#{} Hand when Blind",
            --         "is {C:attention}defeated"
            --     }
            -- },
            --all in jest
            --fish fingers (WILL LIKELY KILL YOU OUTRIGHT!)
            
            j_aij_fish_fingers_depleted={
                name = "Fish Fingers",
                text = {
                    "{C:blue}#4##1#{} Hand#<s>1# per round,",
                    "loses {C:blue}-#2#{} Hand#<s>2# when Blind",
                    "is {C:attention}defeated",
                    "{C:red}Self destructs{} at",
                    "{C:blue}-#3#{} Hand#<s>3#"
                }
            },
            --chgips n dip
            j_aij_chips_n_dip_depleted = {
                name = "Chips 'n Dip",
                text = {
                    "{X:chips,C:white}X#1#{} Chips, loses {X:chips,C:white}X#2#{} Chips",
                    "at end of {C:attention}round",
                    "{C:red}Self destructs{} at {X:chips,C:white}X#1#{} Chips"
                }
            },
            j_aij_plain_packaging_depleted = {
                name = "Plain Packaging",
                text = {
                    "{C:mult}#4##1#{} Mult, {C:mult}-#2#{} Mult when",
                    "a {C:attention}Joker{} is {C:money}sold{}",
                    "or {C:red}destroyed{}",
                    "{C:red}Self destructs{} at",
                    "{C:mult}#3#{} Mult"
                }
            },
            j_aij_saveloy_depleted = {
                name = "Saveloy",
                text = {
                    '{C:mult}#4##1#{} Mult, {C:mult}-#2#{} Mult for',
                    'every {C:green}reroll{} in the',
                    '{C:money}shop',
                    "{C:red}Self destructs{} at",
                    "{C:mult}#3#{} Mult"
                }
            },
            j_aij_cheerio_depleted = {
                name = "Cheerio",
                text = {
                    '{C:chips}#3##1#{} Chips, when {C:attention}rerolling{}',
                    'in the {C:money}Shop{}, lose {C:chips}Chips{} equal',
                    'to the {C:money}cost{} of rerolling',
                    "{C:red}Self destructs{} when below",
                    "{C:chips}#2#{} Chips"
                }
            }, 
            j_aij_turrn_depleted = {
                name = "Turrón",
                text = {
                    '{C:attention}#4##1#{} Shop Slots',
                    "{C:red}-#2#{} Shop Slot at",
                    "end of round",
                    "{C:red}Self destructs{} when below",
                    "{C:chips}#3#{} Slots"
                }
            },
            j_aij_silly_sausage_depleted = {
                name = "Silly Sausage",
                text = {
                    "{C:green}Rerolls{} cost {C:money}$#1#{} {C:red}more",
                    "{C:attention}Increases{} by {C:money}$#2#{}",
                    "after leaving shop",
                    "{C:red}Self destructs{} when above",
                    "{C:money}$#3#{}"
                }
            },
            

            --Nachos
            j_paperback_nachos_depleted = {
                name = "Nachos",
                text = {
                    "{X:chips,C:white}X#1#{} Chips,",
                    "loses {X:chips,C:white}X#2#{} Chips",
                    "per {C:attention}card{} discarded",
                    "{E:2,C:red}Self destructs{} at",
                    "{X:chips,C:white}X#3#{} Chips",
                },
            },
            --Lollipop
            j_mf_lollipop_depleted = {
                name = "Lollipop",
                text = {
                "{X:mult,C:white} X#1# {} Mult",
                "{X:mult,C:white} -X#2# {} Mult per",
                "round played",
                "{E:2,C:red}Self destructs{} at",
                "{X:mult,C:white} X#3# {} Mult",
                }
            },
            j_cry_starfruit_depleted = {
				name = "Starfruit",
				text = {
					"{X:unik_emult,C:white}^#1#{} Mult,",
					"loses {X:unik_emult,C:white}^#2#{} Mult per",
					"{C:attention}reroll{} in the shop",
                    "{E:2,C:red}Self destructs{} at",
                    "{X:unik_emult,C:white}^0{} Mult",
				},
			},
        },
        Other={			
            undiscovered_Detriment = {
                name = "Not Discovered...",
                text = {
                    "Hope you won't find",
                    "out what it does..."
                }
            },
			undiscovered_unik_lartceps = {
				name = "Not Discovered...",
				text = {
					"{C:unik_eye_searing_red}Hope you are",
					"{C:unik_eye_searing_red}not forced to",
					"{C:unik_eye_searing_red}use this...",
				},
			},
            undiscovered_unik_summit = {
                name = "Not Discovered",
                text = {
                    "Purchase or use this",
                    "card in an unseeded run",
                    "to learn what it does",
                }
            },
            unik_depleted = {
                name = "Depleted",
                text = {
                    "Decrementing values {C:red}do{}",
                    "{C:red}not{} cause {C:red}self destruction{}",
                    "until at specified negative values",
                },
            },
            unik_impounded = {
                name = "Impounded",
                text = {
                    "Card is {C:red}debuffed{}",
                    "and has {C:unik_eternal}Eternal{} and {C:unik_rental}Rental{}",
                    "until {C:red}Impound Notice{} is sold",
                    "{C:red}Unremovable{}",
                },
            },
            unik_ransomed = {
                name = "Ransomed",
                text = {
                    "Card is {C:red}debuffed{},",
                    "{C:red}cannot{} be",
                    "{C:attention}sold{} and will",
                    "soon be destroyed",
                    "by {C:red}Ransomware"
                }
            },
            p_unik_cube_1 = {
				name = "Jumbo Cube Pack",
				text = {
					"Choose {C:attention}#1#{} of",
					"up to {C:attention}#2# Cube/Square Jokers{}",
				},
			},
            p_unik_cube_2 = {
				name = "Jumbo Cube Pack",
				text = {
					"Choose {C:attention}#1#{} of",
					"up to {C:attention}#2# Cube/Square Jokers{}",
				},
			},
            p_unik_extended_empowered = {
				name = "Spectral Pack [Alternate Empowered Tag]",
				text = {
					"Choose {C:attention}#1#{} of up to",
					"{C:attention}#2#{C:spectral} Spectral{} card#<s>2#",
					"{s:0.8,C:inactive}(Generated by Alternate Empowered Tag)",
				},
			},
            p_unik_cube_3 = {
				name = "Mega Cube Pack",
				text = {
					"Choose {C:attention}#1#{} of",
					"up to {C:attention}#2# Cube/Square Jokers{}",
				},
			},
            p_unik_character = {
                name = "Character Pack",
				text = {
					"Choose {C:attention}#1#{} of",
					"up to {C:attention}#2# Character-themed Jokers{}",
                    "{s:0.8,C:inactive}(AKA: Non-legendaries with legendary art)"
				},
            },
            p_unik_summit_1 = {
                name = "Summit Pack",
                text = {
					"Choose {C:attention}#1#{} of",
					"up to {C:attention}#2# {C:unik_summit}Summit Card#<s>2#{}",
				},
            },
            p_unik_summit_4 = {
                name = "Summit Pack",
                text = {
					"Choose {C:attention}#1#{} of",
					"up to {C:attention}#2# {C:unik_summit}Summit Card#<s>2#{}",
				},
            },
            p_unik_summit_2 = {
                name = "Jumbo Summit Pack",
                text = {
					"Choose {C:attention}#1#{} of",
					"up to {C:attention}#2# {C:unik_summit}Summit Card#<s>2#{}",
				},
            },
            p_unik_summit_3 = {
                name = "Mega Summit Pack",
                text = {
					"Choose {C:attention}#1#{} of",
					"up to {C:attention}#2# {C:unik_summit}Summit Card#<s>2#{}",
				},
            },
            p_unik_lartceps_bundle = {
                name = "Lartceps Bundle",
				text = {
					"Choose {C:attention}#1#{} of",
					"up to {C:attention}#2# {X:unik_lartceps_inverse,C:unik_lartceps1}Lartceps{} Card#<s>2#{}",
					"{C:red}Unskippable{}",
				},
            },
            p_unik_egg_pack = {
                name = "Eggcellent Buffoon Pack",
                text = {
					"Choose {C:attention}#1#{} of up to",
					"{C:attention}#2# Eternal Rental Egg#<s>2#{}",
					"{C:red}Skipping will Banish{}",
                    "{C:red}a random Joker{}"
                }
            },
            p_unik_baneful_significant_1 = {
                name = "Significant Baneful Pack",
                text = {
					"Choose {C:attention}#1#{} of up to",
					"{C:attention}#2# {X:unik_significant,C:white}Significant{} {C:white,X:unik_detriment}Detriment#<s>2#{}",
					"{C:red}Skipping will Destroy{}",
                    "{C:red}a random Joker{}"
                }
            },
            p_unik_baneful_severe_1 = {
                name = "Mega Severe Baneful Pack",
                text = {
					"Choose {C:attention}#1#{} of up to",
					"{C:attention}#2# {X:unik_severe,C:white}Severe{} {C:white,X:unik_detriment}Detriment#<s>2#{}",
					"{C:red}Unskippable{}",
                }
            },
            p_unik_baneful_subpar_1 = {
                name = "Mega Subpar Baneful Pack",
                text = {
					"Choose {C:attention}#1#{} of up to",
					"{C:attention}#2# {X:unik_subpar,C:white}Subar{} {C:white,X:unik_detriment}Detriment#<s>2#{}",
					"{C:red}Skipping will Banish{}",
                    "{C:red}a random Joker{}"
                }
            },
            unik_decrementing_food_jokers = {
				name = "Decrementing Food Jokers",
				text = {
					"{s:0.8}Turtle Bean, Popcorn, Ramen,",
					"{s:0.8}Ice Cream, Brownie, Multeasers",
				},
			},
            unik_banned_ranks_foundation = {
                name = "Banned Cards",
				text = {
					"{C:red}Must not play",
					"{C:attention}#1#",
				},
            },
            unik_disposable = {
				name = "Disposable",
				text = {
					"{C:red}Destroys{} itself after",
					"{C:attention}each{} round",
				},
            },
            unik_expiring = {
                name = "Expiring",
                text = {
                    "{C:red}Destroys{} itself",
                    "after {C:attention}#1#{} rounds",
                    "{C:inactive}({C:attention}#2#{C:inactive} remaining)",
                    "{C:red}Unremovable{}",
                }
            },
            unik_expiring_consumable = {
                name = "Expiring",
                text = {
					"{C:red}Destroys{} itself after",
					"{C:attention}each{} round",
                    "{C:red}Unremovable{}",
                },
            },
            unik_niko = {
				name = "Niko",
				text = {
					"{C:red}Destroys{} itself after",
					"{C:attention}each{} round",
                    "{C:red}Unremovable{}",
				},
            },
            unik_disposable_consumable = {
                name = "Disposable",
				text = {
                    "{C:green}#1# in #2#{} chance to do",
                     "nothing on use",
					"{C:red}Destroys{} itself after",
					"{C:attention}each{} round",
				},
            },
            unik_disposable_voucher = {
				name = "Disposable",
				text = {
					"{C:red}Unredeems{} itself after",
					"{C:attention}each{} round",
				},
            },
            unik_disposable_booster = {
				name = "Disposable",
				text = {
					"All cards in pack",
					"are {C:attention}Disposable{}",
				},
            },
            unik_niko_consumable = {
                name = "Niko",
				text = {
                    "{C:green}#1# in #2#{} chance to do",
                     "nothing on use",
					"{C:red}Destroys{} itself after",
					"{C:attention}each{} round",
                    "{C:red}Unremovable{}",
				},
            },
            unik_niko_voucher = {
				name = "Niko",
				text = {
					"{C:red}Unredeems{} itself after",
					"{C:attention}each{} round",
                    "{C:red}Unremovable{}",
				},
            },
            unik_niko_booster = {
				name = "Niko",
				text = {
					"All cards in pack",
					"are {C:attention}Niko{}",
                    "{C:red}Unremovable{}",
				},
            },
            unik_triggering = {
                name = "Triggering",
                text = {
                    "{C:inactive}Does nothing...",
					"{C:inactive}for now",
                }
            },
            unik_triggering_playing_card = {
                name = "Triggering",
                text = {
                    "{C:green}#1# in #2#{} chance to {C:attention}play{}",
					"selected cards when {C:attention}selected{}",
                }
            },
            unik_triggering_joker = {
                name = "Triggering",
                text = {
                    "{C:attention}Automatically{} {C:red}sold{}",
					"when {C:attention}selected{}",
                }
            },
            unik_triggering_consumeable = {
                name = "Triggering",
                text = {
                    "{C:attention}Automatically used{} when",
					"possible (left to right)",
                }
            },
            unik_triggering_booster = {
                name = "Triggering",
                text = {
                    "All cards in pack",
					"are {C:attention}Triggering{}",
                }
            },
            unik_triggering_voucher = {
                name = "Triggering",
                text = {
                    "{C:inactive}Does nothing...",
					"{C:inactive}for now",
                }
            },
            unik_ultradebuffed = { --exclusively produced by placard; immune to patch or dandy
                name = "Ultradebuffed",
                text = {
                    "Card is {C:red}debuffed{}",
                    "{C:red}permanently{}, {C:attention}regardless{}",
                    "of Jokers or other modifiers",
					"{C:red}Unremovable{}",
                }
            },
            unik_baseless_playing_card = {
                name = "Baseless",
                text = {
                    "If {C:attention}played{}, will",
                    "{C:red}reset{} Foundation",
                }
            },
            unik_baseless = {
                name = "Baseless",
                text = {
                    "{C:inactive}Does nothing",
                }
            },
            unik_limited_edition = {
                name = "Limited Edition",
                text = {
                    "Strips edition",
                    "after {C:attention}#1#{} rounds",
                    "{C:inactive}({C:attention}#2#{C:inactive} remaining)",
                }
            },
            unik_status_trigger={
                name = "Status Trigger",
                text = {
                    "Messages that appear",
                    "on trigger",
                    "{C:inactive,s:0.75}({C:mult,s:0.75}+Mult{C:inactive,s:0.75}, {X:chips,C:white,s:0.75}XChips{C:inactive,s:0.75}, {C:purple,s:0.75}Nope!{C:inactive,s:0.75}, {C:attention,s:0.75}Extinct!{C:inactive,s:0.75}, etc...)"
                },
            },
            --sticker stakes
            unik_shitty_sticker = {
                name = "Shitty Sticker",
                text = {
                    "Used this Joker",
                    "to win on {C:attention}Shitty",
                    '{C:attention}Stake{} difficulty',
                }
            },
            unik_persimmon_sticker = {
                name = "Persimmon Sticker",
                text = {
                    "Used this Joker",
                    "to win on {C:attention}Persimmon",
                    '{C:attention}Stake{} difficulty',
                }
            },

			cry_perishable_consumeable = {
				name = "Perishable",
				text = {
					"Debuffed at",
					"end of round",
				},
			},
			cry_rental_consumeable = {
				name = "Rental",
				text = {
					"Lose {C:money}$#1#{} at end of",
					"round, and on use",
				},
			},

            cry_hooked_balanced = {
				name = "Hooked",
				text = {
					"When this Joker is {C:cry_code}triggered{},",
					"trigger {C:cry_code}#1#",
					"{C:inactive}Not all cards can be triggered this way{}",
					"{C:inactive}but all Jokers can trigger the other{}",
                    "{C:inactive}(Sticker removed after {C:cry_code}#2#{C:inactive} trigger#<s>2#){}",
				},
			},
            --To better inform people on poppy's mechanics.
            unik_hands_lost = {
                name = "Hands/Discards lost",
                text = {
                    "{C:blue}Hands{}/{C:red}Discards{C:attention} lost{} is",
                    "almost the same as ",
                    "{C:blue}Hands{}/{C:red}Discards {C:attention}used",
                    "but also triggers when",
                    "Blinds {C:attention}remove{} {C:blue}Hands{} or {C:red}Discards",
                    "{C:inactive,s:0.8}(Only during scoring or setting Blind)"
                }
            },

            unik_light_suits = {
                name = "Light Suits",
                text = {
                "{C:diamonds}Diamonds{}, {C:hearts}Hearts{}"
                }
            },
            unik_dark_suits = {
                name = "Dark Suits",
                text = {
                "{C:spades}Spades{}, {C:clubs}Clubs{}"
                }
            },
            unik_detriment_chances = {
                name = "Detriment Chances",
                text = {
                    
                }
            },
            

            card_e_chips = {
                text = {
                    "{X:unik_echips,C:white}^#1#{} Chips"
                }
            },
            card_extra_e_chips = {
                text = {
                    "{X:unik_echips,C:white}^#1#{} extra Chips"
                }
            },
            card_e_mult = {
                text = {
                    "{X:unik_emult,C:white}^#1#{} Mult"
                }
            },
            card_extra_e_mult = {
                text = {
                    "{X:unik_emult,C:white}^#1#{} extra Mult"
                }
            },
            card_extra_rescore = {
                text = {
                    "{C:unik_copper}Rescore{} this card",
                    "{C:attention}#1#{} time#<s>1#"
                }
            },
            card_suit_x_chips = {
                "{X:chips,C:white}X#1#{} Chips"
            },
            card_suit_x_mult = {
                "{X:mult,C:white}X#1#{} Mult"
            },
            card_extra_h_money_joker = {
                text = {
                    "Earn {C:money}$#1#{} at",
                    "end of round"
                }
            },
            card_extra_h_money_joker_minus = {
                text = {
                    "{C:red}Lose {C:money}-$#1#{} at",
                    "end of round"
                }
            },
            bunc_linked_group = {
                name = 'Linked group',
                text = {
                    'Linked cards in group',
                    'are drawn, played, discarded',
                    'and destroyed {C:attention}together'
                }
            },
            unik_held_in_consumables = {
                name = "Held in Consumables Effect",
                text = {
                    "Triggers per {C:attention}owned{} consumable",
                    "{C:inactive,s:0.8}(Observatory)"
                }
            },
            unik_held_in_consumables2 = {
                name = "Held in Consumables Effect",
                text = {
                    "Triggers per {C:attention}owned{} consumable",
                    "{C:inactive,s:0.8}(Observatory, Colour Cards)"
                }
            },
            unik_held_in_consumables3 = {
                name = "Held in Consumables Effect",
                text = {
                    "Triggers per {C:attention}owned{} consumable",
                    "{C:inactive,s:0.8}(Observatory, Scratch)"
                }
            },
            unik_held_in_consumables4 = {
                name = "Held in Consumables Effect",
                text = {
                    "Triggers per {C:attention}owned{} consumable",
                    "{C:inactive,s:0.8}(Observatory, EGO Gifts)"
                }
            },
            unik_copper_seal = {
				name = "Copper Seal",
				text = {
					"{C:unik_copper}Rescore{} this card {C:attention}1{} time",
					"if adjacent to another card",
					"with a {C:unik_copper}Copper Seal",
				},
			},
            unik_blindside_locked_seal = {
                name = "Locked Blind",
                text = {
                    "{X:mult,C:white}X#1#{} Mult",
                    "{C:attention}Cannot{} be {C:attention}rerolled",
                    "Prevents {C:attention}burning{} {C:attention}#2#{} time#<s>2#",
                    "and {C:red}destruction{} {C:attention}#3#{} time#<s>3#"
                }
            },
            unik_blindside_explosive_seal = {
                name = "Explosive Blind",
                text = {
                    "If scoring, {C:red}destroyed",
                    "after scoring",
                    "{C:red}Destroys{} adjacent Blinds",
                    "when {C:red}destroyed"
                }
            },
            unik_rescore = {
                name = "Rescoring",
                text = {
                    "{C:unik_copper}Repeat{} all scoring",
                    "{C:attention}including retriggers",
                    "{C:inactive,s:0.8}(For instance, Copper Cards from Bunco)"
                }
            },
            unik_shielded ={
                name = "Shielded",
                text = {
                    "{C:attention}Cannot{} be debuffed,",
                    "forcibly selected or gain",
                    "{C:unik_shitty_edition}detrimental{} editions",
                    "{C:inactive,s:0.8}(Not retroactive)",
                }
            },
            unik_banishing = {
                name = "Banishing",
                text = {
                    "{C:red}Banished{} items will",
                    "{C:red}not appear again",
                    "in their respective pools"
                }
            },
            unik_ultrabanishing = {
                name = "Ultrabanishing",
                text = {
                    "Any {C:attention}current{} or {C:attention}future",
                    "instance of an {C:red}Ultrabanished",
                    "item is {C:red}replaced{} by",
                    "another valid item",
                }
            },
            unik_ultrabanished = {
                name = "Ultrabanished",
                text = {
                    "Always {C:red}replaced{} by",
                    "{C:attention}another{} valid item",
                    "if somehow obtained"
                }
            },
            unik_noughts_info = {
                name = "Noughts",
                text = {
                    "Gives {C:white,X:chips}XChips{} equal to",
                    "{C:attention}1.2 + (Rank x 0.01)",
                    "instead of {C:chips}+Chips"
                }
            },
            unik_crosses_info = {
                name = "Crosses",
                text = {
                    "Gives {C:white,X:mult}XMult{} equal to",
                    "{C:attention}1.2 + (Rank x 0.01)",
                    "instead of {C:chips}+Chips"
                }
            },
            unik_claw_mark = {
                name = "Claw Mark",
                text = {
                    "{C:red}Must{} return to deck {C:attention}#1#{} time#<s>1#",
                    "for card to be playable",
                }
            },
            unik_decaying = {
                name = "Decaying",
                text = {
                    "{C:red}Destroyed{} after {C:attention}#1#{} Round#<s>1#",
                    "{C:inactive}({C:attention}#2#{C:inactive} remaining)",
                    "{C:red}Unremovable"
                }
            },
            unik_impounded_blindside = {
                name = "Locked",
                text = {
                    "{C:red}Debuffed{} for {C:attention}#1#{} Round#<s>1#",
                    "Becomes {C:dark_edition}Negative{}",
                    "after {C:attention}#1#{} Round#<s>1#",
                    "{C:inactive}({C:attention}#2#{C:inactive} remaining)",
                }
            },
            unik_decaying_consumable = {
                name = "Decaying",
                text = {
                    "{C:red}Destroyed{} at",
                    "end of round",
                    "{C:red}Unremovable"
                }
            },
            unik_eternal_playing_card = {
                name = "Eternal",
                text = {
                    "{C:attention}Copies{} itself",
                    "if {C:red}destroyed",
                    "{C:inactive,s:0.9}(Avoids destruction when possible)"
                }
            },
            unik_shitty_perishable = { --displayed if eternal or shitty stake without pokadot
                name = "Perishable",
                text = {
                    "{C:red}Destroyed{} after {C:attention}#1#{} Round#<s>1#",
                    "{C:inactive}({C:attention}#2#{C:inactive} remaining)",        
                }
            },
            unik_shitty_perishable_consumable = {
                name = "Perishable",
                text = {
                    "{C:red}Destroyed{} at",
                    "end of round",    
                }
            },
            unik_taw = {
                name = "{X:unik_void_color,C:unik_eye_searing_red}TAW",
                text = {
                    "{C:unik_eye_searing_red}Sticker{C:unik_void_color} and Card",
                    "{C:unik_eye_searing_red}cannot be removed",
                    "{X:unik_void_color,C:unik_eye_searing_red,s:2}EVER."
                }
            },
            unik_lily_mark = {
                name = "Mark of the Lily",
                text = {
                    "{C:red}Cannot{} be copied",
                    "by {C:unik_ancient}White Lily Cookie",
                    "if {C:red}destroyed",
                }
            },
            unik_cannot_duplicate1 = {
                name="n",
                text={
                    "{C:red,s:0.9}(This copy cannot store effects)",
                },
            },
            unik_cannot_duplicate2 = {
                name="n",
                text={
                    "{C:inactive,s:0.9}(Only the leftmost copy can store effects)",
                },
            },
            unik_mad = {
                name = "{C:unik_eye_searing_red}Mutually Assured Destruction",
                text = {
                    "If {C:red}destroyed{}",
                    "or {C:attention}rerolled{},",
                    "{X:unik_void_color,C:unik_eye_searing_red,s:2}DIE.",
                    "{C:red}Unremovable"
                }
            },
            unik_rescore_blindside = {
                name = "Rescoring",
                text = {
                    "{C:unik_copper}Repeat{} all scoring",
                    "{C:attention}including retriggers",
                    "{C:inactive,s:0.8}(For instance, Copper Cards from Bunco)"
                }
            },
            unik_self_debuffing = {
                name = "Self-Debuffing",
                text = {
					"{C:attention}Always scores",
					"{s:0.2} {}",
					"If {C:green}chance{} succeeds,",
					"instead {C:red}fails{}",
					"to score"
                }
            },
            unik_right_pinned = {
                name = "Pinned",
                text = {
                    "{C:red}Kept{} to the",
                    "{C:attention}rightmost{} position"
                }
            },
            unik_unique = {
                name = "Unique",
                text = {
                    "Can only have",
                    "{C:attention}1{} copy of",
                    "this Blind"
                }
            },
            unik_unrerollable = {
                name = "Unrerollable",
                text = {
                    "{C:red}Cannot{} be {C:attention}rerolled",
                    "into another Blind"
                }
            },
            unik_multi_upgrade = {
                name = "Multi-Upgradable",
                text = {
                    "Can be {C:attention}upgraded",
                    "{C:attention}infinitely",
                    "{C:inactive}(Currently upgraded",
                    "{C:attention}#1# {C:inactive}time#<s>1#)"
                }
            },
            unik_cursed_joker = {
                name = "Cursed Jokers",
                text = {
                    "Gives {C:attention}benefits",
                    "when triggered",
                    "or defeated",
                }
            },
            unik_copying_blind = {
                name = "Copying",
                text = {
                    "{C:attention}Assumes{} the effect",
                    "of Blind when possible",
                    "{C:attention}instead{C:attention} of {C:attention}retriggering",
                    "or {C:attention}copying",
                }
            },
            
        },
        Planet={
            c_unik_asteroid_belt = {
				name = "Asteroid Belt",
				-- text = {
				-- 	"{s:0.8}({s:0.8,V:1}lvl.#2#{s:0.8}){} Level up",
				-- 	"{C:attention}#1#",
				-- 	"{C:mult}+#3#{} Mult and",
				-- 	"{C:chips}+#4#{} chip#<s>4#",
				-- },
			},
            c_unik_quaoar = {
				name = "Quaoar",
				-- text = {
				-- 	"{s:0.8}({s:0.8,V:1}lvl.#2#{s:0.8}){} Level up",
				-- 	"{C:attention}#1#",
				-- 	"{C:mult}+#3#{} Mult and",
				-- 	"{C:chips}+#4#{} chip#<s>4#",
				-- },
			},
            c_unik_haumea = {
				name = "Haumea",
				-- text = {
				-- 	"{s:0.8}({s:0.8,V:1}lvl.#2#{s:0.8}){} Level up",
				-- 	"{C:attention}#1#",
				-- 	"{C:mult}+#3#{} Mult and",
				-- 	"{C:chips}+#4#{} chip#<s>4#",
				-- },
			},
            c_unik_sedna = {
				name = "Sedna",
				-- text = {
				-- 	"{s:0.8}({s:0.8,V:1}lvl.#2#{s:0.8}){} Level up",
				-- 	"{C:attention}#1#",
				-- 	"{C:mult}+#3#{} Mult and",
				-- 	"{C:chips}+#4#{} chip#<s>4#",
				-- },
			},
            c_unik_makemake = {
				name = "Makemake",
				-- text = {
				-- 	"{s:0.8}({s:0.8,V:1}lvl.#2#{s:0.8}){} Level up",
				-- 	"{C:attention}#1#",
				-- 	"{C:mult}+#3#{} Mult and",
				-- 	"{C:chips}+#4#{} chip#<s>4#",
				-- },
			},
            

           
        },
        Spectral={
            --only appears with a 0.3 chance in the cube booster pack. It's basically a gateway, but exclusively creating UNIK 
            --THIS SHALL BE REPLACED WITH AWAKENING: Destroy 2 leftmost non eternals, create an ancient joker. The ancient will be created FIRST before the jokers are destroyed, for WL synergy.
            c_unik_gateway = {
				name = "Awakening",
				text = {
					"Create an {C:unik_ancient,E:1}Ancient{} Joker",
                    "{C:inactive}(Must have room)",
				},
			},
            c_unik_foundry = {
                name = "Foundry",
                text = {
                    {
                        "Add {C:dark_edition}Steel{} to {C:attention}#1#",
                    "selected playing card#<s>1#",
                    },
                    {
                        "Add {C:attention}#2#{} random",
                    "unmodified playing card#<s>2#",
                    },
                    
                    
                }
            },
            
            c_unik_prism = {
                name = "Prism",
                text = {
                    {
                        "Add {C:dark_edition}Polychrome{} to {C:attention}#1#",
                    "selected playing card#<s>1#",
                    },
                    {
                        "Add {C:attention}#2#{} random",
                    "unmodified playing card#<s>2#",
                    },
                     
                    
                }
            },
            c_unik_bloater ={
                name = "Overcapacity",
                text = {
                    {
                        "{C:attention}+#1#{} Hand Size",
                    },
                    {
                        "Add {C:attention}#2#{} random",
                    "{C:unik_shitty_edition}Positive{} {E:2,C:red}Ultradebuffed{}",
                    "playing card#<s>2#"
                    },
                    
                    
                }
            },
            c_unik_sparkle = {
                name = "Sparkle",
                text = {
                    {
                        "Add {C:dark_edition}Glittergrid{} to {C:attention}#1#",
                    "selected playing card#<s>1#",
                    },
                    {
                        "Add {C:attention}#2#{} random",
                    "unmodified playing card#<s>2#",
                    },
                     
                    
                } 
            },
            c_unik_celeste = {
                name = "Celeste",
                text = {
                    "Permanently add {X:unik_echips,C:white}^#1#{} Chips",
                    "to {C:attention}#2#{} selected card#<s>2#", 
                    "{C:inactive,s:0.8}Becomes a {C:unik_perishable,s:0.8}Decaying {{C:spectral,s:0.8}Soul {C:inactive,s:0.8}if",
                    "{C:spectral,s:0.8}Celeste {C:inactive,s:0.8}is already held"
                }
            },
            c_unik_lily_green = {
                name = "{E:mf_colour_title}Lily Green",
                text = {
                    "Create a {C:dark_edition}Negative{} {C:unik_ancient}Awakening{}",
                    "card for every {C:attention}#4#{} rounds",
                    "this has been held",
                    "{C:inactive}(Currently {C:attention}#1#{C:inactive}, {}[{C:attention,f:mf_emoji}#2#{C:inactive,f:mf_emoji}#3#{}]{C:inactive})",
                }
            },
            c_unik_ebott = {
                name = "Ebott",
                text = {
                    "Permanently add {X:unik_emult,C:white}^#1#{} Mult",
                    "to {C:attention}#2#{} selected card#<s>2#", 
                    "{C:inactive,s:0.8}Becomes a {C:unik_perishable,s:0.8}Decaying {{C:spectral,s:0.8}Soul {C:inactive,s:0.8}if",
                    "{C:spectral,s:0.8}Ebott {C:inactive,s:0.8}is already held"
                }
            },
            c_unik_lightning = {
                name = "Lightning",
                text = {
                    "Add a {C:unik_copper}Copper Seal{}",
                    "to {C:attention}#1#{} selected",
                    "card in your hand",
                }
            },
            c_unik_defend = {
                name = "Defend",
                text = {
                    "Add {C:attention}Shielded{} to",
                    "{C:attention}#1#{} selected card#<s>1#",
                    "or {C:attention}#2#{} selected Joker#<s>2#"
                }
            },
            c_unik_expel = {
                name = "Expel",
                text = {
                    {
                        "{C:red}Banish{} a selected {C:attention}Joker,",
                        "{C:attention}Consumable{}, {C:attention}Shop item",
                        "or {C:attention}Booster item",
                        "{C:inactive}(Bypasses Eternal)",
                    },
                    {
                        "Can destroy but {C:red}cannot",
                        "{C:red}Banish{} {X:unik_detriment,C:white}Detriments"
                    },
                    
                }
            },
            c_unik_purify = {
                name = "Purify",
                text = {
                    "Remove all {C:red}detrimental {C:attention}Stickers",
                    "and {C:unik_shitty_edition}Editions{} from",
                    "{C:attention}#1#{} selected Joker#<s>1#",
                    "or {C:attention}#2#{} selected Playing Card#<s>2#",
                    "{C:inactive}(Eternal excluded)",
                }
            },
            c_unik_ring = { --7 random cards in hand
                name = "Ring",
                text = {
                    "Converts {C:attention}#1#",
                    "random cards in hand",
                    "to {V:1}#2#{}",
                }
            },
            c_unik_denial = { --7 random cards in hand
                name = "Denial",
                text = {
                    "Converts {C:attention}#1#",
                    "random cards in hand",
                    "to {V:1}#2#{}",
                }
            },
            c_unik_everlasting = {
                name = "Everlasting",
                text = {
                    "Toggles {C:unik_eternal}Eternal",
                    "on {C:attention}#1#{} selected Playing",
                    "Card#<s>1#{} or {C:attention}#2#{}",
                    "selected Joker#<s>2#"
                }
            },
            c_unik_necronomicon = {
                name = "Necronomicon",
                text = {
                    {
                        "Creates up to {C:attention}#1#{}",
                        "random {C:spectral}Spectral{} Card#<s>1#",
                        "{C:inactive}(Must have room)"
                    },
                    {
                        "Creates a",
                        "{X:unik_subpar,C:white}Subpar{} {X:unik_detriment,C:white}Detriment"
                    },
                }
            },
            c_unik_doppleganger = {
                name = "Doppleganger",
                text = {
                    {
                        "{C:red}Destroy{} the {C:attention}Leftmost",
                        "destructible {C:attention}Joker{} to",
                        "create a copy of",
                        "a random {C:attention}Joker",
                    },
                    {
                        "Creates a",
                        "{X:unik_severe,C:white}Severe{} {X:unik_detriment,C:white}Detriment"
                    }
                }
            },
            c_unik_jinx = {
                name = "Jinx",
                text = {
                    {
                        "Add {C:dark_edition}Glittergrid{} to",
                        "a random {C:attention}Joker"
                    },
                    {
                        "Creates a",
                        "{X:unik_significant,C:white}Significant{} {X:unik_detriment,C:white}Detriment"
                    }
                }
            },
            c_unik_erase = {
                name = "Erase",
                text = {
                    {
                        "{C:red}Removes{} all {C:attention}Enhancements",
                        "{C:attention}Editions{} and {C:attention}Seals",
                        "from up to {C:attention}#1#{} Selected Cards and Jokers",
                        "{C:inactive}({C:dark_edition}Negative {C:inactive}Excluded)"
                    },
                    {
                        "Earn {C:money}$#1#{} per",
                        "modifier {C:red}removed"
                    }
                }
            },
        },
        Stake = (not All_in_Jest or (All_in_Jest and not All_in_Jest.config.blue_stake_rework)) and {
            stake_unik_shitty = {
				name = "Shitty Stake",
				colour = "Shitty", --this is used for auto-generated sticker localization
				text = {
					"{C:unik_perishable}Perishable{} Jokers can be {C:attention}Disposable{}",
					"{s:0.8,C:inactive}({s:0.8,C:red}Destroyed {s:0.8,C:inactive}after round){}",
                    "{C:unik_perishable}Perishable{} Jokers are {C:red}destroyed{} instead of being {C:red}debuffed",
                    '{s:0.8}Applies all previous stakes',
				},
			},
            stake_unik_persimmon = {
				name = "Persimmon Stake",
				colour = "Persimmon", --this is used for auto-generated sticker localization
				text = {
					"All cards can be {C:attention}Triggering{}",
					"{s:0.8,C:inactive}({s:0.8,C:green}1 in 8{s:0.8,C:inactive} chance to {s:0.8,C:attention}play{s:0.8,C:inactive} cards when selected){}",
                    "{s:0.8,C:inactive}(Consumeables automatically {s:0.8,C:attention}trigger{s:0.8,C:inactive} when possible){}",
                    "{s:0.8,C:inactive}(Jokers automatically {s:0.8,C:red}sell {s:0.8,C:inactive}when selected){}",
                    '{s:0.8}Applies all previous stakes',
				},
			},
            stake_blue = {
                name = "Blue Stake",
                colour = "Blue",
                text = {
                    "Ante victory requirements",
                    "increased by {C:attention}2{} Antes",
                    '{s:0.8}Applies all previous stakes',
                }
            },
            --too harsh?
            --may reduce $ loss, relegate it to only discards or
            stake_unik_blindside_greed_deck = {
                name = "Greed Stake???",
                text = {
                    "{C:red}Lose {C:gold}$1{}",
                    "for each remaining",
                    "{C:chips}Hand",
                    '{s:0.8}Applies all previous stakes',
                }
            },
            stake_unik_blindside_endless_deck = {
                name = "Endless Stake???",
                text = {
                    "{C:red}+2{} Win Ante",
                    '{s:0.8}Applies all previous stakes',
                }
            },
            stake_unik_blindside_tic_tac_toe_deck = {
                name = "Tic Tac Toe Stake????",
                text = {
                    "{C:legendary}Legendary{} Jokers appear",
                    "{C:red}Twice{} as often",
                    '{s:0.8}Applies all previous stakes',
                }
            },
            stake_unik_blindside_mountain_deck = {
                name = "Mountain Stake????",
                text = {
                    "Add {C:red}1 {X:black,C:white}Crude{} Blind",
                    "to deck when",
                    "{C:attention}Boss Joker{} is selected",
                    '{s:0.8}Applies all previous stakes',
                }
            },
            stake_unik_blindside_polychrome_deck = {
                name = "Polychrome Stake????",
                text = {
                    "Blinds may become {C:unik_shitty_edition}Fuzzy",
                    "{s:0.8,C:inactive}({s:0.8,C:blue}-50 - 0{s:0.8,C:inactive} Chips, {s:0.8,C:red}-3 - 0 {s:0.8,C:inactive}Mult, {s:0.8,C:money}-$1 - $0{s:0.8,C:inactive}){}",  
                    '{s:0.8}Applies all previous stakes',
                }
            },
            stake_unik_blindside_steel_deck = {
                name = "Steel Stake????",
                text = {
                    "{C:attention}Boss Jokers{} can appear in",
                    "{C:attention}Small{} and {C:attention}Big Joker{} slots",
                    "{C:attention}Big Jokers{} can appear in {C:attention}Small Joker{} slots",
                    '{s:0.8}Applies all previous stakes',
                }
            },
            stake_unik_blindside_shining_glitter_deck = {
                name = "Glittergrid Stake????",
                text = {
                    "Blinds may become {C:unik_shitty_edition}Bloated",
                    "{s:0.8,C:inactive}({s:0.8,C:green}1 in 3{s:0.8,C:inactive} chance played Blind is {s:0.8,C:red}Destroyed{s:0.8,C:inactive}){}",
                    '{s:0.8}Applies all previous stakes',
                }
            },

        } or {
            stake_unik_shitty = {
				name = "Shitty Stake",
				colour = "Shitty", --this is used for auto-generated sticker localization
				text = {
					"{C:unik_perishable}Perishable{} Jokers can be {C:attention}Disposable{}",
					"{s:0.8,C:inactive}({s:0.8,C:red}Destroyed {s:0.8,C:inactive}after round){}",
                    "{C:unik_perishable}Perishable{} Jokers are {C:red}destroyed{} instead of being {C:red}debuffed",
                    '{s:0.8}Applies all previous stakes',
				},
			},
            stake_unik_persimmon = {
				name = "Persimmon Stake",
				colour = "Persimmon", --this is used for auto-generated sticker localization
				text = {
					"All cards can be {C:attention}Triggering{}",
					"{s:0.8,C:inactive}({s:0.8,C:green}1 in 8{s:0.8,C:inactive} chance to {s:0.8,C:attention}play{s:0.8,C:inactive} cards when selected){}",
                    "{s:0.8,C:inactive}(Consumeables automatically {s:0.8,C:attention}trigger{s:0.8,C:inactive} when possible){}",
                    "{s:0.8,C:inactive}(Jokers automatically {s:0.8,C:red}sell {s:0.8,C:inactive}when selected){}",
                    '{s:0.8}Applies all previous stakes',
				},
			},
             stake_unik_blindside_greed_deck = {
                name = "Greed Stake???",
                text = {
                    "{C:red}Lose {C:gold}$1{}",
                    "for each remaining",
                    "{C:chips}Hand{} or {C:red}Discard",
                    '{s:0.8}Applies all previous stakes',
                }
            },
            stake_unik_blindside_endless_deck = {
                name = "Endless Stake???",
                text = {
                    "{C:red}+2{} Win Ante",
                    '{s:0.8}Applies all previous stakes',
                }
            },
            stake_unik_blindside_tic_tac_toe_deck = {
                name = "Tic Tac Toe Stake????",
                text = {
                    "{C:legendary}Legendary{} Jokers appear",
                    "{C:red}Twice{} as often",
                    '{s:0.8}Applies all previous stakes',
                }
            },
            stake_unik_blindside_mountain_deck = {
                name = "Mountain Stake????",
                text = {
                    "Add {C:red}1 {X:black,C:white}Crude{} Blind",
                    "to deck when",
                    "{C:attention}Boss Joker{} is selected",
                    '{s:0.8}Applies all previous stakes',
                }
            },
            stake_unik_blindside_polychrome_deck = {
                name = "Polychrome Stake????",
                text = {
                    "Blinds may become {C:unik_shitty_edition}Fuzzy",
                    "{s:0.8,C:inactive}({s:0.8,C:blue}-50 - 0{s:0.8,C:inactive} Chips, {s:0.8,C:red}-3 - 0{s:0.8,C:inactive} Mult, {s:0.8,C:money}-$1 - $0{s:0.8,C:inactive}){}",  
                    '{s:0.8}Applies all previous stakes',
                }
            },
            stake_unik_blindside_steel_deck = {
                name = "Steel Stake????",
                text = {
                    "Blinds may become {C:unik_shitty_edition}Bloated",
                    "{s:0.8,C:inactive}({s:0.8,C:green}1 in 3{s:0.8,C:inactive} chance played Blind is {s:0.8,C:red}Destroyed{s:0.8,C:inactive}){}",
                    '{s:0.8}Applies all previous stakes',
                }
            },
            stake_unik_blindside_shining_glitter_deck = {
                name = "Glittergrid Stake????",
                text = {
                    "Blinds may become {C:unik_shitty_edition}Bloated",
                    "{s:0.8,C:inactive}({s:0.8,C:green}1 in 3{s:0.8,C:inactive} chance played Blind is {s:0.8,C:red}Destroyed{s:0.8,C:inactive}){}",
                    '{s:0.8}Applies all previous stakes',
                }
            },
        },
        Sleeve = {
            sleeve_casl_ghost = {
                name = "Ghost Sleeve",
                text = {
                    "Start with {C:dark_edition,T:v_unik_spectral_merchant}Spectral Merchant",
                    "and a {C:spectral,T:c_hex}Hex{} card",
                    }
            },
            sleeve_casl_ghost_alt = {
                name = "Ghost Sleeve",
                text = {
                    "Start with {C:dark_edition,T:v_unik_spectral_tycoon}Spectral Tycoon",
                    "{C:spectral}Spectral Packs{} have {C:attention}#1#{}",
                    "extra options to choose from",
                }
            },
        },
        Tag={			
            --to even be remotely safe to use, you need yes nothing! Yes I am making more stuff that reles on yes nothing since there isnt enough stuff that needs it (wheel, tornado, glass cards,cavendish,banana tag)
            tag_unik_demon = {
                name = "Demon Tag",
                text = {
                    "{C:green}#1# in #2#{} chance to either",
                    "create a random {X:unik_detriment,C:white}Detrimental{},",
                    "{C:red}destroy{} a {C:attention}random{} Joker,",
                    "create a {C:unik_manacle_color}Handcuffs Tag{},",
                    "add {C:unik_shitty_edition}Positive{} to a {C:attention}random{} Joker,",
                    "or create a {C:purple}Vessel Tag",
                    "Otherwise, create an",
                    "{C:unik_ancient,E:1}Alternate Empowered Tag",
                },
            },
            tag_unik_vessel = {
                name = "Vessel Tag",
                text={
                    "{C:red}#1#x{} Requirements",
                    "next round",
                },
            },
            tag_unik_manacle = {
                name = "Handcuffs Tag",
                text = {
                    "{C:red}#1#{} hand size",
                    "next round",
                }
            },
            tag_unik_positive = {
                name = "Positive Tag",
                text = {
                    "Next shop Joker",
                    "becomes {C:unik_shitty_edition}Positive",
                }
            },
            tag_unik_triggering = {
                name = "Triggering Tag",
                text = {
                    "Next shop Joker",
                    "becomes {C:red}Triggering",
                }
            },
            tag_unik_disposable = {
                name = "Disposable Tag",
                text = {
                    "Next shop Joker",
                    "is free and ",
                    "becomes {C:red}Disposable",
                }
            },
            tag_unik_limited_edition = {
                name = "Limited Edition Tag",
                text = {
                    "Next shop Joker",
                    "becomes {C:red}Limited Edition",
                }
            },
            tag_unik_bloated = {
                name = "Bloated Tag",
                text = {
                    "Next shop Joker",
                    "becomes {C:unik_shitty_edition}Bloated",
                }
            },
            tag_unik_half = {
                name = "Half Tag",
                text = {
                    "Next shop Joker",
                    "becomes {C:unik_shitty_edition}Half",
                }
            },
            tag_unik_fuzzy = {
                name = "Fuzzy Tag",
                text = {
                    "Next shop Joker",
                    "becomes {C:unik_shitty_edition}Fuzzy",
                }
            },
            tag_unik_corrupted = {
                name = "Corrupted Tag",
                text = {
                    "Next shop Joker",
                    "becomes {C:unik_shitty_edition}Corrupted",
                }
            },
            tag_unik_steel = {
                name = "Steel Tag",
                text = {
                    "Next base edition shop",
                    "Joker is free and",
                    "becomes {C:dark_edition}Steel",
                }
            },
            tag_unik_shining_glitter = {
                name = "Glittergrid Tag",
                text = {
                    "Next base edition shop",
                    "Joker is free and",
                    "becomes {C:dark_edition}Glittergrid",
                }
            },
			tag_unik_extended_empowered = {
				name = "Alternate Empowered Tag",
				text = {
					"Gives a free {C:spectral}Spectral Pack",
					"with {C:legendary,E:1}The Soul{} and {C:unik_ancient,E:1}Awakening{}",
				},
			},
            tag_unik_mountain = {
				name = "Mountain Tag",
				text = {
					"Gives a free",
					"{C:unik_summit}Mega Summit Pack",
				},
			},
            tag_unik_blindside_dethroning = {
                name = "Dethroning Tag",
                text = {
                    "{C:attention}Disables{} the current",
                    "Joker for {C:attention}#1#{} hand"
                }
            },
            tag_unik_blindside_recursive = {
                name = "Circles Tag",
                text = {
                    "Each scored Blind has",
                    "a {C:green}#1# in #2#{} chance",
                    "to {C:red}not{} be {C:unik_copper}rescored"
                }
            },
            tag_unik_blindside_soul = {
                name = "Soul Tag",
                text = {
                    "{C:attention}Replaces{} the next",
                    "Joker with a",
                    "{C:red}Legendary{} Joker"
                }
            },
            tag_unik_blindside_ancient = {
                name = '"Ancient" Tag',
                text = {
                    "{C:attention}Replaces{} the next",
                    "{C:unik_ancient}Ancient{} Joker with",
                    "{C:attention}Ancient Joker",
                }
            },
            tag_unik_blindside_handcuffs = {
                name = "Handcuffs Tag",
                text = {
                    "{C:red}-#1#{} Hand Size",
					"this round"
                }
            },
            tag_unik_blindside_downscale = {
                name = "Downscale Tag",
                text = {
                    "{X:unik_emult,C:white}^0.9{} Mult and",
                    "{X:unik_echips,C:white}^0.9{} Chips after",
					"hand is scored"
                }
            },
            tag_unik_blindside_gore = {
                name = "Gore Tag",
                text = {
                    "{C:red}Banish{} the {C:attention}leftmost",
                    "Trinket on play"
                }
            },
            tag_unik_blindside_pentagram = {
                name = "Pentagram Tag",
                text = {
                    "Create a {X:black,C:white}Crude{} Blind",
                    "in hand on play"     
                }
            },
            tag_unik_blindside_landslide = {
                name = "Landslide Tag",
                text = {
                    "Each played Blind",
                    "{C:attention}permanently {C:red}Loses{}",
                    "either {C:chips}#1#{} Chips",
                    "or {C:mult}#2#{} Mult"
                }
            },
            tag_unik_blindside_multiplicative = {
                name ="Multiplicative Tag",
                text = {
                    "{C:green}#1# in #2#{} chance to {C:red}not",
					"add an {C:dark_edition}Edition",
                    "to played Blinds",
                }
            },
            tag_unik_blindside_shield = {
                name ="Shield Tag",
                text = {
                    "{C:attention}Destroys{} the",
					"oldest held",
                    "{C:red}Detrimental tag",
                }
            },
            tag_unik_blindside_cult = {
                name = "Cult Tag",
                text = {
					"Gives a free",
					"{C:bld_obj_ritual}Mega Hallow Pack",
                }
            },
            tag_unik_blindside_peak = {
                name = "Peak Tag",
                text = {
                    "Played Blinds",
                    "{C:attention}permanently gain{} either",
                    "{C:mult}+#2#{} Mult, {C:chips}+#1#{} Chips,",
                    "{C:white,X:mult}X#3#{} Mult or {C:white,X:chips}X#4#{} Chips",
                }
            },
            tag_unik_blindside_balance = {
                name = "Balance Tag",
                text = {
                    "{C:purple}Balances{} {C:purple}#1#%",
                    "of {C:chips}Chips{} and {C:red}Mult"
                }
            },
            tag_unik_blindside_cursed = {
                name = "Cursed Tag",
                text = {
                    "{C:attention}Replaces{} the next",
                    "{C:attention}non-Boss{} Joker with a",
                    "{X:unik_detrimental,C:white}Cursed{} Joker"
                }
            },
            tag_unik_blindside_reel = {
                name = "Reel Tag",
                text = {
                    "Gives a free",
					"{C:bld_obj_filmcard}Mega Cinema Pack",
                }
            },
            tag_unik_blindside_greedy= {
                name = "Greedy Tag",
                text = {
                    "Earn {C:gold}$#1#{} per",
                    "{C:blue}Hand{} {C:red}lost{} in round",
                    "Earn {C:gold}$#2#{} per",
                    "{C:red}Discard{} {C:red}lost{} in round"
                }
            },
            tag_unik_blindside_wrench = {
                name = "Wrench Tag",
                text = {
                    "{C:attention}Upgrades{} a random",
                    "Blind in deck",
                }
            },
            tag_unik_blindside_super_booster = {
                name = "Super Booster Tag",
                text = {
                    "Next opened {C:attention}Symbol Pack",
					"will have {C:attention}upgraded{} Blinds"
                }
            },
                        --blindside
            tag_unik_blindside_hiking_boots_relic = {
                name = "Hiking Boots",
                text = {
                    "Create a free",
                    "{C:unik_summit}Jumbo Summit Pack",
                    "in each {C:attention}Boss Shop"
                }
            },
            tag_unik_blindside_tent_camp_relic = {
                name = "Tent Camp",
                text = {
                    "{C:unik_summit}Summit{} Booster Packs",
                    "may appear in {C:attention}Boss Shops"
                }
            },
            tag_unik_blindside_summoning_circle_relic = {
                name = "Summoning Circle",
                text = {
                    "Create a {C:bld_obj_ritual}Cult Tag",
                    "after defeating {C:attention}Boss Joker"
                }
            },
            tag_unik_blindside_sapient_sacrificev = {
                name = "Sapient Sacrifice",
                text = {
                    "{C:bld_obj_ritual}Ritual Cards{} may",
                    "spawn in {C:attention}Blind Shops"
                }
            },
            -- tag_boss = {
            --     name = "Boss Tag",
            --     text = {
            --         "{C:attention}+1{} ",
            --         "Boss reroll",
            --     }
            -- },
        },
        Tarot={
            c_unik_wheel_of_misfortune = {
                name = "The Evocation",
                text = {
                    "{C:green}#1# in #2#{} chance to create",
                    "a random {X:unik_detrimental,C:white}Detriment{}",
                    "otherwise apply {C:dark_edition}Steel{}, {C:dark_edition}Glittergrid{},",
                    "or {C:dark_edition}Negative{} to a {C:attention}random{} Joker",
                }
            },
            c_unik_crossdresser = {
                name = "The Crossdresser",
                text = {
                    "Enhances {C:attention}#1#{} selected",
                    "card into a",
                    "{C:unik_unik_color}Pink Card",
                }
            },
            c_unik_oligarch = {
                name = "The Oligarch",
                text = {
                    "Enhances {C:attention}#1#{} selected",
                    "card#<s>1# into a",
                    "{C:attention}Dollar Card",
                }
            },
            c_unik_carpenter = {
                name = "The Carpenter",
                text = {
                    "Enhances {C:attention}#1#{} selected",
                    "card#<s>1# into a",
                    "{C:attention}Timber Card",
                }
            },
            c_unik_weakness = {
                name = "Weakness",
                text = {
                    "Decreases rank of",
                    "up to {C:attention}#1#{} selected",
                    "card#<s>1# by {C:attention}#2#",
                }
            },
            --Linked group specific tarots
            c_unik_divorce = {
                name = "The Divorce",
                text = {
                    "Removes a selected",
                    "{C:attention}Linked Group{}",
                }
            },
            c_unik_excommunicated = {
                name = "The Excommunicated",
                text = {
                    "Removes {C:attention}#1#{} cards from",
                    "Linked Groups and",
                    "{C:red}destroy{} them {C:attention}seperately",
                }
            },
            c_unik_chains = {
                name = "The Chains",
                text = {
                    "Select {C:attention}#1#{} Cards",
                    "Add the {C:attention}Rightmost",
                    "Group Link to cards",
                    "to it's left",
                }
            },

        },
         Polymino = {
            c_unik_the_double = {
                name = "The Double",
                text = {
                    '{C:attention}Link together{} any',
                    '#1# selected cards'
                }
            },
            c_unik_the_triple = {
                name = "The Triple",
                text = {
                    '{C:attention}Link together{} any',
                    '#1# selected cards'
                }
            },
            c_unik_the_quadruple = {
                name = "The Quadruple",
                text = {
                    '{C:attention}Link together{} any',
                    '#1# selected cards'
                }   
            },
            c_unik_blank_polymino = {
                name = "Blank Polymino",
                text = {
                    "{C:attention}Copies{} the last used",
                    "Polymino{} card", 
                }
            },
            
         },
        unik_lartceps = {
            c_unik_rip_girlfriend = {
                name = "Powerdown",
                text = {
                    "{C:attention}Randomly{} {E:2,C:red}Destroy 50%{} of",
                    "Jokers, Consumables and Cards",
                    "{C:attention}including{} {C:unik_eternal}Eternals{},",
                    "then {E:2,C:red}halve{} {C:attention}all{} hand statistics",
                }
            },
            c_unik_placard = {
                name = "Placard",
                text = {
                    "Add {E:2,C:red}Ultradebuffed{}", --Brute force counters dandy (through update functions) and patch
                    "and {X:unik_void_color,E:2,C:unik_eye_searing_red}TAW{}",
                    "to {C:green}#1# in #2#{} cards in deck", --3 in 4
                }
            },
            c_unik_brethren_moon = { 
                name = "Brethren Moon",
                text = {
                    "Set all statistics of",
                    "{C:attention}all{} hands to {E:2,C:red}0{}",
                }
            },
            c_unik_trim = {
                name = "://TRIM",
                text = {
                    "{E:2,C:red}-2{} Joker slots",
                }
            },
            c_unik_escalation = {
                name = "Escalation",
                text = {
                    "{X:unik_void_color,E:2,C:red}X#1#{} {C:attention}ante{}",
                }
            },
            c_unik_expiry = {
                name = "Expiry",
                text = {
                    "{E:2,C:red}Unredeem{} and {E:2,C:red}Banish{}",
                    "{C:attention}all{} owned vouchers",
                }
            },
            c_unik_extortion = {
                name = "Extortion",
                text = {
                    "Set {C:gold}money{} to {E:2,C:red}-$#1#{}", -- -$666
                }
            },
            c_unik_single = {
                name = "The Single",
                text = {
                    "Set hand size to {E:2,C:red}1{}", -- 1
                }
            },
            c_unik_garbage = {
                name = "Garbage",
                text = {
                    "{C:attention}Add{} {E:2,C:red}#1#{} {E:2,C:red}random{}",
                    "cards to deck", 
                }
            },
            c_unik_reeducation = {
                name = "Reeducation",
                text = {
                    "{C:attention}All{} Jokers, Consumeables",
                    "and cards become {C:unik_shitty_edition}Positive{},",
                    "{C:unik_shitty_edition}Bloated{}, {C:unik_shitty_edition}Half{},",
                    "{C:unik_shitty_edition}Fuzzy{} or {C:unik_shitty_edition}Corrupted{}",
                }
            },
            c_unik_hellspawn = {
                name = "Hellspawn", -- DEFAULT
                text = {
                    "{E:2,C:red}Add #1#{} {X:unik_subpar,C:white}Subpar{} {X:unik_detriment,C:white}Detriment#<s>1#{}, ",
                    "{C:red}#2# {X:unik_significant,C:white}Significant{} {X:unik_detriment,C:white}Detriment#<s>2#{}",
                    "and {E:2,C:red} #3#{} {X:unik_severe,C:white}Severe{} {X:unik_detriment,C:white}Detriment#<s>3#{}",
                    "{C:inactive,s:0.5}(Temporarily create a showman in the process)", 
                }
            },
            c_unik_blank_lartceps = {
                name = "Blank Lartceps",
                text = {
                    "{C:attention}Copies{} the last used",
                    "{X:unik_lartceps_inverse,C:unik_lartceps1}Lartceps{} card", 
                }
            },
            c_unik_sauron = {
                name = "The Sauron",
                text = {
                    "Convert {C:green}#1# in #2#{} cards",
                    "in deck to {X:unik_lartceps_inverse,C:unik_lartceps1}Namta{} cards", 
                }
            },
            c_unik_mount_doom = {
                name = "Doom",
                text = {
                    "{C:red}Subtract{} Played and Held",
                    "{C:chips}#1#{} Chips, {C:mult}#2#{} Mult",
                    "{X:chips,C:white}X#3#{} Chips, {X:mult,C:white}X#4#{} Mult",
                    "{X:unik_emult,C:white}^#5#{} Mult and {C:money}$#6#{} from all cards"
                    --All cards lose perma bonuses and permanently lose -4 Mult, -30 Chips,  X0.5 Mult and X0.5 Chips
                }
            },
            c_unik_parasite = {
                name = "The Parasite",
                text = {
                    "{C:attention}Link {C:red}#1# to #2# {X:unik_lartceps_inverse,C:unik_lartceps1}Namta{} Cards", --1 to 3
                    "to {C:green}#3# in #4#{} cards in deck", -- 1 in 3
                }
            },
            c_unik_zzzzzz={
                name = "#ZZZZZZ",
                text = {
                    "Create a random",
                    "{X:unik_lartceps_inverse,C:unik_lartceps1}Lartceps{} card after",
                    "{C:attention}#4#{} rounds while held", --after 5 rounds
                    "{C:inactive}(Currently {C:attention}#1#{C:inactive}, {}[{C:attention}#2#{C:inactive}#3#{}]{C:inactive})",
                }
            },
        },
        unik_summit = {
            --Perma Xmult, Perma Xchips, Perma Chips, Perma Mult, Perma Held Xmult, perma held Xchips, perma held Mult, perma held Chips, perma held $, perma $, ^Mult, ^Chips
            --4 of the 7 summits
            --Why summits? well hiker theming
            --_i = indigenous names (config option)
            c_unik_everest = {
                name = "Everest",
                text = {
                    "Permanently add {X:mult,C:white}X#1#{} Mult",
                    "to {C:attention}#2#{} selected #3##<s>2#",
                }
            },
            --if indigenous names enabled, has a 50/50 chance of switching atlas when spawned
            c_unik_everest_i = {
                name = "Sagarmāthā/Qomolangma",
                text = {
                    "Permanently add {X:mult,C:white}X#1#{} Mult",
                    "to {C:attention}#2#{} selected #3##<s>2#",
                }
            },
            c_unik_denali = {
                name = "Denali",
                text = {
                    "Permanently add {X:chips,C:white}X#1#{} Chips",
                    "to {C:attention}#2#{} selected #3##<s>2#",
                }
            },
            c_unik_aconcagua = {
                name = "Aconcagua",
                text = {
                    "Permanently add",
                    "held {X:mult,C:white}X#1#{} Mult",
                    "to {C:attention}#2#{} selected #3##<s>2#",              
                }
            },
            c_unik_elbrus = {
                name = "Elbrus",
                text = {
                    "Permanently add",
                    "held {X:chips,C:white}X#1#{} Chips",
                    "to {C:attention}#2#{} selected #3##<s>2#",
                }
            },
            c_unik_kosciuszko = {
                name = "Kosciuszko",
                text = {
                    "Permanently add {C:chips}+#1#{} Chips",
                    "to {C:attention}#2#{} selected card#<s>2#",
                },
            },
            c_unik_elbert = {
                name = "Elbert",
                text = {
                    "Permanently add {C:mult}+#1#{} Mult",
                    "to {C:attention}#2#{} selected #3##<s>2#",
                },
            },
            c_unik_mitchell = {
                name = "Mitchell",
                text = {
                    "Permanently add",
                    "held {C:chips}+#1#{} Chips",
                    "to {C:attention}#2#{} selected #3##<s>2#",
                }
            },
            c_unik_mitchell_i = {
                name = "Attakulla",
                text = {
                    "Permanently add",
                    "held {C:chips}+#1#{} Chips",
                    "to {C:attention}#2#{} selected #3##<s>2#",
                }
            },
            c_unik_narodnaya = {
                name = "Narodnaya",
                text = {
                    "Permanently add",
                    "held {C:mult}+#1#{} Mult",
                    "to {C:attention}#2#{} selected #3##<s>2#",
                }
            },

            c_unik_charleston = { --near vegas, which gambling
                name = "Charleston",
                text = {
                    "Permanently add {C:money}$#1#{}",
                    "to {C:attention}#2#{} selected #3##<s>2#",
                }
            },
            c_unik_charleston_i = { --near vegas, which gambling
                name = "Nuvagantu",
                text = {
                    "Permanently add {C:money}$#1#{}",
                    "to {C:attention}#2#{} selected #3##<s>2#",
                }
            },
            c_unik_whitney = { ---sierra nevada
                name = "Whitney",
                text = {
                    "Permanently add held {C:money}$#1#{}",
                    "to {C:attention}#2#{} selected #3##<s>2#",
                }
            },
            c_unik_whitney_i = { ---sierra nevada
                name = "Tumanguya",
                text = {
                    "Permanently add held {C:money}$#1#{}",
                    "to {C:attention}#2#{} selected #3##<s>2#",
                }
            },
            c_unik_blank_summit = {
                name = "Blank Summit",
                text = {
                    "{C:attention}Copies{} the last used",
                    "{C:unik_summit}Summit{} card", 
                }
            }

        },
        bld_obj_filmcard = {
            c_unik_blindside_disaster = {
                name = "Disaster",
                text = {
                    "{C:attention}Enhance{} #1#",
					"selected Blind#<s>1# into an",
					"{C:attention}Explosive Blind{}"
                }
            },
            c_unik_blindside_propaganda = {
                name = "Propaganda",
                text = {
                    "{C:attention}Enhance{} #1#",
					"selected Blind#<s>1# into a",
					"{C:attention}Locked Blind{}"
                }
            },
        },
        bld_obj_ritual = {
            c_unik_blindside_pentatope = {
                name = "The Pentatope",
                text = {
                    "Creates an",
					"{C:unik_ancient,E:1}Ancient{} Blind"
                }
            },
            c_unik_blindside_portal = {
                name = "The Portal",
                text = {
                    {
                        "Creates an",
                        "{C:unik_exotic,E:1}Exotic{} Blind"
                    },
                    {
                        "Create {C:red}#1#",
                        "{C:red}Voodoo Tag#<s>1#",
                    },
   
                }
            },
            -- ["c_bld_assimilate"] = {
			-- 	["name"] = "Assimilate",
			-- 	["text"] = {
			-- 		{"Select {C:attention}#1#{} Blinds of",
			-- 		"only {C:attention}2 different hues"},
			-- 		{"They are {C:red}destroyed{}, and",
			-- 		"a random {E:1}multicolor{} Blind of",
			-- 		"their {C:attention}hues{} is created"},
			-- 	},
			-- },
            c_unik_blindside_caldera = {
                name = "Caldera",
                text = {
                    {
                        "Create {C:attention}#1#{} random",
                        "{C:unik_summit}Summit Card#<s>1#",
                        "{C:inactive}(Must have room)",
                    },
                    {
                        "{C:attention}#2#{} selected Blind#<s>2#",
                        "{C:attention}permanently {C:red}lose",
                        "played and held",
                        "{C:red}#3#{} Mult{} and {C:chips}#4#{} Chips{} "
                    }
                }
            },
            c_unik_blindside_erosion = { --hasart
                name = "Erosion",
                text = {
					{"Each Blind {C:attention}permanently gains",
					"either {X:mult,C:white}X#3#{} Mult,",
					"{X:chips,C:white}X#4#{} Chips or {C:money}$#5#{}"},
					{"Create a",
					"{C:red}Landslide Tag"}
                }
            },
            c_unik_blindside_mirror = { --hasart
                name = "Mirror",
                text = {
                    {
                        "Add {C:dark_edition}Finish{} to",
                        "{C:attention}#1#{} selected Trinket#<s>1#"
                    },
					{"Create a",
					"{C:red}Gore Tag"}
                }
            },
            c_unik_blindside_repetition = {
                name = "Repetition",
                text = {
                    {
                        "Add {C:dark_edition}Finish{} to",
                        "{C:attention}#1#{} random",
                        "Blind#<s>1# in hand"
                    },
					{"Create a",
					"{C:red}Pentagram Tag"}
                }
            },
            c_unik_blindside_augment = {
                name = "Augment",
                text = {
                    {
                        "Add {C:dark_edition}Shiny{} to",
                        "{C:attention}#1#{} random",
                        "Blind#<s>1# in hand"
                    },
					{"Create a",
					"{C:red}Downscale Tag"}
                }
            },
            c_unik_blindside_bind = {
                name = "Bind",
                text = {
                    {
                        "Create an {C:attention}Additive Tag",
                        "and a {C:attention}Multiplicative Tag",
                    },
					{"Create a",
					"{C:red}Handcuffs Tag"}
                }
            },
            c_unik_blindside_kill = { --hasart
                name = "K I L L",
                text = {
                    {
                        "{C:red}Banish{} a selected",
                        "{C:attention}Blind{}, {C:attention}Consumable",
                        "{C:attention}Price Tag{} or {C:bld_trinket}Trinket",
                    },
                }
            },
            c_unik_blindside_backstab = { --hasart
                name = "Backstab",
                text = {
                    {
                        "Destroy {C:attention}#1#",
                        "selected {C:bld_trinket}Trinket#<s>1#"
                    },
                    {
                        "Create a",
                        "{X:unik_detrimental,C:white}Cursed{} {C:attention}Tag"
                    },
                }
            },
        },
        Voucher={
            v_unik_spectral_merchant = {
				name = "Spectral Merchant",
				text = {
					"{C:spectral}Spectral{} cards",
					"may appear",
					"in the shop",
				},
			},
            v_unik_spectral_tycoon = {
				name = "Spectral Tycoon",
				text = {
					"{C:spectral}Spectral{} cards appear",
					"{C:attention}X#1#{} more frequently",
					"in the shop",
				},
			},
            v_unik_spectral_acclimator = {
				name = "Spectral Acclimator",
				text = {
					"{C:spectral}Spectral{} cards appear",
					"{C:attention}X#1#{} more frequently",
					"in the shop",
                    "Allows control of the",
					"shop's {C:spectral}Spectral Rate{}",
					"{C:inactive}(Check {C:attention}Run Info{C:inactive})",
				},
			},

            v_unik_summit_merchant = {
				name = "Summit Merchant",
				text = {
					"{C:unik_summit}Summit{} cards",
					"may appear",
					"in the shop",
				},
			},
            v_unik_summit_tycoon = {
				name = "Summit Tycoon",
				text = {
					"{C:unik_summit}Summit{} cards appear",
					"{C:attention}X#1#{} more frequently",
					"in the shop",
				},
			},
            v_unik_hiking_gear = {
                name = "Hiking Gear",
                text = {
                    "Create a free",
                    "{C:unik_summit}Mega Summit Pack",
                    "after defeating",
                    "{C:attention}Boss Blind"
                }
            },
            v_unik_mountaineer = {
                name = "Mountaineer",
                text = {
                    "{C:unik_summit}Summit Card{} bonuses are increased",
                    "by {C:attention}X#1#{} for additive values",
                    "and {C:attention}X#2#{} for multiplicative values"
                }
            },
            --blindside
            v_unik_blindside_hiking_boots = {
                name = "Hiking Boots",
                text = {
                    "Create a free",
                    "{C:unik_summit}Jumbo Summit Pack",
                    "in each {C:attention}Boss Shop"
                }
            },
            v_unik_blindside_tent_camp = {
                name = "Tent Camp",
                text = {
                    "{C:unik_summit}Summit{} Booster Packs",
                    "may appear in {C:attention}Boss Shops"
                }
            },
            v_unik_blindside_summoning_circle = {
                name = "Summoning Circle",
                text = {
                    "Create a {C:bld_obj_ritual}Cult Tag",
                    "after defeating {C:attention}Boss Joker"
                }
            },
            v_unik_blindside_sapient_sacrifice = {
                name = "Sapient Sacrifice",
                text = {
                    "{C:bld_obj_ritual}Ritual Cards{} may",
                    "spawn in {C:attention}Blind",
                    "and {C:attention}Boss Shops"
                }
            },

        },
    },
    misc = {
        poker_hands = {
        ['unik_spectrum'] = "Spectrum",
        ['unik_straight_spectrum'] = "Straight Spectrum",
        ['unik_spectrumfuck'] = "Spectrumfuck",
        ['unik_straight_spectrum_royal'] = "Royal Spectrum",
        ['unik_spectrum_house'] = "Spectrum House",
        ['unik_spectrum_five'] = "Spectrum Five",
        ['unik_bulwark'] = "Bulwark",
        },
        poker_hand_descriptions = {
        ['unik_spectrum'] = {
            "5 cards with different suits"
        },
        ['unik_spectrumfuck'] = {
            "8 cards with different suits and ranks",
            "without containing a Straight",
        },
        ['unik_straight_spectrum'] = {
            "5 cards in a row (consecutive ranks),",
            "each with a different suit"
        },
        ['unik_spectrum_house'] = {
            "A Three of a Kind and a Pair with",
            "each card having a different suit"
        },
        ['unik_spectrum_five'] = {
            "5 cards with the same rank,",
            "each with a different suit"
        },
        ['unik_bulwark'] = {
            "5 rankless, suitless cards",
        },
        },
        achievement_descriptions={

            ach_unik_royal_poker="Score a Royal Flush against Video Poker",
            ach_unik_magnet_full_deck="Defeat Maroon Magnet while owning Efficinare",
            ach_unik_unik="Gain UNIK outside of DoE, Antimatter or Wormhole deck",
            ach_unik_rng_ii="Beat the RNG II challenge",
            ach_unik_average_alice="Gain Alice from obtaining Average Alice",
            ach_unik_legendary_blinds="Survive against a Legendary Blind",
            ach_unik_stupid_summoning="Rig an Evocation and use it",
            ach_unik_bloodbath="Have an Oops! All 6s and gain a Demon Tag",
            ach_unik_all_cursed_jokers="Own every Cursed Joker in the collection",
            ach_unik_all_debuffs="Have all your cards and Jokers become debuffed",
            ach_unik_turtle_beaned="Die from 0 hand size due to Depleted Turtle Beans",
            ach_unik_epic_fail="Score under -1.79e308 chips in a single hand",
            ach_unik_royal_fail="Score a Royal Flush against Video Poker and die anyway",
            ach_unik_abyss="Die to a Legendary Blind",
            ach_unik_niko_niko="Have a Niko Niko self-destruct",
        },
        achievement_names={
            ach_unik_royal_poker="Jackpot!",
            ach_unik_space="Spacefarer",
            ach_unik_magnet_full_deck="Big Hand, Iron Fist",
            ach_unik_unik="Self-Insert",
            ach_unik_rng_ii="Dicey",
            ach_unik_average_alice="Alice in Wonderland",
            ach_unik_legendary_blinds="Dante's Inferno",
            ach_unik_stupid_summoning="Stupid Summoning", --done
            ach_unik_bloodbath="Bloodbath 1%", --done
            ach_unik_all_cursed_jokers="Dial 666 to see your UAC spokesperson",
            ach_unik_all_debuffs="Debuffs, Debuffs Everywhere",
            ach_unik_turtle_beaned="Turtle Beaned",
            ach_unik_epic_fail="Epic Fail", --done
            ach_unik_royal_fail="Royal Fuck",
            ach_unik_death_star_moonlight="That's No Moon Light!", --done
            ach_unik_abyss="The Abyss", --done
            ach_unik_niko_niko="You Killed Niko",
        },
        blind_states={},
        challenge_names={
            c_unik_lily_goes_fucking_berserk="Devourer",
            c_unik_chips_only="ChipZel",
            c_unik_mult_only="Multiplication",
            c_unik_common_muck="Common Muck",
            c_unik_boss_rush_2="Enter the Gungeon II",
            c_unik_boss_rush_3="Enter the Gungeon III", --
            c_unik_rng_2="RNG II",
            c_unik_video_poker_1="Jacks or Better",
            c_unik_video_poker_2="Jacks or Better II",
            c_unik_rush_hour_4="Rush Hour IV",
            c_unik_coupon_codes_only="TEMU Vouchers", --No vouchers spawn, start with 4 negative absolute coupon codes and 2 negative KEYGENs. AKA: Vouchers become temporary powerups that cycle per round
            c_unik_monsters="Monsters",
            c_unik_singleton="Singleton",
            c_unik_learning_with_pibby="Learning With Pibby",
            c_unik_cookie_clicker_1 = "Cookie Clicker I",
            c_unik_cookie_clicker_2 = "Cookie Clicker II",
            c_unik_finger_trigger = "Trigger Finger",
            c_unik_finger_trigger_2 = "Trigger Finger II",
            c_unik_rich_get_richer_2 = "Rich Get Richer II",
            c_unik_the_rot = "The Rot",
            c_unik_centrelink = "Centrelink",
            c_unik_catto_boi_adventures = "Catto Boi Adventures",
            c_unik_riff_riff = "Riff Riff",
        },
        collabs={},
        dictionary={
            k_planet_disc = "Circumstellar Disc",
            unik_bulwark = "Bulwark",
            unik_spectrum = "Spectrum",
            unik_straight_spectrum = "Straight Spectrum",
            unik_spectrumfuck = "Spectrumfuck",
            unik_spectrum_house = "Spectrum House",
            unik_spectrum_five = "Spectrum Five",


            overshoot_unik = "Overshoot Effect",
            overshoot_unik_0 = {
                "No effects",
                "Make sure to not score",
                "too high too many times...",
            },
            overshoot_unik_1 = {
                "+1 Ante every 5 Overshoot",
            },
            overshoot_unik_2 = {
                "+1 Ante every 5 Overshoot",
                "Epic Blinds can spawn",
                "after round 40",
                "Finisher Blinds spawn",
                "twice as often"
            },
            overshoot_unik_3 = {
                "+1 Ante every 5 Overshoot",
                "Epic Blinds can spawn anytime",
                "Legendary Blinds can spawn",
                "after round 40",
                "Finisher Blinds spawn",
                "4X as often"
            },
            overshoot_unik_4 = {
                "+1 Ante every 5 Overshoot",
                "Epic Blinds can spawn anytime",
                "Legendary Blinds can spawn anytime",
                "+1 ante per overshoot over 20",
                "All Boss Blinds are Finishers"
            },
            overshoot_unik_5 = {
                "+1 Ante every 5 Overshoot",
                "Epic Blinds can spawn anytime",
                "Legendary Blinds can spawn anytime",
                "+1 ante per overshoot over 20",
                "All Blinds are Epic+ Blinds"
            },
            --blindside versions
            overshoot_unik_0_blindside = {
                "No effects",
                "Make sure to not score",
                "too high too many times...",
            },
            overshoot_unik_1_blindside = {
                "+1 Ante every 5 Overshoot",
            },
            overshoot_unik_2_blindside = {
                "+1 Ante every 5 Overshoot",
                "Ancient Jokers can spawn anytime",
                "after round 40",
                "Legendary+ Jokers spawn",
                "twice as often"
            },
            overshoot_unik_3_blindside = {
                "+1 Ante every 5 Overshoot",
                "Ancient Jokers can spawn anytime",
                "Exotic Jokers can spawn anytime",
                "after round 40",
                "Legendary+ Jokers spawn",
                "4X as often"
            },
            overshoot_unik_4_blindside = {
                "+1 Ante every 5 Overshoot",
                "Ancient Jokers can spawn anytime",
                "Exotic Jokers can spawn anytime",
                "+1 ante per overshoot over 20",
                "All Jokers are Legendary+ Jokers"
            },
            overshoot_unik_5_blindside = {
                "+1 Ante every 5 Overshoot",
                "Ancient Jokers can spawn anytime",
                "Exotic Jokers can spawn anytime",
                "+1 ante per overshoot over 20",
                "All Jokers are Ancient+ Jokers"
            },

            k_unik_lartceps="Lartceps",
            b_unik_lartceps_cards = "Lartceps Cards",
            k_unik_summit = "Summit",
            b_unik_summit_cards = "Summit Cards",
            unik_legendary_blinds_option = "Epic and Legendary Blinds (Restart Required)",
            unik_cryptid_nerfs_option = "Cryptid Nerfs (Restart Required)",
            k_unik_egg_pack = "Eggcellent Pack",
            k_unik_711="7-Eleven!",
            k_unik_happiness1="HAPPINESS.",
            k_unik_happiness2="HAPPINESS IS MANDATORY.",
            k_unik_happiness3="TREASON!",
            k_unik_nuked="DIE.          NOW.",
            k_unik_common_jokers="At least 60% of owned Jokers must be Common",
            k_unik_artisan_builds="aNd ThErE\'s ThE ReRoLlLl!!!!111!!!!",
            k_unik_artisan_builds_epic='"GIVE ME THE F-CKING COMPUTER, JIMBO!!!!"',
            k_unik_artisan_builds_epic_lose='"FINE, YOU F-CKING COWARD, NOW DIE!!!!"',
            k_unik_artisan_builds_epic_line2="If tension is < 23,", --aka you're forced to progress straddle with this. This will be bumped up to 33 in v0.0.9
            k_unik_artisan_builds_epic_line3="On Blind Select, die",
            k_unik_artisan_builds_epic_line2alt="If less than ", 
            k_unik_artisan_builds_epic_line2alt2=" rerolls are done this ante,", 
            k_unik_artisan_builds_epic_placeholder="If less than (rerolls this run)^0.8 rerolls are done this ante,",
            k_unik_pentagram_start="Hell's Legion is coming...",
            k_unik_pentagram_purified="Sent to hell!",
            k_unik_batman_start='"You WILL ALL be forgotten, Jokers. Because of me."',
            k_unik_legendary_batman_start='"I\'m doing what YOU won\'t! I\'m taking them out."', -- red hood
            k_unik_magnet_start='The age of steel is over...',
            k_unik_magnet_legendary_start='Torture and agony baked in iron.',
            k_unik_nuke_start="Nuclear war is coming...",
            k_unik_legendary_nuke_start='"Jesus Christ! They\'ve done it... They\'ve done it!"', --threads 1984
            k_unik_placard_start="NO PLACARDED LOADS IN PLAY",
            k_unik_boo_start="Bigger Boo wants to know your location",
            k_unik_rot_start='"I cannot help you. I cannot even help myself."', --Five Pebbles
            k_unik_goalpost_start= '"I am altering the deal. Pray I don’t alter it any further."', -- darth vader, moving the goalposts
            k_unik_protection_racket_start='"The government has organized a protection racket."',
            k_unik_video_poker_start='#1 Classic Video Poker Games Worldwide!',
            k_unik_epic_cookie_start='"Cookies are mean\'t to be eaten!"',
            k_unik_boo_disabled="Exorcised!",
            k_unik_boo_possessed="Possessed!",
            k_unik_boo_eternal_bypass="Eternal Bypassed!",
            k_unik_the_plant_debuffed="OMNOMNOMNOMNOMNOM!",
            k_unik_plant_no_face="Wilted!",
            k_unik_blind_start_plant="The Plant",
            k_unik_blind_start_manacle="The Manacle",
            k_unik_blind_start_tooth="The Tooth",
            k_unik_blind_start_wheel="The Wheel",
            k_unik_blind_start_house="The House",
            k_unik_manacle_small="Slipped out!",
            k_unik_manacle_big="Broken out!",    
            k_unik_blind_start_wall="The Wall",   
            k_unik_wall_jumped="Jumped over!",   
            k_unik_weapon_destroyed="Broke!",
            k_unik_passport_denied="Denied!",
            k_unik_goading_fuck_you="FUCK YOU!",
            k_unik_goading_f_u_family_friendly="GET OUT!",
            k_unik_window_fixed="Fixed!",
            k_unik_blind_start_window="The Window",
            k_unik_blind_start_head="The Head",
            k_unik_blind_start_club="The Club",
            k_unik_blind_start_goad="The Goad",
            k_unik_blind_start_hook="The Hook",
            k_unik_blind_start_orta_hammer="The Hammer (Ortalab)",
            k_unik_orta_hammer_stripped="Stripped!",
            k_unik_arm_downgrade="Downgrade!",
            k_unik_hooked="Discarding!",
            k_unik_headless_rotted="Rotted!",
            k_unik_house_demolished="Demolished!",
            k_unik_arm_healed="Healed!",
            k_unik_blind_start_arm="The Arm",
            k_unik_water_burgular="Drained!",
            k_unik_boss_blind_joker="Boss Blind",
            k_unik_too_bad="Too Bad!",
            k_unik_ghost_trap_captured="Captured!",
            k_unik_ghost_trap_explode="Too much!",
            k_unik_plasma_deck_fail="Not Balanced!",
            k_unik_lily_sprunki_normal="*Microwave Sounds* How did I get here?",
            k_unik_lily_sprunki_monster="RRRAGGRAAGRGRGRHHHH!!!",
            k_unik_lily_sprunki_tired="I need to rest a while...",
            k_unik_white_lily_not_committed="(Not committed)",
            k_unik_white_lily_committed="(Committed)",
            k_unik_lily_sprunki_after="oh... oh... god...",
            k_unik_no_standing_towed="Towed Away!",
            k_unik_impounded="Impounded!",
            k_unik_debt="Not Enough Money!",
            k_unik_poppy_placeholder="(2.5x requirements)",
            k_unik_nuke_placeholder="(3x requirements)",
            k_unik_legendary_nuke_placeholder="(^1.4 requirements)",
            k_unik_vice_placeholder ="(halved Showdown Boss spawn ante requirements)",
            k_unik_vice_placeholder2 ="(2x requirements)",
            k_unik_batman_placeholder="(80% of)",
            k_unik_epic_box_placeholder="(60%)",
            k_unik_magnet_placeholder="(50% of)",
            k_unik_racket_warning="Must have at least $40",
            k_unik_magnet_warning="Must not hold any Steel Cards",
            k_unik_magnet_legendary_warning="Must not hold or play any Steel Cards",
            k_unik_legendary_pentagram_start='"Dial 666 to see your UAC representative!"',
            k_unik_legendary_pentagram_die="YOU CAN'T DO THAT",
            k_unik_video_poker_warning="High cards are banned and pairs must have scoring Jacks or Better",
            k_unik_spawned="Spawned!",
            k_unik_disposed="Disposed!",
            k_unik_you_killed_niko="You Killed Niko.",
            k_unik_taste_of_power="Enjoy it while it lasts!",
            ph_unik_instakill_hand="YOU WILL DIE.",
            k_unik_die="DIE.",
            k_unik_only_stone="Must not play cards with ranks or suits",
            k_unik_boss_immune="YOU CANNOT STOP IT",
            k_unik_boss_reroll_nope="YOU CANNOT CHANGE YOUR FATE",
            unik_debuff_no_pairs="No Pairs",
            k_unik_average_alice="Average!",
            k_unik_active="Active!",
            k_unik_viced="Showdowns now appear twice as often",
            k_unik_cube_pack = "Cube Pack",
            k_unik_character_pack = "Character Pack",
            k_unik_lartceps_bundle = "Lartceps Bundle",
            k_unik_lartceps_pack = "Lartceps Pack",
            k_unik_hands_remaining = " scoring hands remaining",
            k_unik_base = " base",
            k_unik_high_score = "=Best hand in Run",
            k_unik_legendary_crown_start="",
            k_unik_legendary_crown_defeat_x_times1="Defeat this blind ",
            k_unik_legendary_crown_defeat_x_times2=" time(s)",
            k_unik_legendary_crown_placeholder="(Max Hands)",
            k_unik_odd_and_even = "(Scoring odd and even)",
            k_unik_cards="cards",
            k_unik_debuffed_card_only="Must only play debuffed cards",
            k_unik_crudes_only= "Must only play or hold Crude Blinds",
            k_unik_xenomorph_start='"Get away from her, you bitch!"',
            k_unik_darth_vader_start='"Be careful not to choke on your aspirations, Director."',
            --placeholder fusion rarities
            k_unik_transcendent_placeholder = "Transcendent",
            k_unik_ritualistic_placeholder = "Ritualistic",
            k_unik_hurry_up="IMPOUNDMENT SOON",
            k_unik_hurry_up2="IMPOUNDMENT IMMINENT",
            k_unik_reed_placeholder="(2 random ranks from deck)",
            k_unik_reed_part1 = "a",
            k_unik_reed_part2 = "or",
            k_unik_epic_sand_placeholder = "(Tags held)",
            k_unik_half = "Half",
            k_defeated_by = "KILLED BY",
            k_unik_none_hand_banned = "None hand is banned",
            k_unik_jaundice_jack = "If a Jack not discarded before hand, convert random Joker to Hit the Road",
            k_unik_hate_ball = "If an 8 is not in scoring hand, convert random Joker to 8 Ball",
            k_unik_hate_8 = "I H8 U! U H8 ME!",
            k_unik_septic_seance = "If hand is not Straight Flush, convert adjacent Jokers to Seance",
            k_unik_jackshit = "JACKSHIT!",
            k_unik_seance_or_else="SEANCE OR ELSE!",
            k_unik_chamber_placeholder="(Joker rarities owned)",
            k_unik_chamber_placeholder2="(Joker rarities owned)",
            k_unik_chamber_warning1="Next ",
            k_unik_chamber_warning2=" hands will add to the blind size",
            b_unik_devour = "DEVOUR",
            b_spectral_rate = "Spectral Rate",
            cry_good_luck_ex = "Good luck!",
            k_unik_no_bet_pair = "Must not play Bet or Pair",


            --Moonlight Cookie: She will be the first Joker with full bos functionality (has a fusion, different quotes)
            ---Normal:
            k_unik_moonlight_normal1 = "May I wish you happy dreams...",
            k_unik_moonlight_normal2 = "The stars dance and the dreams flow...",
            k_unik_moonlight_normal3 = "It will be nice to dream for a while...",

            --Unik
            ---Normal:
            k_unik_unik_normal1 = "Oh hello there!",
            k_unik_unik_normal2 = "For why I like the number '7'? Just a hunch one day.",
            k_unik_unik_normal3 = "Not sure if you can tell that I am male...",
            k_unik_unik_normal4 = "I can admittedly be a bit dreary at times...",
            k_unik_unik_normal5 = "Uh, meow?",
            k_unik_unik_normal6 = "Funny that I call myself and my friends 'Ancients'...",


            k_unik_unik_scared1 = "Wh... IT'S TOO MUCH!!!",
            k_unik_unik_scared2 = "PLEASE STOP! I can't handle this!",
            k_unik_unik_scared3 = "AHHHH AAAAAHHHHHHH!!!!",
            --Chelsea
            ---Normal:
            k_unik_chelsea_normal1 = "Hola! Maybe I can help out?",
            k_unik_chelsea_normal2 = "What is all this? Everything is quite different...",
            k_unik_chelsea_normal3 = "Hey, is it alright if I do something here?",
            k_unik_chelsea_normal4 = "I miss being with my family...",
            k_unik_chelsea_normal_1member = "Mom! It's nice to not be alone for once...",
            k_unik_chelsea_normal_family = "Oh! Maya, Yokana! I'm glad you two are here!",

            k_unik_maya_normal1 = "Please don't mind me, I can be a bit moody at times...",
            k_unik_maya_normal2 = "With Paraiso going downhill, it's hard to for me to be happy...",
            k_unik_maya_normal3 = "I enjoy being with my family, kind of what keeps me going...",
            k_unik_maya_normal4 = "As for where I used to live... it's gone.",
            k_unik_maya_chelsea = "Ah! Chelsea! Brings me joy...",
            k_unik_maya_yokana = "Oh Yokana! I'm happy you're here...",
            k_unik_maya_family = "Chelsea, Yokana... Oh, you'all make my day!...",

            k_unik_yokana_1 = "So, lets get going shall we?",
            k_unik_yokana_2 = "Hah... Quite an interesting place!",
            k_unik_yokana_3 = "It would be great to be with my family here with me.",
            k_unik_yokana_4 = "I prefer not to discuss about my... nevermind...",
            k_unik_yokana_maya = "Maya!... I appreciate her and do understand each other...",
            k_unik_yokana_chelsea = "My daughter, Chelsea! She's quite sweet!",
            k_unik_yokana_family = "Maya! Chelsea! Everyone's here!",

            k_unik_white_lily_normal1 = "I wished to make everyone happy...",
            k_unik_white_lily_normal2 = "I do have my duties as Faerie Queen to do...",
            k_unik_white_lily_normal3 = "I let myself go astray... I never wanted it that way...",
            k_unik_white_lily_normal4 = "The Faerie Kingdom... I still feel proud there...",
            k_unik_white_lily_normal5 = "I do wish I can get others help... Yet I feel I should do it alone...",
            k_unik_white_lily_normal6 = "Maybe I should tell him about what happened with Elder Faerie...",

            k_unik_pibby_normal1 = "Learning is so much fun!",
            k_unik_pibby_normal2 = "Well what shall we learn today?",
            k_unik_pibby_normal3 = "I believe it's counting time!",
            k_unik_pibby_darkness1 = "Oh no... That thing is here!",
            k_unik_pibby_darkness2 = "After all this time? How did it get here?...",
            k_unik_pibby_scared1 = "Aah! Those numbers! Too much to learn!",
            k_unik_pibby_scared2 = "Please, please be ok, it's getting too much!",
            k_inactive_ex = "Inactive",

            --Kouign amann cookie:
            k_k_amann_normal1="I am reliable AND sweet!",
            k_k_amann_normal2="I'm strong! That's what makes me so lovely!",
            k_k_amann_normal3="I am cute as I am diligent!",
            k_k_amann_normal4="The Light is in my dough!",
            k_k_amann_normal5="Working hard makes a Cookie so much sweeter!",
            
            -- k_k_amann_trigger1="Justice be served!",
            -- k_k_amann_trigger2="The light shall show the way!",
            -- k_k_amann_trigger3="My Paladin's Spirit!",
            -- k_k_amann_trigger4="Sweet and strong, here I come!",

            --Poppy
            k_poppy_normal1="Oh! It's nice seeing you here!",
            k_poppy_normal2="Hi! HIIIII!!!",
            k_poppy_normal3="Lets go hang out one day!",
            k_poppy_normal4="Ooh! How's it going everyone?!",
            k_poppy_normal5="I bet this run will go well!",
            
            k_poppy_trigger1="Yippee!",
            k_poppy_trigger2="Let's go Poppy!",
            k_poppy_trigger3="I did it!",
            k_poppy_trigger4="Yay!",

            k_unik_niko_normal1="Oh, hi! My name is Niko!",
            k_unik_niko_normal2="This is something different...",
            k_unik_niko_normal3="I think I can help out here!",
            k_unik_niko_normal4="I do miss being with my mom...",

            k_unik_niko_trigger1 = "How this?",
            k_unik_niko_trigger2 = "I've heard of these, they're quite strong...",
            k_unik_niko_trigger3 = "Hey... I think this'll help out...",

            k_unik_niko_nikoed="Oh god... I don't feel right...", --Niko sticker

            unik_plus_lartceps = "+1 Lartceps...",
            unik_plus_summit = "+1 Summit",
            k_unik_copied = "Copied...",
            k_unik_epic_sand_cry_1 = "^2 Blind size",
            k_unik_epic_sand_cry_2 = "per tag held",
            k_unik_tag="tags",
            k_unik_epic_vice_placeholder = "(4, increase by ^1.05 per Tukehtumisenpahe)",
            ph_game_over="YOU ARE DEAD",
            k_unik_leg_tornado_warn_1 = "Must only play the last ",
            k_unik_leg_tornado_warn_2 = " cards in deck",
            k_unik_tornado_placeholder = "(Current Discards)",
            k_chips = "Chips",
            k_unik_must_select_four="Must select at least 4 cards to skip",

            k_akyrs_all_unskippable_blinds = "All Blinds this Ante are unskippable",
            k_akyrs_unskippable_blind = "Cannot be skipped",
            k_akyrs_blind_difficult_epic = "Epic Blind",
            k_akyrs_blind_difficult_legendary = "Legendary Blind",
            k_unik_legendary_blind_finity = "Legendary Blind",
            k_unik_detrimental = "Detrimental",
            k_unik_ancient = "Ancient",
            k_unik_exquisite = "Exquisite",

            k_legendary_crown_normal1 = "I tried to climb the mountain...",
            k_legendary_crown_normal2 = "I should've listened to her...",
            k_legendary_crown_normal3 = "I should've known better...",
            k_legendary_crown_normal4 = "Please don't make the same mistake as I did...",

            k_plus_code = "+1 Code",

            cry_tax_placeholder_fixed = "(X0.8 blind requirements)",
            k_unik_back_to_back1="Must defeat ",
            k_unik_back_to_back2=" Blind(s) back-to-back",
            k_unik_miser_placeholder="15 x (1+(Loputonahnes encountered x 0.1))",
            unik_the_descending = "The Descending",
            k_overshoot = "Overshoot",
            k_unik_brain_placeholder = "math.min(Card Selection Limit,Hand Size)",
            k_unik_perished="Perished!",
            k_unik_last_tile="LAST TILE 海底撈月",
            k_unik_wheel_burst="Bursted!",
            k_unik_xchips_not_vanilla1="XCHIPS IS NOT VANILLA!1!!1!!",
            k_unik_xchips_not_vanilla2="XCHIPS ALREADY EXISTS!!1!! IT'S CALLED MULT!1!!1",
            k_unik_xchips_not_vanilla3="THINK! THINK! YOUR DEPENDENCE ON XCHIPS IS DISGUSTING!!11!!!",
            k_unik_xchips_not_vanilla4="BUNCO IS NOT VANILLA CAUSE IT USES XCHIPS!!!!11!!!",
            cry_unredeemed = "Unredeemed...",
            k_unik_dried_up = "Dried Up!",
            k_unik_D16_boom = "B O O M !",
            k_unik_megatron_rage1 = "DIE!",
            k_unik_megatron_rage2 = "BURN IT ALL!",
            k_unik_megatron_rage3 = "ITS NOT OVER TILL EVERYONE IS DEAD!",
            k_unik_megatron_rage4 = "IACON CITY IS MINE!",
            k_unik_megatron1 = "THE PRIMES ARE NOTHING BUT A FUCKING FARCE!",
            k_unik_megatron2 = "DECEPTICONS, RISE UP!",
            k_unik_megatron3 = "THE FUCKING PRIMES ARE THE REAL ENEMY!",
            k_unik_megatron4 = "ANYONE WHO OPPOSES ME SHALL BE EXECUTED!",
            k_unik_magiced = "Hope you enjoy permanent shop bloat...",

            k_unik_summit_pack = "Summit Pack",

            k_unik_magician_placeholder = "(^1.15 requirements)",
            k_unik_double_up = "Supersize Me!",
            k_unik_banished = "Banished!",
            k_unik_repeat = "AGAIN!",

            k_unik_blossom_normal1 = "Crime and villainy has no place here!",
            k_unik_blossom_normal2 = "Bringing safety to all, in Townsville and here!",
            k_unik_blossom_normal3 = "Seems different here, but I'll be here to fight for you!",
            k_unik_blossom_normal4 = "I can be cute AND strong at the same time!",
            k_unik_blossom_trigger1 = "Ayyah!",
            k_unik_blossom_trigger2 = "Hah!",
            k_unik_blossom_trigger3 = "Here I go!",
            k_unik_blossom_trigger4 = "On my lead!",

            k_unik_reggie_normal1 = "Hi! I'm Reggie! I like boys!",
            k_unik_reggie_normal2 = "I've heard there's also another femboy like me here...",
            k_unik_reggie_normal3 = "Heh... Quite a strange place here...",
            k_unik_reggie_normal4 = "I do have something up my sleeve, from my magic back then...", --That time when the spell went wrong I think
            k_unik_reggie_trigger1 = "Cute...",
            k_unik_reggie_trigger2 = "I'll help out!",
            k_unik_reggie_trigger3 = "Wanna see what I can do?",
            
            k_unik_sundae_normal1 = "Come one, come all, to Sugarland!",
            k_unik_sundae_normal2 = "Nothing beats hearing the joyful laughter of Cookies!",
            k_unik_sundae_normal3 = "Come along and join the fun here!",
            k_unik_sundae_normal4 = "Hehehe! It'll be fun at Sugarland!", -- [suit]!

            k_unik_sundae_trigger1 = "Hehe!",
            k_unik_sundae_trigger2 = "These should be quite fun!",
            k_unik_sundae_trigger3 = "Nothing's like a great treat from Sugarland!",

            k_unik_must_select = "Must select ",
            k_unik_skip_req = " to skip",
            k_unik_skip_req2 = " to skip safely",

            k_unik_eternal_egg_normal1= "SWASHBUCKLER AND I GO WAYYY BACK...",
            k_unik_eternal_egg_normal2= "ETERNAL EGGS ARE GOOD! SWASHBUCKLER AND TEMPERANCE!",
            --if you do have eternal egg
            k_unik_eternal_egg_normal3= "DON'T WORRY ABOUT YOUR SLOT, COWARD.",
            k_unik_eternal_egg_normal8= "IT WAS A SHAME WHAT HAPPENED TO YOUR SLOT.",
            k_unik_eternal_egg_normal7= "DONT TRY TO LOCKPICK YOUR WAY OUT OF THIS.",
            --If you dont have eternal egg
            k_unik_eternal_egg_normal4= "REGRETTING YOUR DECISION NOW?",
            k_unik_eternal_egg_normal5= "YOU DIDN'T GET THE ETERNAL EGG, I KILLED SOMEONE ANYWAY.",
            k_unik_eternal_egg_normal6= "THAT EGG COULD'VE BEEN HELPFUL, A SHAME THAT SOMEONE HAD TO DIE.",

            k_unik_triggered="Triggered!",
            b_take = "TAKE",
            k_unik_protected = "Protected!",
            k_unik_stored = "Stored!",
            k_unik_redirected = "Redirected!",

            k_unik_catto_boi_normal1 = "Diamonds... Close enough for me...",
            k_unik_catto_boi_normal2 = "Fragments, Frozen Tuna and now this? At least it's different...",
            k_unik_catto_boi_normal3 = "I wonder how Big Boi would find this?",
            k_unik_catto_boi_normal4 = "PLEASE NOT THOSE COLOURS! I don't want that to experience it again...",
            k_unik_catto_boi_why1 = "Please... Don't...",
            k_unik_catto_boi_why2 = "I CAN'T EXPERIENCE THIS AGAIN!...",
            k_unik_catto_boi_die = "AAAAAAARRRRRGGGHHHH!!.....",

            k_unik_lily_normal1 = "Why am I wearing a Microwave? Not sure, but I'm used to it...",
            k_unik_lily_normal2 = "I can eat lots of things while as a beast... in theory.",
            k_unik_lily_normal3 = "Hi... I'm Lily! ",
            k_unik_lily_normal4 = "Shame I don't look like a girl while as a beast...",
            k_unik_lily_normal5 = "Apart from my duties, I don't hang out much...",
            k_unik_lily_normal_bloat = "I can destroy all these cards you know?",
            k_unik_lily_normal_bloat1 = "Feeling quite hungry looking at all these cards...",

            k_unik_lily_trigger1 = "TIME TO BITE!",
            k_unik_lily_trigger2 = "THOSE CARDS ARE MINE!",
            k_unik_lily_trigger3 = "RRRAGGRAAGRGRGRHHHH!",

            k_unik_lily_beast1 = "WATCH OUT FOR MY BITE!",
            k_unik_lily_beast2 = "BEAST GIRL HERE! NOW TIME TO SMASH!",
            k_unik_lily_beast4 = "DON'T MIND ME, JUST DOING WHAT I DO BEST.",
            k_unik_lily_beast3 = "DON'T ASK HOW MY HEAD STILL FITS IN THIS.",

            k_unik_lily_after1 = "Tastes... OK.",
            k_unik_lily_after2 = "Whew!",
            k_unik_lily_after3 = "Oh... and back to normal...",

            k_unik_lily_exhaust1 = "I need some time to digest what I ate...",
            k_unik_lily_exhaust2 = "Need a break before I transform again...",
            k_unik_lily_exhaust3 = "I want to rest now...",
            k_unik_lily_exhaust4 = "Well at least my clothes fix themselves...",
            --more overshoot shit
            k_unik_overshoot_addition = "OVERSHOOT",
            k_unik_overshoot_score = "SCORE NEEDED",
            k_current = "Current",
            k_overshoot_effects = "Active Overshoot Effect",
            k_unik_cap = "Cap",
            k_unik_dead_ex = "Dead!",

            k_unik_code = "Code: ",
            k_all_hands_no_sf= "All hands except Straight Flush",
            k_unik_height_placeholder = "(Most Played Hand)",
            k_unik_height_1 = "All hands except the final hand will add to the Blind Size",
            k_unik_height_2 = "Final Hand must be a ",
            k_unik_toxin_1 = "First hand will multiply the Blind Size",
            k_unik_toxin_2 = "Must only play ",
            k_unik_overshoot_cap_title = "Cap",
            k_overshoot_unik_cap_info = {
                "Overshoot is capped by",
                "the value displayed.",
                "Will increase if Overshoot",
                "increase goes above cap",
                "Slowly decreases if not",
                "triggering Overshoot",
            },

            k_flower_potted = "YOU IDIOT!",
            unik_overshoot_config = "Overshoot level (Restart Required)",
            unik_overshoot_off = "Disabled (Not recommended)",
            unik_overshoot_lenient = "Lenient",
            unik_overshoot_strict = "Strict (Recommended)",

            unik_legendary_blinds_desc1 = "Enable Epic/Legendary Blinds when Overshoot is high",
            --they may have a different spawning condition instead.
            unik_legendary_blinds_desc3 = "With BOOK OF SHADOWS active, without Overshoot, Epic Blinds will spawn after Round 40 and Legendary Blinds after 90 no matter what.",
            unik_always_toggle_unlock_option = "Always enable 'Unlock All'",
            unik_always_toggle_unlock_desc = "Always keep Unlock All enabled, even when already pressed",
            unik_always_toggle_unlock_desc2 = "Useful for mod testing",
            unik_overshoot_enable_desc = "Enable detrimental effects when you score too much above requirements, highly recommended with Big Number mods",
            unik_overshoot_enable_desc2 = "With BOOK OF SHADOWS active, it's recommended to disable this as it's not balanced with frequent use of Big Numbers; Enable Straddle instead.",
            unik_menu_desc = "Enable the custom menu screen",
            unik_enable_overshoot_option = "Enable Overshoot",
            unik_custom_menu_option = "Enable Custom Menu (Restart Required)",
            unik_cryptid_nerfs_desc1 = "Nerf some of Cryptid's content when installed",
            unik_overshoot_desc1 = "Off: Highly not recommended, especially with mods such as Cryptid (Can go into slop territory)",
            unik_overshoot_desc2 = "\"Lenient\": Similar to the old system, always +1 if Overshooting Score (Can be slow to notice)",
            unik_overshoot_desc3 = "Strict: Gain more Overshoot the more you score over the limit",

            unik_indigenous_summit_names_option = "Indigenous Summit Names",
            unik_indigenous_summit_names_desc = "Some Summits will be renamed to their Indigenous names",

            k_unik_light = "Light",
            k_unik_dark = "Dark",
            k_unik_gray = "Gray",
            b_unik_banished_items = "Banished Items",
            ph_no_banished = "No Banished Items this run",
            k_unik_banish_desc = "These Items will not appear again this run",
            k_unik_random_hue = "(Random Hue)",
            k_unik_joker_immune = "Joker is immune!",
            k_unik_jchips = " Jchips",
            k_unik_jchips_base = " Base Jchips",
            k_unik_jmult = "Jmult",
            k_unik_all_purple = "All played Blinds must contain Purple hues",
            k_unik_all_yellow = "All played Blinds must contain Yellow hues",
            k_unik_cannot_skip = "Unskippable",
            k_glass = "Glass",
            k_unik_pink="Pink Cards",
            k_unik_rescores = "Rescores",
            k_unik_not = "NOT",
            k_unik_probability_fail = "Probability Failure",
            k_unik_hands_lost = "per Hand",
            k_unik_discards_lost = "per Discard",
            k_unik_rankless_suitless = "Rankless and Suitless",
            k_unik_sticker_remove= "Sticker removal",
            k_unik_steel = "Steel",
            k_bonus_cards = "Bonus Cards",
            k_timber_cards = "Timber Cards",
            k_retriggers = "Retriggers",
            k_single_king = "X1 King",
            k_light_suits = "Light Suits",
            k_dark_suits = "Dark Suits",
            k_unik_positive = "Positive",
            k_unik_deckbloat = "HOPE YOU LIKE BLOAT!",
            k_unik_exotic = "Exotic",
            k_unik_rerolled = "Rerolled!",
            k_unik_hunter_1 = "Targeting!",
            k_unik_hunter_2 = "Hunted!",
            k_unik_ai = "CAKADILLO! FUCKYOUTINO!",
            k_unik_ai_upgrade = "Created!",
            k_unik_lowered = "Reduced!",
            k_unik_fiendish_cashout = "WHAT'S THE MATTER? SHORT ON CASH???!!!",
            k_unik_fat_joker_placeholder = "(Half of Full Deck)",
            k_unik_goob_warning = "will be downgraded",
            k_unik_edition_warning = "Hand contains Blinds with editions",
            k_unik_trim_warning = "Hand contains untrimmed Blinds",
            k_unik_complementary_warning = "Hand contains untrimmed or editioned Blinds",
            k_unik_enhancement_warning = "Hand contaings Blinds with Trims",
            k_unik_random_blind = "(a random Blind in deck)",
            k_unik_destroyed = "Destroyed!",
            k_unik_blind = "blind",
            k_unik_card = "card",
            k_unik_applied = "Applied!",
            k_unik_not_applied = "Not Applied",
            k_unik_redeo_placeholder = "(Total money spent this run)^0.9",
            
            k_unik_goob_normal1 = "Want a hug?",
            k_unik_goob_normal2 = "It'll be a nice day today!",
            k_unik_goob_normal3 = "All these cards... Seems quite fun!",

            k_unik_goob_levelup1 = "Get over here! Teeheehee!",
            k_unik_goob_levelup2 = "It's time for hugs!",
            k_unik_goob_levelup3 = "Ahhhh... Hug...!",
            k_showmen = "Showmen",

            --Detriment stuff
            k_unik_detriments = "Detriments",
            k_unik_detriment = "Detriment",
            k_unik_subpar = "Subpar",
            k_unik_significant = "Significant",
            k_unik_severe = "Severe",
            k_unik_catastrophic = "Catastrophic", --currently unused

            k_unik_poop_remove = "Cleaned up!",
            k_unik_deflated = "Brought down!",
            k_unik_fight_club_quit = "Resigned!",
            k_unik_baneful_pack = "Baneful Pack",
            k_unik_booster_opened = "Opened!",
            k_unik_blind_start_flame = "The Flame",
            k_unik_flame_extinguish = "Extinguished!",
            k_unik_ransomware_thanks = "T H A N K   Y O U",
            k_unik_ransomware_rage = "}}:fhE&#(4${{F{F\"'FO##$11)*874$$66_---}",
            k_unik_incinerator = "Incinerated!",
            k_unik_perishing = "The Decay Starts...",
            k_unik_abstract_throw_away = "Thrown Away!",
            k_unik_melted = "Melted!",
            k_unik_smashed = "Smashed!",

            bunc_mysterious_tarot = "Tarot?",
        },
        high_scores={},
        labels={
            unik_shining_glitter="Glittergrid",
            unik_steel="Steel",
            unik_positive="Positive",
            unik_halfjoker = "Half",
            unik_bloated="Bloated",
            unik_fuzzy="Fuzzy",
            unik_corrupted="Corrupted",
            unik_depleted = "Depleted",
            unik_impounded = "Impounded",
            unik_niko = "Niko",
            unik_disposable = "Disposable",
            unik_lartceps = "Lartceps",
            unik_summit = "Summit",
            unik_triggering = "Triggering",
            unik_ultradebuffed = "Ultradebuffed",
            unik_baseless = "Baseless",
            unik_limited_edition = "Limited Edition",
            unik_copper_seal = "Copper Seal",
            unik_blindside_explosive_seal = "Explosive Blind",
            unik_blindside_locked_seal = "Locked Blind",
            unik_shielded = "Shielded",
            unik_claw_mark = "Claw Mark",
            unik_decaying = "Decaying",
            unik_taw = "TAW",
            unik_lily_mark = "Mark of the Lily",
            unik_mad = "M.A.D",
            unik_impounded_blindside = "Locked",
            unik_ransomed = "Ransomed",
        },
        quips={
            special_lose_unik_you_got_nil={
                "You're NOT supposed to get",
                "that in the first place!"
            },
            --Getting killed when you go over 3x score in Indigo ICBM
            special_lose_unik_get_nuked={
                "I'm sure you're happy",
                "getting nuked after",
                "flying too high!",
            },
            --Getting killed by raspberry racket
            special_lose_unik_racket={
                "Should've known that",
                "messing around with",
                "protection rackets is",
                "a bad idea!"
            },
            --Getting killed by bigger boo
            special_lose_unik_bigger_boo={
                "Maybe play Yoshi's Island",
                "W2-4 to practice fighting",
                "ghosts before your next revive!",
            },
            special_lose_unik_red_rot={ --red rot
                "I do suggest not",
                "entering Five Pebbles",
                "with the condition he has!",
            },
            --Turquoise tornado, harlequin hurricane,
            special_lose_unik_F5={
                "Maybe we could've gotten",
                "the storm-chasing clown car!",
            },
            --Tall poppy syndrome
            special_lose_unik_tall_poppy_syndrome={
                "Jeez, people these days...",
                "They like to cut down",
                "poppies like us..."
            },
            --the joyless
            special_lose_unik_jollyless={
                "[DATA EXPUNGED]",
            },
            --white wire
            special_lose_unik_white_wire={
                "Maybe practice high cards",
                "and no discards",
                "against the Needle!",
            },
            --getting killed when you disable the petard
            special_lose_unik_hoist_by_his_own_petard={
                "Oh the saying goes...",
                "Hoist by his own petard!",
            },
            --getting killed by batman
            special_lose_unik_defeated_by_batman={
                "Maybe if we go to",
                "Arkham asylum, we may",
                "have a chance to escape!",
            },
            --getting killed by purple pentagram
            special_lose_unik_killed_by_pentagram={
                "Nothing's worse than",
                "dying to a bunch of",
                "cursed entities!",
            },         
            --getting killed by persimmon placard
            special_lose_unik_killed_by_placard={
                "It looks like you",
                "did not invest in",
                "your jokers. Maybe",
                "do that next time!"
            },      
            --getting killed by the leak
            special_lose_unik_the_leak={
                "Damn! You need to get",
                "a better Sync Catalyst",
                "next time!",
            },   
            --getting killed by artisan builds
            special_lose_unik_artisan_builds={
                "Maybe watch Gamers Nexus's",
                "video on the Artisan Builds",
                "scandal!",
            },   
            --getting killed by magnet
            special_lose_unik_magnet={
                "Seems like you lack",
                "balls of steel!",
            }, 
            special_lose_unik_magnet_legendary={
                "Maybe try holding",
                "onto a vacuum!",
            }, 
            special_lose_unik_vessel_legendary={
                "The panopicon would",
                "help with this...",
            },
            special_lose_unik_nuke_legendary={
                "Maybe don't score above",
                "^1.4 requirements...",
            },
            special_lose_unik_tornado_legendary={
                "Maybe not having too",
                "much cards could help?",
            },
            special_lose_unik_sword_legendary={
                "Huh, your weapon",
                "wasn't sharp enough.",
            },
            special_lose_unik_pentagram_legendary1={
                "Some monsters",
                "can't be killed...",
            },
            special_lose_unik_pentagram_legendary2={
                "You should've invested",
                "in a Gellar Field",
            },
            --getting killed by video poker
            special_lose_unik_video_poker={
                "Maybe try playing the",
                "actual Video Poker game!",
            }, 
            special_lose_bigger_blind={
                "It does nothing and",
                "you just died. Wow.",
            },
            special_lose_unik_artisan_builds_epic={
                "Wow, given that Noah Katz",
                "is now an international criminal", --not really, just saying that as part of the blind, but yeah, he is still shitty
                "you should've armed yourself here...",
            },
            special_lose_unik_epic_collapse={
                "Hmm, maybe that other",
                "Epic Blind could've",
                "helped out here...",
                "Oh wait, it no longer exists!",
            },
            special_lose_unik_epic_box={
                "Have you've forgotten",
                "about me?",
            },
            special_lose_unik_cookie={
                "Don't get addicted",
                "to Cookie Clicker!",
            },
            special_lose_unik_epic_cookie={
                "What? Are you a fucking",
                "liar like Gingerbrave?",
                "Don't be like him.",
            },
            special_lose_unik_legendary_crown={
                "Over 322 people have died",
                "on this summit.",
                "You're now one of them.",
            },
            special_lose_unik_epic_xenomorph={
                "Game over man!",
                "Game Over!",
            },
            special_lose_unik_epic_darth_vader={
                "He isn't the most feared",
                "Sith lord for nothing...",
            },
            special_lose_unik_epic_shackle={
                "Better fill up your",
                "Joker slots!",
            },
            special_lose_unik_jaundice_jack={
                "YOU JACKSHIT!",
            },
            special_lose_unik_seance={
                "You are unworthy for",
                "the ritual...",
            },
            special_lose_torture_chamber={
                "Good luck in your eternal",
                "stay at a CIA Black Site!",
            },
            special_lose_unik_fuzzy={
                "Touch Fuzzy,",
                "GET DIZZY!",
            },
            special_lose_unik_half={
                "Too late to beg",
                "for me now!",
            },
            special_lose_unik_darkness={
                "P L A Y",
                "W I T H",
                "M E",
                "A S S H O L E",
            },
            special_lose_unik_bloon={
                "You're leaking!",
                "Oh wait, you've",
                "already popped."
            },
            special_lose_unik_positive={
                "{C:red}YOU HAVE EXPRESSED UNHAPPINESS.",
                "{C:red}UNHAPPINESS IS TREASON.",
                "{C:red}SENTENCE: {X:unik_void_color,C:unik_eye_searing_red,s:2}EXECUTION!"
            },
            special_lose_salmon_steps={
                "This seems familar...",
                "Too bad you fell",
                "down the stairs!"
            },
            special_lose_xchips_hater={
                "XCHIPS. IS.",
                "NOT. VANILLA!!!!!",
            },
            special_lose_magician={
                "AFRAID OF ME",
                "YOU LITTLE SHIT?!",
            },
            special_lose_eternal_egg={
                "I'M USEFUL",
                "WITH TEMPERANCE AND",
                "SWASHBUCKLER!!!!!!!!",
            },
            special_lose_hate_ball = {
                "I H8 YOU!",
                "YOU H8 ME!",
                "WE ALL GIVE YOU",
                "A BIG FUCK YOU!",
            },
            special_lose_runner = {
                "You no play straight,",
                "YOU NO LIVE!"
            },
            special_lose_flowerpot = {
                "YOU ARE AN IDIOT!",
                "HAHAHAHAHAHAHAHAHAHAAHA",
                "HAAAAAAAAAAA!!!!!!",
            },
            special_lose_gaben = {
                "HALF LIFE 3 WILL",
                "NEVER HAPPEN!",
                "BLAME GABE FOR THIS!"
            },

            ---- BLINDSIDE QUIPS ----
            unik_blindside_unik_lose1 = {
                "{f:unik_five_by_five}Sorry about that..."
            },
            unik_blindside_unik_lose2 = {
                "{f:unik_five_by_five}Maybe you can appreciate",
                "{f:unik_five_by_five}my dress a bit better",
                "{f:unik_five_by_five}next time..."
            },
            unik_blindside_unik_lose3 = {
                "{f:unik_five_by_five}I did make overshoot after all...",
                "{f:unik_five_by_five}And you've shouldn't have",
                "{f:unik_five_by_five}overshot so much..."
            },
            unik_blindside_lily_lose = {
                "Oh... God..."
            },
            unik_blindside_new_lily_lose = {
                "Don't you mess",
                "around me!",
            },
            unik_blindside_railroad_crossing_lose = {
                "PERSON FOUND DEAD",
                "AFTER ATTEMPTING TO",
                "CROSS ACTIVE CROSSING",
            },
            unik_blindside_no_standing_zone_lose = {
                "PARKING VIOLATION:",
                "VEHICLE IS PRESENT",
                "BEYOND ALLOWED TIME",
            },
            unik_blindside_goob_lose = {
                "Oopsie! Did I hug",
                "you too much?"
            },
            unik_blindside_riif_roof_lose = {
                "Looks like your roof",
                "needs a fix!",
                "Call 1300 36 70 70 to ",
                "fix your roof today!"
            },
            unik_blindside_dandy_lose = {
                "Why didn't you give me",
                "the tapes?..."
            },
            unik_blindside_oxy_lose = {
                "i do have my saw you know?",
                "you shoulve known that..."
            },
            unik_blindside_cursed_lose1 = {
                "How the fuck did you",
                "lose to them?",
                "They were supposed to",
                "help you out!"
            },
            unik_blindside_cursed_lose2 = {
                "I could've sworn our",
                "undercover Joker agents",
                "have measures against this..."
            },
            unik_blindside_cursed_lose3 = {
                "I guess these Jokers are",
                "more or less turncoats",
                "and it appears you went",
                "on their bad side...",
            },
            unik_blindside_cursed_lose4 = {
                "I think our contracts with",
                "these Jokers may or may",
                "not have taken your demise",
                "by them in account..."
            },
            unik_blindside_fat_joker_lose = {
                "FUCK YOU SHITFACED N00B!",
                "GO DIE IN A FUCKING HOLE!",
            },
            unik_blindside_d16_lose = {
                "*Angry metallic noises*"
            },
            unik_blindside_tax_haven_lose = {
                "Seems like you lack enough",
                "money to benefit...",
            },
            unik_blindside_catto_boi_lose = {
                "Don't you mess with me",
                "and Big Boi again!"
            },
            unik_blindside_chelsea_lose = {
                "Go away! You hurt me!",
                "*Sob*"
            },
            unik_blindside_maya_lose = {
                "Don't you fucking hurt",
                "my family again."
            },
            unik_blindside_yokana_lose = {
                "Please stop!",
                "Leave us alone!",
            },
            unik_blindside_fiendish_joker_lose = {
                "WHAT'S THE MATTER?",
                "SHORT ON CASH????!!!"
            },
            unik_blindside_circus_lose = {
                "You're not invited to",
                "the Circus!"
            },
            unik_blindside_swabbie_lose = {
                "Short on cash?",
                "NYEHEHEHEHEEHEHEHEH!!!"
            },
            unik_blindside_megatron_lose={
                "YOU SIDED WITH SENTINEL!",
                "NOW DIE, MOTHERFUCKER!!!!",
            },
            unik_blindside_whitenight_lose = {
                "Thou shall seek",
                "repetance after thath blasphemy."
            },
            unik_blindside_jimbotron_9000 = {
                "TERMINATE.",
                "TERMINATE.",
                "TERMINATE!"
            },
            unik_blindside_moonlight_lose1 ={
                "I'm sorry it had to come",
                "to this..."
            },
            unik_blindside_moonlight_lose2 = {
                "Please do not lay waste",
                "the stars again."
            },
            unik_blindside_niko_lose1 = {
                "Sorry... I dont",
                "feel OK being with you..."
            },
            unik_blindside_niko_lose2 = {
                "Sorry..."
            },
            unik_blindside_niko_lose3 = {
                "I do have someone looking",
                "out for me...",
                "You're definitely not them..."
            },
            unik_blindside_white_lily_lose1 = {
                "Feels intoxicating for",
                "you, quite a shame...",
            },
            unik_blindside_white_lily_lose2 = {
                "As Faerie Queen, you shall",
                "not disturb the kingdom again."
            },
            unik_blindside_white_lily_lose3 = {
                "I have made my mistakes before...",
                "I hope you learn too..."
            },
            unik_blindside_sundae_lose1 = {
                "Sorry, but you're banned",
                "from Sugarland after what",
                "you did!"
            },
            unik_blindside_sundae_lose2 = {
                "You're no fun..."
            },
            unik_blindside_formidi_lose = {
                "Tu vitam tuam",
                "habe in inferno.",
            },
            unik_blindside_exponentia_lose = {
                "{X:unik_void_color,C:unik_eye_searing_red,s:2}UNLIMITED{} {X:unik_void_color,C:unik_eye_searing_red,s:2}POWAARRRRRR!!!!!!!",
                "{X:unik_void_color,C:unik_eye_searing_red,s:2}UNLIMITED{} {X:unik_void_color,C:unik_eye_searing_red,s:2}POWWWWAAAAAAAAARRRRRRRRR!!!!!!!!!!!"
            },
            unik_blindside_facile_lose = {
                "Qui plura quam necesse",
                "est cupiunt, poenam dabunt."
            },
            unik_blindside_redeo_lose = {
                "Qui festinant",
                "poenam dabunt."
            },
            unik_blindside_effarcire_lose = {
                "Cum te accommodare",
                "non possis, in",
                "aeternum manes vinctus."
            },


            --finity quips:
            lq_legendary_crown_1={
                "Why did you",
                "try to climb?...",
            },
            lq_legendary_crown_2={
                "I cannot make it...",
                "Why did you go still?..."
            },
            lq_legendary_crown_3={
                "I was so foolish",
                "trying to climb",
                "that mountain...",
            },
            lq_legendary_crown_4={
                "Don't make the same",
                "mistake as I did...",
            },
            lq_eternal_egg_1={
                "WHAT'S THE MATTER?",
                "AFRAID OF THE ETERNAL EGG??!!"
            },
            lq_eternal_egg_2={
                "IF ONLY YOU HAD",
                "SWASHBUCKLER..."
            },
            lq_eternal_egg_3={
                "TOO SCARED TO LOSE YOUR",
                "JOKER SLOTS, COWARD?",
            },
            lq_eternal_egg_4={
                "EGGCELLENT. YOUR CORPSE",
                "WILL MAKE A GOOD TROPHY."
            },
        },
        ranks={},
        suits_plural={
            unik_Noughts = "Noughts",
            unik_Crosses = "Crosses",
        },
        suits_singular={
            unik_Noughts = "Nought",
            unik_Crosses = "Cross",
        },
        tutorial={},
        v_dictionary={
            a_eblindsize = "^#1# Blind Size",
            a_EEmult = "^^#1# Mult",
            a_EEchips = "^^#1# Chips",
            a_hyper_three_chips = "^^^#1# Chips",
            a_hyper_three_mult = "^^^#1# Mult",
            a_hyper_four_mult = "^^^^#1# Mult",
            a_hyper_five_mult = "^^^^^#1# Mult",
            a_hyper_hyper_mult = "#1##2# Mult",
            a_Xlog_mult = "Mult Xlog_#1#(Mult)",
            a_Xlog_chips = "Chips Xlog_#1#(Chips)",
            a_eq_mult = "=#1# Mult",
            a_eq_chips = "=#1# Chips",
            a_factorial_mult = "!Mult",
            a_unik_hands_1="#1# hands",
            a_unik_discards_1="#1# discards",
            a_unik_reed_construct="ranks #1# or #2#",
            a_unik_celestial_triggers = "#1# Triggers",
            a_unik_discards = "+#1# Discards",
            --Cryptlib borrowing
         --   a_xchips = { "X#1# Chips" },
			a_powmult = "^#1# Mult",
			a_powchips = "^#1# Chips",
			a_powmultchips = "^#1# Mult+Chips",
			a_round = "+#1# Round",
		--	a_xchips_minus = { "-X#1# Chips" },
			a_powmult_minus = "-^#1# Mult",
            a_retriggers = "#1# Retriggers",
			a_powchips_minus = "-^#1# Chips",
			a_powmultchips_minus = "-^#1# Mult+Chips",
			a_round_minus = "-#1# Round",
			a_tag_minus = "-#1# Tag",
			a_tags_minus = "-#1# Tags",
			a_tag = "+#1# Tag",
			a_tags = "+#1# Tags",
            poppy_hand = "Score reduced by X#1# if exceeding #2#",
        },
        v_text={			
            ch_c_unik_mult_set_to_one = { "{C:mult}Mult{} is added to {C:chips}Chips{} and {C:attention}set{} to {C:red}<=1{}" },
            ch_c_unik_chips_set_to_one = { "{C:chips}Chips{} are added to {C:mult}Mult{} and {C:attention}set{} to {C:red}<=1{}" },
            ch_c_unik_common_only = {"Only {C:Blue}Common{} Jokers can spawn"},
            ch_c_cry_big_showdown = {"{C:attention}Showdown{} Blinds can appear in {C:attention}any{} Ante"},
            --DO YOU WANT TO SUFFER?
            ch_c_unik_obsidian_showdown = {"{C:attention}Final{} blind is always the {C:red}Obsidian Orb{}"},
            --ITS ALL HELL FROM HERE
            ch_c_unik_obsidian_swarm = {"{C:attention}Final{} blind of {C:attention}each ante{} is always the {C:red}Obsidian Orb{}"},
            ch_c_unik_ante_12_victory = {"Must beat Ante {C:attention}10{} to win"},
            ch_c_unik_ante_13_victory = {"Must beat Ante {C:attention}13{} to win"},
            ch_c_unik_vermillion_pandemic = {"One {C:attention}random{} Joker {C:red}replaced{} after every hand"},
            ch_c_unik_all_video_poker = {"All Boss Blinds are {X:unik_eye_searing_blue,C:money}Video {X:unik_eye_searing_blue,C:money}Poker{}"},
            ch_c_cry_rush_hour_ii = {"All Blinds are {C:attention}Boss Blinds"},
            ch_c_unik_no_skipping = {"Skipping Blinds are {C:red}banned"},
            ch_c_unik_purple_scaling = {"Required score {C:attention}scales{} fast as {C:purple}Purple Stake{}"},
            ch_c_unik_single_select_limit = {"{C:red}1{} Card {C:attention}Selection Limit"},
            ch_c_unik_the_darkness_spreads1 = {"Leftmost Joker become {C:unik_shitty_edition}Corrupted{} on Blind Select"},
            ch_c_unik_the_darkness_spreads2 = {"1 Random Card in Hand becomes {C:unik_shitty_edition}Corrupted{} on play"},
            ch_c_unik_the_darkness_spreads3 = {"Adjacent Jokers to {C:unik_shitty_edition}Corrupted{} Jokers become {C:unik_shitty_edition}Corrupted{} on Blind Select"},
            ch_c_unik_the_darkness_spreads4 = {"All Editions are {C:unik_shitty_edition}Corrupted"},
            ch_c_unik_protect_pibby = {"If {C:attention}Pibby{} is {C:unik_shitty_edition}Corrupted{} or destroyed, {X:unik_void_Color, C:unik_eye_searing_red}Die"},
            ch_c_unik_all_cookie = {"All Boss Blinds are {C:attention}The Cookie{} and {X:unik_void_color,C:red}Pimeydenkeksi"},
            ch_c_unik_overshoot_15 = {"Minimum {C:red}Overshoot{} is {X:unik_void_color,C:red}15"},
            ch_c_unik_legendary_at_any_time = {"{C:red}Epic Blinds{} can spawn {X:unik_void_color,C:red}anytime"},
            ch_c_cry_no_vouchers = { "{C:attention}Vouchers{} no longer appear in the shop" },
            ch_c_unik_all_triggering = {"All {C:attention}Playing Cards{} are {C:red}Triggering"},
            ch_c_unik_decay_on_play = {"All played cards become {C:unik_perishable}Decaying"},
            ch_c_mult_dollar_cap={
                "{C:red}Mult{} cannot exceed the current {C:money}$",
            },
            ch_c_unik_no_arcana = {"{C:tarot}Arcana cards{} no longer spawn in the shop"},
            ch_c_unik_super_magic_trick = {"{C:attention}Playing Card{} shop spawn rate increased by {C:red}5X"}
        },
    },
}