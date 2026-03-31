-- Data/StatsData.lua
-- Enchants, Gems, Consumables, and Spec database for Midnight S1
-- (sourced from MidnightCheatSheet).
-- Exports: AthStats.StatsData.enchants / .gems / .consumables / .specs

local A = AthStats
A.StatsData = A.StatsData or {}
local SD = A.StatsData

----------------------------------------------------------------------
-- RAW DATABASES
----------------------------------------------------------------------

local EnchantDB = {
    -- Weapons
    { id = 244031, key = "ArcMastery",   slot = "Weapon",   name = "Arcane Mastery" },
    { id = 243973, key = "BerserkRage",  slot = "Weapon",   name = "Berserker's Rage" },
    { id = 244029, key = "AcuityRen",    slot = "Weapon",   name = "Acuity of the Ren'dorei" },
    { id = 243971, key = "JanalaiPrec",  slot = "Weapon",   name = "Janalai's Precision" },
    -- Rings
    { id = 244015, key = "SilvermoonAla", slot = "Ring",    name = "Silvermoon's Alacrity" },
    { id = 243959, key = "ZuljinMast",    slot = "Ring",    name = "Zul'jin's Mastery" },
    { id = 243987, key = "NatureFury",    slot = "Ring",    name = "Nature's Fury" },
    { id = 243957, key = "EyesEagle",     slot = "Ring",    name = "Eyes of the Eagle" },
    -- Chest
    { id = 243977, key = "MarkWorld",    slot = "Chest",    name = "Mark of the Worldsoul" },
    { id = 243947, key = "MarkNalo",     slot = "Chest",    name = "Mark of Nalorakk" },
    { id = 244003, key = "MarkMagister", slot = "Chest",    name = "Mark of the Magister" },
    -- Helm
    { id = 244007, key = "RuneAvoid",    slot = "Helm",     name = "Empowered Rune of Avoidance" },
    { id = 243981, key = "BlessSpeed",   slot = "Helm",     name = "Empowered Blessing of Speed" },
    { id = 243951, key = "HexLeech",     slot = "Helm",     name = "Empowered Hex of Leech" },
    -- Shoulder
    { id = 243961, key = "FlightEagle",  slot = "Shoulder", name = "Flight of the Eagle" },
    { id = 243991, key = "AmirGrace",    slot = "Shoulder", name = "Amirdrassil's Grace" },
    { id = 243963, key = "AkilSwift",    slot = "Shoulder", name = "Akil'zon's Swiftness" },
    { id = 244021, key = "SilverMend",   slot = "Shoulder", name = "Silvermoon's Mending" },
    -- Boots
    { id = 243953, key = "LynxDex",      slot = "Boots",    name = "Lynx's Dexterity" },
    { id = 244009, key = "FarHunt",      slot = "Boots",    name = "Farseer's Hunt" },
    { id = 243983, key = "ShalRoots",    slot = "Boots",    name = "Shal'dorei's Roots" },
    -- Legs
    { id = 244641, key = "ForestKit",    slot = "Legs",     name = "Forest Hunter's Armor Kit" },
    { id = 240133, key = "SunfireThread", slot = "Legs",    name = "Sunfire Thread" },
    { id = 240155, key = "ArcThread",    slot = "Legs",     name = "Arcane Thread" },
    { id = 244643, key = "BloodKit",     slot = "Legs",     name = "Blood Knight's Armor Kit" },
    -- Runeforges (DK only, spell-based)
    { spellID = 53344,  key = "RuneFallenCrusader", slot = "Weapon", name = "Rune of the Fallen Crusader" },
    { spellID = 53343,  key = "RuneRazorice",       slot = "Weapon", name = "Rune of Razorice" },
    { spellID = 326805, key = "RuneSanguination",    slot = "Weapon", name = "Rune of Sanguination" },
    { spellID = 62158,  key = "RuneStoneskin",       slot = "Weapon", name = "Rune of the Stoneskin Gargoyle" },
    { spellID = 327082, key = "RuneApocalypse",      slot = "Weapon", name = "Rune of the Apocalypse" },
}

local GemDB = {
    -- Epic (1 per character)
    { id = 240967, key = "Powerful",       quality = "Epic", name = "Powerful Eversong Diamond" },
    { id = 240983, key = "Indecipherable", quality = "Epic", name = "Indecipherable Eversong Diamond" },
    { id = 240969, key = "TelluricCrit",   quality = "Epic", name = "Telluric Eversong Diamond" },
    -- Rare (all other sockets)
    { id = 240892, key = "MastPeridot",    quality = "Rare", name = "Flawless Masterful Peridot" },
    { id = 240900, key = "QuickAmethyst", quality = "Rare",  name = "Flawless Quick Amethyst" },
    { id = 240898, key = "DeadlyAmethyst", quality = "Rare", name = "Flawless Deadly Amethyst" },
    { id = 240890, key = "DeadlyPeridot",  quality = "Rare", name = "Flawless Deadly Peridot" },
    { id = 240908, key = "MastGarnet",     quality = "Rare", name = "Flawless Masterful Garnet" },
    { id = 240914, key = "DeadlyLapis",    quality = "Rare", name = "Flawless Deadly Lapis" },
    { id = 240906, key = "QuickGarnet",    quality = "Rare", name = "Flawless Quick Garnet" },
    { id = 240918, key = "MastLapis",      quality = "Rare", name = "Flawless Masterful Lapis" },
    { id = 240916, key = "QuickLapis",     quality = "Rare", name = "Flawless Quick Lapis" },
    { id = 240894, key = "VersPeridot",    quality = "Rare", name = "Flawless Versatile Peridot" },
    { id = 240910, key = "VersGarnet",     quality = "Rare", name = "Flawless Versatile Garnet" },
}

local ConsumDB = {
    -- Flasks
    { id = 241326, key = "FlaskSun",      cat = "Flask",   name = "Flask of the Shattered Sun" },
    { id = 241322, key = "FlaskMag",      cat = "Flask",   name = "Flask of the Magisters" },
    { id = 241324, key = "FlaskBK",       cat = "Flask",   name = "Flask of the Blood Knights" },
    { id = 245933, key = "FlaskMagFlee",  cat = "Flask",   name = "Fleeting Flask of the Magisters" },
    { id = 241320, key = "FlaskResist",   cat = "Flask",   name = "Flask of the Resistance" },
    -- Food
    { id = 242272, key = "FoodQuel",      cat = "Food",    name = "Quel'dorei Medley" },
    { id = 255845, key = "FoodParade",    cat = "Food",    name = "Silvermoon Parade" },
    { id = 242747, key = "FoodRoast",     cat = "Food",    name = "Hearty Royal Roast" },
    { id = 255848, key = "FoodFrenzy",    cat = "Food",    name = "Flora Frenzy" },
    { id = 266996, key = "FoodHaranCel",  cat = "Food",    name = "Hearty Harandar Celebration" },
    { id = 242273, key = "FoodBloom",     cat = "Food",    name = "Silvermoon Bloom" },
    { id = 242275, key = "FoodRoyal",     cat = "Food",    name = "Royal Quel'dorei Feast" },
    { id = 242277, key = "FoodCalamari",  cat = "Food",    name = "Eversong Calamari" },
    { id = 242274, key = "FoodChamp",     cat = "Food",    name = "Champion's Bento" },
    { id = 255847, key = "FoodImpRoast",  cat = "Food",    name = "Imperial Roast" },
    { id = 267000, key = "FoodHeartyFlora",  cat = "Food", name = "Hearty Flora Feast" },
    { id = 266985, key = "FoodHeartyParade", cat = "Food", name = "Hearty Silvermoon Parade" },
    -- Potions
    { id = 241288, key = "PotReck",       cat = "Potion",  name = "Potion of Recklessness" },
    { id = 241308, key = "PotLight",      cat = "Potion",  name = "Light's Potential" },
    { id = 241292, key = "PotRampant",    cat = "Potion",  name = "Draught of Rampant Abandon" },
    -- Healing / Mana
    { id = 241304, key = "HealHP",        cat = "Healing", name = "Silvermoon Health Potion" },
    { id = 241300, key = "HealMana",      cat = "Mana",    name = "Lightfused Mana Potion" },
    -- Rune
    { id = 259085, key = "AugRune",       cat = "Rune",    name = "Void-Touched Augment Rune" },
    -- Weapon oil
    { id = 243734, key = "OilPhoenix",    cat = "Oil",     name = "Thalassian Phoenix Oil" },
}

