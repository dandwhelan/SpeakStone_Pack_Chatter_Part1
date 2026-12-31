local addonName = ...

local voice = {
    races = {
        BE = "Blood Elf",
        Dw = "Dwarf",
        Gn = "Gnome",
        Go = "Goblin",
        Hu = "Human",
        Or = "Orc",
    },
    npc = {
        [197] = "HuM",
        [198] = "HuM",
        [233] = "HuM",
        [235] = "HuF",
        [240] = "HuM",
        [241] = "HuM",
        [253] = "HuM",
        [261] = "HuM",
        [278] = "HuF",
        [295] = "HuM",
        [331] = "HuM",
        [332] = "HuM",
        [352] = "HuM",
        [375] = "HuF",
        [376] = "HuF",
        [379] = "HuF",
        [392] = "HuM",
        [459] = "HuF",
        [460] = "GnM",
        [461] = "HuF",
        [464] = "HuM",
        [491] = "HuM",
        [514] = "HuM",
        [523] = "HuM",
        [658] = "DwM",
        [715] = "DwM",
        [737] = "GoM",
        [738] = "HuM",
        [773] = "GoM",
        [836] = "DwM",
        [837] = "DwM",
        [895] = "DwM",
        [911] = "HuM",
        [912] = "DwM",
        [914] = "HuM",
        [915] = "HuM",
        [916] = "M",
        [918] = "HuM",
        [925] = "HuM",
        [926] = "DwM",
        [928] = "HuM",
        [944] = "GnM",
        [963] = "HuM",
        [1073] = "DwM",
        [1139] = "DwM",
        [1154] = "DwM",
        [1156] = "BEF",
        [1212] = "HuM",
        [1231] = "DwM",
        [1243] = "DwM",
        [1247] = "DwM",
        [1261] = "DwM",
        [1298] = "HuM",
        [1317] = "HuM",
        [1323] = "HuM",
        [1325] = "HuM",
        [1326] = "HuF",
        [1340] = "DwM",
        [1355] = "DwM",
        [1387] = "OrF",
        [1416] = "DwM",
    },
    quest = {
    },
}

-- SpeakStone_RegisterSoundPack is defined at the top of
-- the base addon's SpeakStone_Main.lua. If this pack loads
-- first, that global does not exist yet -- queue instead, and
-- the base addon drains the queue itself once it loads.
if SpeakStone_RegisterSoundPack then
    SpeakStone_RegisterSoundPack(addonName, SpeakStoneSoundLengths_Pack_Chatter_Part1, voice)
else
    SpeakStonePendingSoundPacks = SpeakStonePendingSoundPacks or {}
    table.insert(SpeakStonePendingSoundPacks,
        { name = addonName, index = SpeakStoneSoundLengths_Pack_Chatter_Part1, voice = voice })
end