----------------------------------------------------------------------
-- KEY -> RECORD LOOKUPS
----------------------------------------------------------------------

local EnchantByKey = {}
for _, e in ipairs(EnchantDB) do EnchantByKey[e.key] = e end

local GemByKey = {}
for _, g in ipairs(GemDB) do GemByKey[g.key] = g end

local ConsumByKey = {}
for _, c in ipairs(ConsumDB) do ConsumByKey[c.key] = c end

----------------------------------------------------------------------
-- ID-KEYED LOOKUP TABLES (used by renderers to resolve names/quality)
----------------------------------------------------------------------

SD.enchants = {}
for _, e in ipairs(EnchantDB) do
    local key = e.id or e.spellID
    if key then SD.enchants[key] = e end
end

SD.gems = {}
for _, g in ipairs(GemDB) do SD.gems[g.id] = g end

SD.consumables = {}
for _, c in ipairs(ConsumDB) do SD.consumables[c.id] = c end

----------------------------------------------------------------------
-- RAW SPEC DATA  (hero-tree stat priorities + gear recommendations)
----------------------------------------------------------------------

local SpecDB = {}
local function Spec(stats, enchants, rings, gems, consum, statNotes)
    return { stats=stats, enchants=enchants, rings=rings, gems=gems, consum=consum, statNotes=statNotes }
end

-- DEATH KNIGHT
SpecDB["DEATHKNIGHT_BLOOD"] = Spec(
    { ["Deathbringer"] = {"Crit","Mastery","Vers","Haste"},
      ["San'layn"]     = {"Haste","Mastery","Crit","Vers"} },
    { runeforge={
        {key="RuneSanguination", label="San'layn / Deathbringer ST"},
        {key="RuneFallenCrusader", label="Deathbringer AoE"},
      }, chest="MarkWorld", helm="BlessSpeed", shoulder="AkilSwift", boots="FarHunt", legs="ForestKit" },
    {"NatureFury"},
    { epic="Indecipherable", rare={"QuickGarnet","MastGarnet"} },
    { Flask="FlaskBK", Food="FoodBloom", Potion="PotReck", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Blood Shield",
      general = "Stat priorities are generic; exact values change based on your gear, so sim your character for optimal stats.",
      Crit = "Provides offensive bonuses and grants a 1:1 conversion to parry rating through Riposte. It offers significant defensive value in M+, where most damage is parryable.",
      Haste = "Provides a 1.1% increase in rune generation per percent of haste through Bone Shield, plus minor GCD improvements. The value of self-healing depends on Death Strike timing.",
      Mastery = "Creates an absorb shield from Death Strike healing, capped at 50% of your maximum health. Its defensive value peaks quickly and has effectively zero value beyond that cap.",
      Vers = "Reduces damage taken, increases self-healing, and provides a small damage boost. It is the most globally-applicable stat, but also the most expensive in terms of item value per point.",
    })
SpecDB["DEATHKNIGHT_FROST"] = Spec(
    { ["Deathbringer"]            = {"Crit","Mastery","Haste","Vers"},
      ["Rider of the Apocalypse"] = {"Crit","Mastery","Haste","Vers"} },
    { runeforge={
        {key="RuneRazorice", label="Shattering Blade MH"},
        {key="RuneFallenCrusader", label="All builds OH / 2H"},
        {key="RuneStoneskin", label="Non-Shattering Blade MH"},
      }, chest="MarkWorld", helm="BlessSpeed", shoulder="AkilSwift", boots="FarHunt", legs="ForestKit" },
    {"EyesEagle"},
    { epic="Indecipherable", rare={"MastGarnet","DeadlyAmethyst","DeadlyPeridot","DeadlyLapis"} },
    { Flask="FlaskSun", Food="FoodRoyal", Potion="PotLight", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Frozen Heart",
      general = "Stat priorities are generic; exact values change based on your gear, so sim your character for optimal stats.",
      Crit = "Increases critical damage chance and directly boosts how often Killing Machine procs. It also enhances the proc rate for Icy Death Torrent and extends Pillar of Frost through The Long Winter talent.",
      Haste = "Increases rune regeneration rate, decreases the Global Cooldown, and speeds up auto-attacks. GCD reductions match rune regeneration increases, and haste works with Critical Strike to boost proc chances through more frequent attacks.",
      Mastery = "Increases frost damage at a favorable 2% frost damage per 1% mastery rating. Most valuable for AoE since all multi-target abilities deal frost damage. Does not affect trinket damage.",
      Vers = "Increases damage and healing output while reducing incoming damage taken.",
    })
SpecDB["DEATHKNIGHT_UNHOLY"] = Spec(
    { ["Rider of the Apocalypse"] = {"Mastery","Crit","Haste","Vers"},
      ["San'layn"]                = {"Mastery","Crit","Haste","Vers"} },
    { runeforge={
        {key="RuneApocalypse", label="All builds"},
      }, chest="MarkWorld", helm="BlessSpeed", shoulder="FlightEagle", boots="FarHunt", legs="ForestKit" },
    {"ZuljinMast"},
    { epic="Indecipherable", rare={"MastGarnet","DeadlyAmethyst"} },
    { Flask="FlaskSun", Food="FoodParade", Potion="PotReck", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Dreadblade",
      general = "Stat priorities are generic; exact values vary based on individual gear, so sim your character for optimal stats.",
      Crit = "Chance for extra effectiveness on attacks and heals, dealing double damage or healing.",
      Haste = "Increases attack speed and spell casting speed. This also applies to pets.",
      Mastery = "Increases the damage of your Minions and Shadow damage abilities, and increases critical strike damage of your Minions and Diseases.",
      Vers = "Increases damage and healing, and reduces damage taken.",
    })

-- DEMON HUNTER
SpecDB["DEMONHUNTER_HAVOC"] = Spec(
    { ["Aldrachi Reaver"] = {"Crit","Mastery","Haste","Vers"},
      ["Fel-Scarred"]     = {"Crit","Mastery","Haste","Vers"} },
    { wep={"AcuityRen","JanalaiPrec","ArcMastery"}, chest="MarkWorld", helm="RuneAvoid", shoulder="AmirGrace", boots="LynxDex", legs="ForestKit" },
    {"EyesEagle"},
    { epic="Indecipherable", rare={"MastGarnet"} },
    { Flask="FlaskSun", Food="FoodRoyal", Potion="PotReck", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Demonic Presence",
      general = "Stat priorities are generic; exact values change based on your gear, so sim your character for optimal stats.",
      Crit = "Particularly strong for Havoc due to scaling with the Know Your Enemy talent, which increases critical strike damage based on critical strike chance.",
      Haste = "Increases attack speed, reduces your Global Cooldown, and reduces the cooldown of most rotational abilities.",
      Mastery = "Increases your Chaos damage dealt and provides movement speed when talented into Pursuit.",
      Vers = "Increases damage and healing, while also reducing damage taken.",
    })
SpecDB["DEMONHUNTER_VENGEANCE"] = Spec(
    { ["Aldrachi Reaver"] = {"Haste","Crit","Vers","Mastery"},
      ["Annihilator"]     = {"Haste","Crit","Vers","Mastery"} },
    { wep={"AcuityRen","BerserkRage","JanalaiPrec","ArcMastery"}, chest="MarkWorld", helm="BlessSpeed", shoulder="AkilSwift", boots="FarHunt", legs="ForestKit" },
    {"EyesEagle","SilvermoonAla"},
    { epic="Indecipherable", rare={"DeadlyPeridot"} },
    { Flask="FlaskBK", Food="FoodBloom", Potion="PotLight", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Fel Blood",
      general = "Stat priorities are generic; exact values change based on your gear, so sim your character for optimal stats.",
      Crit = "Increases your chance to critically hit, doubling both damage and healing. Critical Strike rating is also converted to Parry rating, increasing your chance to avoid melee hits.",
      Haste = "Increases the proc rate of nearly everything in the game. It also reduces the cooldown of Immolation Aura, the recharge rate of Fracture and Demon Spikes, and reduces your global cooldown.",
      Mastery = "Increases your Attack Power, as well as the amount of Agility converted to armor during Demon Spikes. Since half of the value applies at all times and half during Demon Spikes, it is a fairly mediocre stat.",
      Vers = "Provides a general increase to damage and healing done, as well as reducing damage taken. It works against all forms of damage, so it is the most effective general purpose stat for damage reduction.",
    })
SpecDB["DEMONHUNTER_DEVOURER"] = Spec(
    { ["Void Reaper"]    = {"Mastery","Haste","Crit","Vers"},
      ["Abyssal Hunger"] = {"Mastery","Haste","Vers","Crit"} },
    { wep={"ArcMastery","BerserkRage"}, chest="MarkWorld", helm="RuneAvoid", shoulder="AmirGrace", boots="LynxDex", legs="SunfireThread" },
    {"ZuljinMast","ZuljinMast"},
    { epic="Indecipherable", rare={"MastPeridot"} },
    { Flask="FlaskMag", Food="FoodChamp", Potion="PotReck", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Demonic Presence",
      general = "Stat priorities are generic; exact values change based on your gear, so sim your character for optimal stats.",
      Crit = "Increases your chance to critically hit, doubling damage and healing.",
      Haste = "Increases attack speed, reduces your Global Cooldown, and reduces the cooldown of rotational abilities.",
      Mastery = "Increases your Chaos damage dealt and provides movement speed when talented into Pursuit.",
      Vers = "Increases damage and healing, while also reducing damage taken.",
    })

-- DRUID
SpecDB["DRUID_BALANCE"] = Spec(
    { ["Keeper of the Grove"] = {"Mastery","Haste","Crit","Vers"},
      ["Elune's Chosen"]      = {"Mastery","Haste","Crit","Vers"} },
    { wep={"AcuityRen"}, chest="MarkWorld", helm="RuneAvoid", shoulder="AmirGrace", boots="LynxDex", legs="SunfireThread" },
    {"ZuljinMast"},
    { epic="Indecipherable", rare={"QuickAmethyst","MastGarnet","MastPeridot","MastLapis"} },
    { Flask="FlaskMag", Food="FoodBloom", Potion="PotLight", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Astral Invocation",
      general = "Stat priorities are generic; exact values change based on your gear, so sim your character for optimal stats.",
      Crit = "Chance for attacks and heals to deal double damage.",
      Haste = "Increases attack speed, reduces your Global Cooldown, and increases number of DOT ticks.",
      Mastery = "Increases your Nature and Arcane damage through the Astral Invocation effect.",
      Vers = "Increases damage and healing, while also reducing damage taken.",
    })
SpecDB["DRUID_FERAL"] = Spec(
    { ["Druid of the Claw"] = {"Mastery","Haste","Crit","Vers"},
      ["Wildstalker"]       = {"Mastery","Crit","Haste","Vers"} },
    { wep={"AcuityRen"}, chest="MarkWorld", helm="RuneAvoid", shoulder="AmirGrace", boots="LynxDex", legs="ForestKit" },
    {"ZuljinMast"},
    { epic="Powerful", rare={"QuickAmethyst","MastGarnet","MastLapis"} },
    { Flask="FlaskSun", Food="FoodRoyal", Potion="PotRampant", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Razor Claws",
      general = "Stat priorities are generic; exact values change based on your gear, so sim your character for optimal stats.",
      Crit = "For Feral specifically, Primal Fury causes generators to produce double combo points on crits, while Chomp deals 3x damage instead of double on critical strikes.",
      Haste = "Increases attack speed, energy generation, and the tick rate of your damage over time effects.",
      Mastery = "Increases the damage done by your Cat Form bleed and other periodic abilities and finishing moves.",
      Vers = "Increases damage and healing, while also reducing damage taken.",
    })
SpecDB["DRUID_GUARDIAN"] = Spec(
    { ["Druid of the Claw"] = {"Haste","Vers","Crit","Mastery"},
      ["Elune's Chosen"]    = {"Haste","Vers","Crit","Mastery"} },
    { wep={"BerserkRage"}, chest="MarkWorld", helm="BlessSpeed", shoulder="AkilSwift", boots="FarHunt", legs="ForestKit" },
    {"SilvermoonAla"},
    { epic="Indecipherable", rare={"VersPeridot"} },
    { Flask="FlaskBK", Food="FoodParade", Potion="PotRampant", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Nature's Guardian",
      general = "Stat priorities are generic; simming is recommended for offensive info but do not use sims for defensive recommendations.",
      Crit = "Grants dodge and causes damage and healing to critically strike for double effect. Guardian has no notable interactions with this stat, as most abilities can crit except Frenzied Regeneration and mastery healing.",
      Haste = "Increases melee attack speed, decreases GCD, reduces cooldowns on Mangle, Thrash, and Frenzied Regeneration, and increases tick rates for Thrash bleeds and Moonfire DoT. Also increases rage generation from melee swings.",
      Mastery = "Increases maximum health and healing received, plus attack power. A strong defensive stat that also functions as a decent offensive stat due to ability damage scaling.",
      Vers = "Increases damage, healing, and absorption effects while reducing damage taken. Your strongest overall secondary stat since it benefits all aspects of the kit.",
    })
SpecDB["DRUID_RESTORATION"] = Spec(
    { ["Keeper of the Grove"] = {"Haste","Mastery","Vers","Crit"},
      ["Wildstalker"]         = {"Haste","Mastery","Vers","Crit"} },
    { wep={"AcuityRen"}, chest="MarkWorld", helm="HexLeech", shoulder="SilverMend", boots="ShalRoots", legs="ArcThread" },
    {"SilvermoonAla"},
    { epic="Indecipherable", rare={"QuickAmethyst","MastPeridot"} },
    { Flask="FlaskBK", Food="FoodRoyal", Potion="PotReck", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix", Mana="HealMana" },
    { mastery = "Mastery: Harmony",
      general = "You are currently safe to follow the same stat priority for both Wildstalker and Keeper of the Grove. Primarily equip the highest item level gear.",
      Crit = "Provides a chance to double the healing done by your spells.",
      Haste = "Decreases the cast time of your spells, adds ticks to your HoTs, and reduces the Global Cooldown. Restoration druids receive 6% multiplicative haste for free that doesn't count toward diminishing returns.",
      Mastery = "Provides additional healing on a target for each HoT you have active on them. It adds healing even when you just have one HoT on the target.",
      Vers = "A flat damage and healing gain, as well as a reduction in damage taken.",
    })

-- EVOKER
SpecDB["EVOKER_DEVASTATION"] = Spec(
    { ["Flameshaper"]   = {"Crit","Haste","Mastery","Vers"},
      ["Scalecommander"] = {"Crit","Haste","Mastery","Vers"} },
    { wep={"AcuityRen"}, chest="MarkWorld", helm="RuneAvoid", shoulder="AmirGrace", boots="LynxDex", legs="SunfireThread" },
    {"NatureFury"},
    { epic="Indecipherable", rare={"QuickGarnet","MastGarnet","DeadlyPeridot","DeadlyAmethyst","DeadlyLapis"} },
    { Flask="FlaskSun", Food="FoodQuel", Potion="PotReck", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Giantkiller",
      general = "Exact stat values will change based on your gear; sim your character for optimal stats.",
      Crit = "Chance for attacks and heals to deal double damage. Spellweaver's Dominance takes this even further.",
      Haste = "Decreases the cast time of your spells (including Empowered spells), adds ticks to DoT effects like Fire Breath, and reduces the Global Cooldown.",
      Mastery = "Increases damage based on target health percentage. At full health the bonus is at maximum value, scaling down to half at 50% health, with a floor at 30% health.",
      Vers = "Increases personal damage and healing, while also reducing damage taken.",
    })
SpecDB["EVOKER_PRESERVATION"] = Spec(
    { ["Flameshaper"]  = {"Mastery","Haste","Crit","Vers"},
      ["Chronowarden"] = {"Mastery","Haste","Crit","Vers"} },
    { wep={"AcuityRen"}, chest="MarkWorld", helm="HexLeech", shoulder="SilverMend", boots="ShalRoots", legs="ArcThread" },
    {"ZuljinMast"},
    { epic="Indecipherable", rare={"QuickAmethyst"} },
    { Flask="FlaskMag", Food="FoodRoyal", Potion="PotReck", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix", Mana="HealMana" },
    { mastery = "Mastery: Life-Binder",
      general = "Stat weights are gear and situation-dependent; use QE Live to optimize your specific scenario.",
      Crit = "Provides a chance to double healing. Crits extend the duration of HoTs like Reversion, but do not increase absorb effects or spells based on health/damage taken.",
      Haste = "Decreases cast times, adds ticks to HoTs, reduces GCD, and lowers cooldowns on specific abilities. Second strongest secondary stat.",
      Mastery = "Increases your healing if your Health percentage is higher than that of your target. This is a pass/fail mechanic where equal or higher health grants full value. Strongest secondary stat.",
      Vers = "Adds damage, healing, and reduces damage taken.",
    })
SpecDB["EVOKER_AUGMENTATION"] = Spec(
    { ["Chronowarden"]  = {"Crit","Haste","Mastery","Vers"},
      ["Scalecommander"] = {"Crit","Haste","Mastery","Vers"} },
    { wep={"AcuityRen"}, chest="MarkWorld", helm="RuneAvoid", shoulder="AmirGrace", boots="LynxDex", legs="SunfireThread" },
    {"NatureFury"},
    { epic="Indecipherable", rare={"QuickGarnet"} },
    { Flask="FlaskSun", Food="FoodHeartyParade", Potion="PotLight", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Timewalker",
      general = "Exact stat values will change based on your gear; sim your character for optimal stats.",
      Crit = "Chance for attacks and heals to deal double damage, as well as chance for spells affected by Sands of Time to provide an additional 50% Ebon Might duration.",
      Haste = "Decreases cast times (including Empowered spells), adds ticks to DoT effects like Fire Breath, and reduces the Global Cooldown.",
      Mastery = "Increases the amount of Versatility granted to nearby allies through Shifting Sands, and extends the base duration of all Augmentation buffs and helpful auras.",
      Vers = "Increases personal damage and healing, while also reducing damage taken. Has minimal impact on buffing allies, making it the weakest secondary stat in group play.",
    })

-- HUNTER
SpecDB["HUNTER_BEAST_MASTERY"] = Spec(
    { ["Pack Leader"] = {"Mastery","Haste","Crit","Vers"},
      ["Dark Ranger"] = {"Mastery","Haste","Crit","Vers"} },
    { wep={"AcuityRen"}, chest="MarkWorld", helm="RuneAvoid", shoulder="AmirGrace", boots="LynxDex", legs="ForestKit" },
    {"ZuljinMast"},
    { epic="Indecipherable", rare={"QuickAmethyst","DeadlyAmethyst","MastPeridot"} },
    { Flask="FlaskMag", Food="FoodQuel", Potion="PotLight", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Master of Beasts",
      general = "Exact stat values will change based on your gear; sim yourself for personalized stat priorities.",
      Crit = "Has special interactions with Piercing Fangs, Serpentine Strikes, and Go for the Throat talents. Pets inherit your critical strike chance.",
      Haste = "Increases passive Focus regeneration, reduces cooldowns for Barbed Shot and Kill Command, boosts auto-attack speed, and reduces global cooldown duration. Pets inherit haste for their attack speed.",
      Mastery = "Provides a damage increase to all of your pets and increases shot damage by half that value. Also boosts AoE damage from pet abilities like Stomp and Beast Cleave.",
      Vers = "Increases all damage dealt and reduces all damage taken.",
    })
SpecDB["HUNTER_MARKSMANSHIP"] = Spec(
    { ["Sentinel"]    = {"Crit","Mastery","Vers","Haste"},
      ["Dark Ranger"] = {"Crit","Mastery","Vers","Haste"} },
    { wep={"AcuityRen"}, chest="MarkWorld", helm="HexLeech", shoulder="SilverMend", boots="ShalRoots", legs="ForestKit" },
    {"EyesEagle"},
    { epic="Indecipherable", rare={"DeadlyPeridot","DeadlyAmethyst","DeadlyLapis","MastGarnet"} },
    { Flask="FlaskSun", Food="FoodHaranCel", Potion="PotLight", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Sniper Training",
      general = "Stat priorities are generic; exact values will change based on your gear, so sim your character for optimal stats.",
      Crit = "Marksmanship has multiple talents that scale from this stat, including Serrated Tips, Master Marksman, Take Aim, and others that multiply its value.",
      Haste = "Increases attack speed, reduces your Global Cooldown, and reduces the cooldown of most rotational abilities.",
      Mastery = "Boosts damage of all abilities and extends the range of all your ranged abilities.",
      Vers = "Increases damage and healing, and reduces damage taken.",
    })
SpecDB["HUNTER_SURVIVAL"] = Spec(
    { ["Pack Leader"] = {"Mastery","Crit","Haste","Vers"},
      ["Sentinel"]    = {"Mastery","Crit","Haste","Vers"} },
    { wep={"ArcMastery","AcuityRen"}, chest="MarkWorld", helm="RuneAvoid", shoulder="AmirGrace", boots="LynxDex", legs="ForestKit" },
    {"ZuljinMast"},
    { epic="Indecipherable", rare={"DeadlyAmethyst"} },
    { Flask="FlaskMagFlee", Food="FoodParade", Potion="PotLight", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Spirit Bond",
      general = "Stat priorities are generic; sim your character using Raidbots Top Gear for personalized stats.",
      Crit = "Provides a chance for attacks to deal doubled damage. Certain talents amplify this benefit, and the Sentinel hero talent tree prioritizes this stat over Haste.",
      Haste = "Increases attack speed, reduces global cooldown, and lowers the cooldown of Wildfire Bomb while reducing the channel time of Boomstick.",
      Mastery = "Greatly increases the damage your Hunter abilities deal. The defensive portion does not scale with the Mastery stat.",
      Vers = "Increases all damage and healing output while reducing damage taken.",
    })

-- MAGE
SpecDB["MAGE_ARCANE"] = Spec(
    { ["Spellslinger"] = {"Mastery","Haste","Crit","Vers"},
      ["Sunfury"]      = {"Mastery","Haste","Crit","Vers"} },
    { wep={"AcuityRen"}, chest="MarkWorld", helm="RuneAvoid", shoulder="SilverMend", boots="ShalRoots", legs="ArcThread" },
    {"EyesEagle"},
    { epic="Powerful", rare={"QuickAmethyst","MastPeridot","MastGarnet","MastLapis"} },
    { Flask="FlaskResist", Food="FoodParade", Potion="PotLight", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Savant",
      general = "Stat priorities are generic; exact values will change based on your gear, so sim your character for optimal stats.",
      Crit = "Chance for attacks and heals to deal double damage.",
      Haste = "Increases casting speed and reduces GCD. It can increase your mana spend significantly from casting Arcane Blast and Arcane Pulse.",
      Mastery = "Increases the effectiveness of Arcane Charges, increases the damage of most Arcane's damaging abilities, and increases your mana pool size and mana regen.",
      Vers = "Increases damage and healing, and reduces damage taken.",
    })
SpecDB["MAGE_FIRE"] = Spec(
    { ["Frostfire"] = {"Haste","Mastery","Vers","Crit"},
      ["Sunfury"]   = {"Haste","Mastery","Vers","Crit"} },
    { wep={"AcuityRen"}, chest="MarkWorld", helm="RuneAvoid", shoulder="AmirGrace", boots="LynxDex", legs="SunfireThread" },
    {"EyesEagle"},
    { epic="Powerful", rare={"MastPeridot","QuickAmethyst","QuickLapis","QuickGarnet"} },
    { Flask="FlaskMag", Food="FoodQuel", Potion="PotLight", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Ignite",
      general = "Exact stat values will change based on your gear; sim your character for personalized stat weights.",
      Crit = "Fire Mage gameplay revolves around consecutive critical strikes triggering Hot Streak, though the spec has many guaranteed crit sources that reduce this stat's value.",
      Haste = "Increases cast speed, reduces your Global Cooldown, and reduces the cooldown of some rotational abilities. It enables more casts within Combustion windows and boosts proc activation rates.",
      Mastery = "Enhances Ignite's effectiveness as a damage-over-time effect. The stat scales with direct damage spells and allows Ignite to stack on multiple targets when spread via Fire Blast.",
      Vers = "Provides a straightforward damage boost without complex interactions specific to Fire Mages.",
    })
SpecDB["MAGE_FROST"] = Spec(
    { ["Frostfire"]    = {"Mastery","Crit","Haste","Vers"},
      ["Spellslinger"] = {"Mastery","Crit","Haste","Vers"} },
    { wep={"AcuityRen"}, chest="MarkWorld", helm="RuneAvoid", shoulder="AmirGrace", boots="LynxDex", legs="SunfireThread" },
    {"ZuljinMast"},
    { epic="Powerful", rare={"DeadlyAmethyst","MastGarnet","MastPeridot","MastLapis"} },
    { Flask="FlaskMag", Food="FoodChamp", Potion="PotLight", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Freeze and Shatter",
      general = "Exact values will change based on your gear. Sim your character for optimal stat weights.",
      Mastery = "Increases the effectiveness of Mastery: Freeze and Shatter. This is generally a flat damage increase to most of your abilities and is currently tuned as the best stat in most cases. However, you will still want to get other stats too and not only prioritize Mastery.",
      Crit = "Fairly strong offensively due to its synergy with talents like Frostbite, Piercing Cold, Improved Shatter, and Deep Shatter.",
      Haste = "Increases spell casting speed, reduces your Global Cooldown, and reduces the cooldown of some rotational abilities like Flurry.",
      Vers = "Provides a flat increase to damage and healing, while also reducing damage taken. Solid but generally lower priority than other secondaries for Frost.",
    })

-- MONK
SpecDB["MONK_BREWMASTER"] = Spec(
    { ["Defensive"] = {"Vers","Crit","Mastery","Haste"},
      ["Offensive"] = {"Crit","Mastery","Vers","Haste"} },
    { wep={"AcuityRen"}, chest="MarkWorld", helm="HexLeech", shoulder="SilverMend", boots="ShalRoots", legs="ForestKit" },
    {"NatureFury"},
    { epic="Indecipherable", rare={"VersGarnet","DeadlyLapis","DeadlyAmethyst","VersPeridot"} },
    { Flask="FlaskSun", Food="FoodParade", Potion="PotLight", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Elusive Brawler",
      general = "Sim yourself for optimal stats, but remember that sims will not simulate your defensive potential.",
      Crit = "Increases healing through Celestial Fortune and provides defensive benefits with the Elusive Footwork talent.",
      Haste = "Increases attack speed, Energy regeneration, and reduces the cooldown of some rotational abilities. Haste does not reduce a Brewmaster's 1-second global cooldown.",
      Mastery = "Grants a stacking dodge chance buff when an enemy successfully hits you or you cast Blackout Kick. This chance resets whenever you dodge an attack. Your Attack Power is also increased at all times.",
      Vers = "Increases all damage and healing, while also reducing damage taken. This also applies to gear effects like trinkets.",
    })
SpecDB["MONK_MISTWEAVER"] = Spec(
    { ["Raid"]    = {"Haste","Crit","Vers","Mastery"},
      ["Mythic+"] = {"Haste","Crit","Vers","Mastery"} },
    { wep={"AcuityRen","BerserkRage"}, chest="MarkWorld", helm="HexLeech", shoulder="SilverMend", boots="ShalRoots", legs="SunfireThread" },
    {"SilvermoonAla"},
    { epic="Indecipherable", rare={"DeadlyPeridot"} },
    { Flask="FlaskBK", Food="FoodHaranCel", Potion="PotReck", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix", Mana="HealMana" },
    { mastery = "Mastery: Gust of Mists",
      general = "Due to the complexity of secondary stat combinations, use QE Live for difficult gearing decisions.",
      Crit = "Mana Tea's stack generation has a chance equal to your crit rating to generate bonus stacks, allowing you to extend mana availability through synergy with the Lifecycles talent.",
      Haste = "Decreases cast times, channel times, global cooldown, reduces cooldowns on rotational abilities, and hastens HoT tick speeds. Our most welcomed stat, with multiplicative stacking interactions.",
      Mastery = "Provides additional single target healing on the target of your Renewing Mist and Enveloping Mist casts. Multiple talents create multiplicative scaling effects on Gust of Mists healing output.",
      Vers = "Flat increase to all damage and healing done, with an added bonus of reducing incoming damage. Also enhances shield abilities like Life Cocoon and Chi Cocoon.",
    })
SpecDB["MONK_WINDWALKER"] = Spec(
    { ["Shado-Pan"]                  = {"Haste","Crit","Mastery","Vers"},
      ["Conduit of the Celestials"]  = {"Haste","Mastery","Crit","Vers"} },
    { wep={"AcuityRen"}, chest="MarkWorld", helm="RuneAvoid", shoulder="AmirGrace", boots="LynxDex", legs="ForestKit" },
    {"SilvermoonAla"},
    { epic="Indecipherable", rare={"DeadlyPeridot","QuickAmethyst","QuickGarnet"} },
    { Flask="FlaskBK", Food="FoodParade", Potion="PotReck", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Combo Strikes",
      general = "Stat priorities are generic; exact values will change based on your gear, so sim your character for optimal stats.",
      Crit = "Increases the chance that abilities deal 100% increased damage. With changes going into Midnight, this has become a significantly stronger secondary stat.",
      Haste = "Increases energy regeneration, reduces cooldown of Fists of Fury, Rising Sun Kick, and Whirling Dragon Punch. A very strong secondary stat.",
      Mastery = "Increases the damage of abilities, provided they are not a repeat of the previous cast. Mastery remains a very strong secondary stat.",
      Vers = "Increases all damage dealt, healing done, and reduces damage taken. Can be a good stat, but generally behind the other three.",
    })

-- PALADIN
SpecDB["PALADIN_HOLY"] = Spec(
    { ["Herald of the Sun"] = {"Mastery","Haste","Crit","Vers"},
      ["Lightsmith"]        = {"Mastery","Haste","Crit","Vers"} },
    { wep={"AcuityRen"}, chest="MarkMagister", helm="HexLeech", shoulder="SilverMend", boots="ShalRoots", legs="ArcThread" },
    {"ZuljinMast"},
    { epic="TelluricCrit", rare={"QuickAmethyst","MastGarnet","MastPeridot","MastLapis"} },
    { Flask="FlaskMag", Food="FoodRoast", Potion="PotReck", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix", Mana="HealMana" },
    { mastery = "Mastery: Lightbringer",
      general = "All our secondary stats are good and close in value; don't worry about optimizing stats until you have near maximum Item Level.",
      Crit = "Scales well due to talents such as Sun Sear and Awestruck.",
      Haste = "Increases cast speed, reduces your Global Cooldown, and reduces the cooldown of rotational abilities like Holy Shock and Judgment, granting more overall Holy Power.",
      Mastery = "Increases healing based on how close your target is to you or your Beacon targets. It has 100% effectiveness within 10 yards, then falls off linearly to 0% at 40 yards.",
      Vers = "Increases all healing and damage, while also reducing damage taken.",
    })
SpecDB["PALADIN_PROTECTION"] = Spec(
    { ["Survivability"] = {"Haste","Vers","Mastery","Crit"},
      ["DPS"]           = {"Haste","Vers","Crit","Mastery"} },
    { wep={"BerserkRage"}, chest="MarkWorld", helm="BlessSpeed", shoulder="AkilSwift", boots="FarHunt", legs="ForestKit" },
    {"SilvermoonAla"},
    { epic="Indecipherable", rare={"VersPeridot"} },
    { Flask="FlaskBK", Food="FoodParade", Potion="PotRampant", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Divine Bulwark",
      general = "Stat priorities are generic; exact values will change based on your gear.",
      Crit = "Increases both damage and chance to parry melee swings. Good for DPS in all situations, and for survival it shines when the damage profile is primarily melee swings in M+.",
      Haste = "Reduces the Global Cooldown and the cooldown of rotational abilities, increasing Holy Power generation and the amount of Shield of the Righteous or Word of Glory.",
      Mastery = "Increases your chance to block. You also have a chance to block periodic magic damage. Offensively, it also increases Attack Power, which scales the damage of class abilities.",
      Vers = "Increases damage and healing done, and reduces all damage taken. Offensively, this scales all damage, including damage from items or procs.",
    })
SpecDB["PALADIN_RETRIBUTION"] = Spec(
    { ["Herald of the Sun"] = {"Mastery","Haste","Crit","Vers"},
      ["Templar"]           = {"Mastery","Haste","Crit","Vers"} },
    { wep={"AcuityRen"}, chest="MarkWorld", helm="BlessSpeed", shoulder="AkilSwift", boots="FarHunt", legs="ForestKit" },
    {"EyesEagle"},
    { epic="Indecipherable", rare={"QuickAmethyst","MastPeridot"} },
    { Flask="FlaskMag", Food="FoodRoyal", Potion="PotLight", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Highlord's Judgment",
      general = "Stat priorities are generic; exact values will change based on your gear.",
      Crit = "Increases the chance to deal extra damage and healing by virtually all abilities, including auto attacks, trinkets, and many other effects.",
      Haste = "Compresses the rotation by reducing both the GCD and the cooldown of rotational abilities like Crusader Strike, Judgment, Blade of Justice, and Hammer of Wrath.",
      Mastery = "Increases Holy damage done, which buffs all of Retribution's natural damage. It also gives Judgment a chance to deal extra Holy damage when cast.",
      Vers = "Increases damage done and reduces damage taken. Not the most exciting stat, but often more valuable than it appears thanks to its damage reduction component.",
    })

-- PRIEST
SpecDB["PRIEST_DISCIPLINE"] = Spec(
    { ["Oracle"]     = {"Haste","Crit","Mastery","Vers"},
      ["Voidweaver"] = {"Haste","Crit","Mastery","Vers"} },
    { wep={"BerserkRage"}, chest="MarkWorld", helm="HexLeech", shoulder="SilverMend", boots="ShalRoots", legs="SunfireThread" },
    {"SilvermoonAla"},
    { epic="Indecipherable", rare={"DeadlyPeridot"} },
    { Flask="FlaskBK", Food="FoodRoyal", Potion="PotLight", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix", Mana="HealMana" },
    { mastery = "Mastery: Grace",
      general = "Stat priorities are generic; exact values will change based on your gear, so sim using tools like Questionably Epic.",
      Crit = "Provides a chance to double the damage and healing done by your spells. Overall very solid stat.",
      Haste = "Reduces the cooldown of spells like Mind Blast, improving efficiency, and other damage and healing spells for greater throughput. More rapid casts allow for more Atonements to be placed out for damage windows.",
      Mastery = "Increases all healing and absorbs on targets with Atonement. Once you have suitable Haste, look for high ilvl gear with both Mastery and Critical Strike.",
      Vers = "Provides a linear gain in outgoing healing and damage, and reduces damage taken. Versatility does NOT double dip with Atonement healing; only the healing portion affects it.",
    })
SpecDB["PRIEST_HOLY"] = Spec(
    { ["Archon"] = {"Crit","Vers","Mastery","Haste"},
      ["Oracle"] = {"Crit","Vers","Mastery","Haste"} },
    { wep={"AcuityRen"}, chest="MarkWorld", helm="HexLeech", shoulder="SilverMend", boots="ShalRoots", legs="SunfireThread" },
    {"NatureFury"},
    { epic="Indecipherable", rare={"VersGarnet"} },
    { Flask="FlaskSun", Food="FoodRoyal", Potion="PotLight", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix", Mana="HealMana" },
    { mastery = "Mastery: Echo of Light",
      general = "Exact values will change based on your gear; sim your character for optimal stats.",
      Crit = "Synergizes well with Mastery and the direct healing playstyle through heavy Holy Word usage — critical direct heals also increase the size of the Echo of Light HoT that follows them.",
      Haste = "Decreases cast time and adds ticks to Renew. Also reduces the Global Cooldown and the cooldowns of certain spells like Prayer of Mending.",
      Mastery = "Leaves HoTs on targets from your direct heals through Echo of Light.",
      Vers = "Provides a linear gain in outgoing healing and damage, as well as a reduction in damage taken.",
    })
SpecDB["PRIEST_SHADOW"] = Spec(
    { ["Archon"]     = {"Haste","Mastery","Crit","Vers"},
      ["Voidweaver"] = {"Haste","Mastery","Crit","Vers"} },
    { wep={"ArcMastery"}, chest="MarkWorld", helm="RuneAvoid", shoulder="AkilSwift", boots="LynxDex", legs="SunfireThread" },
    {"SilvermoonAla"},
    { epic="Indecipherable", rare={"QuickGarnet","DeadlyAmethyst","MastPeridot"} },
    { Flask="FlaskBK", Food="FoodBloom", Potion="PotLight", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Shadow Weaving",
      general = "Stat priorities are generic; exact values will change based on your gear, so sim your character for optimal stats.",
      Crit = "Chance for attacks and heals to deal double damage.",
      Haste = "Reduces your cast times, reduces your Global Cooldown, and reduces the cooldown of most rotational abilities.",
      Mastery = "Increases the damage of your spells on targets with one or multiple damage over time effects active.",
      Vers = "Increases damage and healing, while also reducing damage taken.",
    })

-- ROGUE
SpecDB["ROGUE_ASSASSINATION"] = Spec(
    { ["Deathstalker"] = {"Crit","Haste","Mastery","Vers"},
      ["Fatebound"]    = {"Crit","Haste","Mastery","Vers"} },
    { wep={"BerserkRage"}, chest="MarkWorld", helm="HexLeech", shoulder="SilverMend", boots="ShalRoots", legs="ForestKit" },
    {"SilvermoonAla"},
    { epic="Indecipherable", rare={"QuickGarnet"} },
    { Flask="FlaskSun", Food="FoodParade", Potion="PotLight", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Potent Assassin",
      general = "Stat priorities are generic; exact values will change based on your gear.",
      Crit = "Chance for extra effectiveness on attacks (double damage), and generates extra Combo Points through Seal Fate.",
      Haste = "Increases attack speed and spell casting speed. Additionally increases the speed at which damage over time effects tick.",
      Mastery = "Increases a large portion of your damage through Potent Assassin.",
      Vers = "Increases all damage, and reduces all damage taken.",
    })
SpecDB["ROGUE_OUTLAW"] = Spec(
    { ["Fatebound"]  = {"Haste","Crit","Vers","Mastery"},
      ["Trickster"]  = {"Haste","Crit","Vers","Mastery"} },
    { wep={"JanalaiPrec","BerserkRage"}, chest="MarkWorld", helm="HexLeech", shoulder="SilverMend", boots="ShalRoots", legs="ForestKit" },
    {"NatureFury","SilvermoonAla"},
    { epic="Powerful", rare={"DeadlyPeridot","DeadlyAmethyst","QuickGarnet","QuickLapis"} },
    { Flask="FlaskSun", Food="FoodChamp", Potion="PotLight", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Main Gauche",
      general = "Stat priorities are generic; exact values will change based on your gear.",
      Crit = "Chance for extra effectiveness on attacks and heals (double damage/healing).",
      Haste = "Increases attack speed, energy regen, and the GCD reduction effect of Adrenaline Rush.",
      Mastery = "Increases the damage of Main Gauche.",
      Vers = "Increases damage and healing, and reduces damage taken.",
    })
SpecDB["ROGUE_SUBTLETY"] = Spec(
    { ["Deathstalker"] = {"Mastery","Haste","Crit","Vers"},
      ["Trickster"]    = {"Mastery","Haste","Crit","Vers"} },
    { wep={"AcuityRen","ArcMastery","BerserkRage","JanalaiPrec"}, chest="MarkWorld", helm="RuneAvoid", shoulder="AmirGrace", boots="LynxDex", legs="ForestKit" },
    {"EyesEagle"},
    { epic="Indecipherable", rare={"QuickAmethyst","DeadlyPeridot","MastGarnet"} },
    { Flask="FlaskMag", Food="FoodParade", Potion="PotLight", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Executioner",
      general = "Stat priorities are generic; exact values will change based on your gear.",
      Crit = "Chance for attacks to deal double damage.",
      Haste = "Increases attack speed, increases energy regeneration, reduces the cooldown of Secret Technique and increases the duration of Shadow Dance when talented into Deepening Shadows.",
      Mastery = "Increases the damage of your finishing moves.",
      Vers = "Increases damage done, while also reducing damage taken.",
    })

-- SHAMAN
SpecDB["SHAMAN_ELEMENTAL"] = Spec(
    { ["Stormbringer"] = {"Mastery","Haste","Crit","Vers"},
      ["Farseer"]      = {"Mastery","Haste","Crit","Vers"} },
    { wep={"ArcMastery","JanalaiPrec"}, chest="MarkWorld", helm="RuneAvoid", shoulder="AmirGrace", boots="LynxDex", legs="SunfireThread" },
    {"ZuljinMast"},
    { epic="Powerful", rare={"MastGarnet","MastPeridot","DeadlyAmethyst","MastLapis"} },
    { Flask="FlaskMag", Food="FoodHaranCel", Potion="PotLight", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Elemental Overload",
      general = "Stat priorities are generic; exact values will change based on your gear.",
      Crit = "For Elemental Shamans, this is multiplied through multiple sources including Elemental Fury, Primordial Fury, Feedback Loop, Stormcaller, and Lava Burst scaling with crit chance.",
      Haste = "Increases cast speed, reduces your Global Cooldown, and reduces the cooldown of most rotational abilities.",
      Mastery = "Increases the chance of Elemental Overload to trigger on some spells and increases all Elemental and Physical damage done.",
      Vers = "Increases damage and healing, while also reducing damage taken.",
    })
SpecDB["SHAMAN_ENHANCEMENT"] = Spec(
    { ["Stormbringer"] = {"Haste","Mastery","Crit","Vers"},
      ["Totemic"]      = {"Mastery","Haste","Crit","Vers"} },
    { wep={"AcuityRen"}, chest="MarkWorld", helm="RuneAvoid", shoulder="AmirGrace", boots="LynxDex", legs="ForestKit" },
    {"ZuljinMast"},
    { epic="Indecipherable", rare={"QuickAmethyst","MastPeridot"} },
    { Flask="FlaskMag", Food="FoodParade", Potion="PotLight", Healing="HealHP", Rune="AugRune" },
    { mastery = "Mastery: Enhanced Elements",
      general = "Stat priorities are generic; exact values will change based on your gear.",
      Crit = "Has specific talent synergies that enhance its value, including effects that slow targets and increase Nature ability damage output.",
      Haste = "Increases attack speed, reduces your Global Cooldown, and reduces the cooldown of some rotational abilities. Also accelerates tick speed for damage-over-time effects like Flame Shock.",
      Mastery = "Boosts Fire, Frost, and Nature damage dealt. It also increases the activation chances of key procs like Windfury Weapon and Stormsurge.",
      Vers = "Increases damage and healing, while also reducing damage taken.",
    })
SpecDB["SHAMAN_RESTORATION"] = Spec(
    { ["Farseer"]  = {"Crit","Mastery","Vers","Haste"},
      ["Totemic"]  = {"Crit","Mastery","Vers","Haste"} },
    { wep={"AcuityRen"}, chest="MarkMagister", helm="HexLeech", shoulder="SilverMend", boots="ShalRoots", legs="ArcThread" },
    {"NatureFury"},
    { epic="Indecipherable", rare={"VersGarnet","DeadlyPeridot","DeadlyLapis","DeadlyAmethyst"} },
    { Flask="FlaskSun", Food="FoodParade", Potion="PotReck", Healing="HealHP", Rune="AugRune", Mana="HealMana" },
    { mastery = "Mastery: Deep Healing",
      general = "Which secondaries perform best depends heavily on what you already have; use QE Live to tailor recommendations to your current stat distribution.",
      Crit = "Restoration gets more benefits than other specs from Crit thanks to White Water, Resurgence, and Ancestral Awakening. It is simply a very solid stat and the go-to for the spec.",
      Haste = "Carries the drawback of making you cast more spells and spend more mana. Faster casting allows quicker responses, but historically hasn't been worth it compared to bigger numbers from other stats.",
      Mastery = "Deep Healing gets more value the more opportunities there are to heal people at low health, but in modern gameplay health bars go from full to low and back very quickly, limiting its real-world effectiveness.",
      Vers = "Historically the second best stat. It is simply very solid but lacks any specific interaction with the Restoration kit.",
    })

-- WARLOCK
SpecDB["WARLOCK_AFFLICTION"] = Spec(
    { ["Hellcaller"]     = {"Mastery","Crit","Haste","Vers"},
      ["Soul Harvester"] = {"Mastery","Crit","Haste","Vers"} },
    { wep={"JanalaiPrec"}, chest="MarkWorld", helm="RuneAvoid", shoulder="FlightEagle", boots="LynxDex", legs="SunfireThread" },
    {"SilvermoonAla"},
    { epic="Indecipherable", rare={"QuickGarnet","DeadlyAmethyst","MastPeridot"} },
    { Flask="FlaskMag", Food="FoodRoyal", Potion="PotLight", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Potent Afflictions",
      general = "Item level greatly influences gear value; always sim your own character for optimal stats.",
      Crit = "Chance for extra effectiveness on attacks and heals.",
      Haste = "Increases attack speed and spell casting speed.",
      Mastery = "Increases the damage done by your DOTs and other Affliction-based effects.",
      Vers = "Increases damage and reduces damage taken.",
    })
SpecDB["WARLOCK_DEMONOLOGY"] = Spec(
    { ["Diabolist"]      = {"Haste","Crit","Mastery","Vers"},
      ["Soul Harvester"] = {"Haste","Crit","Mastery","Vers"} },
    { wep={"JanalaiPrec"}, chest="MarkWorld", helm="RuneAvoid", shoulder="FlightEagle", boots="LynxDex", legs="SunfireThread" },
    {"SilvermoonAla"},
    { epic="Indecipherable", rare={"QuickGarnet","DeadlyAmethyst","MastPeridot"} },
    { Flask="FlaskSun", Food="FoodRoyal", Potion="PotLight", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Master Demonologist",
      general = "Stat priorities are generic; exact values will change based on your gear.",
      Crit = "Chance for extra effectiveness on attacks.",
      Haste = "Increases attack speed and spell casting speed.",
      Mastery = "Increases the damage done by your demons.",
      Vers = "Increases damage and reduces damage taken.",
    })
SpecDB["WARLOCK_DESTRUCTION"] = Spec(
    { ["Diabolist"] = {"Haste","Mastery","Crit","Vers"},
      ["Hellcaller"] = {"Haste","Mastery","Crit","Vers"} },
    { wep={"JanalaiPrec"}, chest="MarkWorld", helm="RuneAvoid", shoulder="FlightEagle", boots="LynxDex", legs="SunfireThread" },
    {"SilvermoonAla"},
    { epic="Indecipherable", rare={"QuickGarnet","DeadlyAmethyst","MastPeridot"} },
    { Flask="FlaskMag", Food="FoodRoyal", Potion="PotLight", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Chaotic Energies",
      general = "Stat priorities are generic; exact values will change based on your gear.",
      Crit = "Chance for extra effectiveness on attacks and heals.",
      Haste = "Increases attack speed and spell casting speed.",
      Mastery = "Your spells deal additional damage by a set percentage, plus an extra random amount of damage up to an equal percentage.",
      Vers = "Increases damage and reduces damage taken.",
    })

-- WARRIOR
SpecDB["WARRIOR_ARMS"] = Spec(
    { ["Colossus"] = {"Crit","Haste","Mastery","Vers"},
      ["Slayer"]   = {"Crit","Haste","Mastery","Vers"} },
    { wep={"AcuityRen","BerserkRage"}, chest="MarkWorld", helm="HexLeech", shoulder="AmirGrace", boots="LynxDex", legs="BloodKit" },
    {"NatureFury","SilvermoonAla"},
    { epic="Indecipherable", rare={"QuickGarnet","DeadlyPeridot"} },
    { Flask="FlaskSun", Food="FoodBloom", Potion="PotReck", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Deep Wounds",
      general = "Stat priorities are generic; exact values will change based on your gear.",
      Crit = "Increases auto-attack rage generation, as well as damage done by abilities, auto attacks, and trinkets. It is the most important stat for reducing downtime in the rotation.",
      Haste = "Compresses the rotation by reducing the GCD and the cooldown of Mortal Strike, Skullsplitter, and Cleave. The stat's value frequently fluctuates with that of Critical Strike.",
      Mastery = "Increases all damage done by Warrior abilities and attacks, though it does not affect outside sources of damage such as trinkets, potions, or enchantments.",
      Vers = "Increases damage and reduces damage taken. Unlike Mastery, it affects all damage done including trinkets, potions, and enchantments.",
    })
SpecDB["WARRIOR_FURY"] = Spec(
    { ["Mountain Thane"] = {"Haste","Mastery","Crit","Vers"},
      ["Slayer"]         = {"Haste","Mastery","Crit","Vers"} },
    { wep={"ArcMastery","BerserkRage"}, chest="MarkWorld", helm="HexLeech", shoulder="AmirGrace", boots="LynxDex", legs="BloodKit" },
    {"ZuljinMast","SilvermoonAla"},
    { epic="Indecipherable", rare={"QuickAmethyst","MastPeridot"} },
    { Flask="FlaskMag", Food="FoodBloom", Potion="PotReck", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Unshackled Fury",
      general = "Stat priorities are generic; exact values will change based on your gear.",
      Crit = "Increases damage done by abilities, auto attacks, and trinkets. The stat's value is rather low and better avoided.",
      Haste = "Compresses the rotation by reducing both the GCD and the cooldown of Bloodthirst, Raging Blow, and Execute. Often a priority for very early gearing, it tends to fall in value fairly quickly.",
      Mastery = "Increases the damage bonus of Mastery: Unshackled Fury. It does not affect non-class damage, such as trinkets, potions, and enchantments.",
      Vers = "Increases damage done and reduces damage taken. Unlike Mastery, it affects all damage done including trinkets, potions, and enchantments.",
    })
SpecDB["WARRIOR_PROTECTION"] = Spec(
    { ["Colossus"]       = {"Haste","Crit","Vers","Mastery"},
      ["Mountain Thane"] = {"Haste","Crit","Vers","Mastery"} },
    { wep={"BerserkRage"}, chest="MarkWorld", helm="BlessSpeed", shoulder="AkilSwift", boots="FarHunt", legs="ForestKit" },
    {"SilvermoonAla"},
    { epic="Indecipherable", rare={"VersPeridot"} },
    { Flask="FlaskBK", Food="FoodParade", Potion="PotRampant", Healing="HealHP", Rune="AugRune", Oil="OilPhoenix" },
    { mastery = "Mastery: Critical Block",
      general = "Stat priorities are generic; exact values will change based on your gear.",
      Crit = "A great DPS stat that provides defensive value through parry chances against melee attacks, though relying on this is unreliable.",
      Haste = "The best secondary stat, hands-down. It reduces global cooldown, increases Rage generation and DPS, improves damage reduction with Ignore Pain, and increases Shield Block availability.",
      Mastery = "Increases both critical block chance and base block chance for overall damage mitigation. Does not improve protection against unblockable sources like spells or bleeds, but increases Attack Power strengthening Ignore Pain.",
      Vers = "A straightforward increase in damage dealt and damage reduction. It notably enhances equipment damage, including trinkets and special weapons, making it consistently valuable.",
    })

----------------------------------------------------------------------
-- TRANSFORM SpecDB -> SD.specs (expected format for renderers)
-- statPriority: merged across hero trees, weighted by average rank.
-- WeaponEnchant / ArmorEnchants / RingEnchants / Gems resolved to IDs.
-- Flask / Food / Potion / Healing / Mana / Rune / Oil resolved to IDs.
----------------------------------------------------------------------

SD.specs = {}

local ARMOR_SLOTS = { "chest", "helm", "shoulder", "boots", "legs" }

for specKey, raw in pairs(SpecDB) do
    local spec = {}

    -- Stat priority (average weight across hero trees)
    local statSum   = {}
    local treeCount = 0
    for _, arr in pairs(raw.stats) do
        treeCount = treeCount + 1
        for pos, statName in ipairs(arr) do
            local w = #arr - pos + 1
            statSum[statName] = (statSum[statName] or 0) + w
        end
    end
    local prioList = {}
    for statName, total in pairs(statSum) do
        table.insert(prioList, { stat = statName, weight = total / treeCount })
    end
    table.sort(prioList, function(a, b) return a.weight > b.weight end)
    spec.statPriority = prioList

    -- Stat notes (guide explanations, if provided)
    if raw.statNotes then
        spec.statNotes = raw.statNotes
    end

    -- Weapon enchants / Runeforges
    local enc = raw.enchants or {}
    if enc.runeforge then
        spec.Runeforges = {}
        for _, rf in ipairs(enc.runeforge) do
            local e = EnchantByKey[rf.key]
            if e then
                table.insert(spec.Runeforges, {
                    spellID = e.spellID,
                    name    = e.name,
                    label   = rf.label,
                })
            end
        end
    elseif enc.wep then
        spec.WeaponEnchant = {}
        local weps = type(enc.wep) == "table" and enc.wep or { enc.wep }
        for _, k in ipairs(weps) do
            local e = EnchantByKey[k]
            if e then table.insert(spec.WeaponEnchant, e.id) end
        end
    end

    -- Armor enchants (chest/helm/shoulder/boots/legs)
    spec.ArmorEnchants = {}
    for _, slot in ipairs(ARMOR_SLOTS) do
        local k = enc[slot]
        if k then
            local e = EnchantByKey[k]
            if e then table.insert(spec.ArmorEnchants, e.id) end
        end
    end

    -- Ring enchants
    if raw.rings then
        spec.RingEnchants = {}
        local seen = {}
        for _, k in ipairs(raw.rings) do
            if not seen[k] then
                seen[k] = true
                local e = EnchantByKey[k]
                if e then table.insert(spec.RingEnchants, e.id) end
            end
        end
    end

    -- Gems
    if raw.gems then
        spec.Gems = {}
        if raw.gems.epic then
            local g = GemByKey[raw.gems.epic]
            if g then table.insert(spec.Gems, g.id) end
        end
        if raw.gems.rare then
            for _, k in ipairs(raw.gems.rare) do
                local g = GemByKey[k]
                if g then table.insert(spec.Gems, g.id) end
            end
        end
    end

    -- Consumables (Flask / Food / Potion / Healing / Mana / Rune / Oil)
    local consum = raw.consum or {}
    for catKey, k in pairs(consum) do
        local c = ConsumByKey[k]
        if c then
            spec[catKey] = spec[catKey] or {}
            table.insert(spec[catKey], c.id)
        end
    end

    SD.specs[specKey] = spec
end
