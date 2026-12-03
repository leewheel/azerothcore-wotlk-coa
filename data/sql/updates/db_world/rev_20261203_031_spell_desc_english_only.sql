-- 2026-12-03 第一步（修正版）：coa_client_spell_description 只保留英文内容。
--
-- 上一次重建(rev_20261203_030)已把 4,618 行按原始备份恢复，但其中 4,544 行的 Description
-- 本身是历史遗留的中文（11-18 那批把中文直接写进了 Description）。中文写在 Description 里
-- 会被下发给客户端的 enUS 槽，英文客户端因此看到中文 —— 这正是要修的根因。
--
-- 本脚本把 Description 换成 patch-ZZN 正本 Spell.dbc 的 enUS 原文：
--   · 4,529 行：DBC 有英文原文      -> Description 用 DBC enUS
--   ·    74 行：上游数值/公式修正行 -> 原样保留（这是有意覆盖，不能被 DBC 覆盖回去）
--   ·    14 行：DBC 里没有这个 ID    -> 保留原值（客户端 DBC 独有，无从取英文）
--   ·     1 行：DBC 只有中文没英文  -> 保留中文（写英文反而会让中文客户端露英文）
--
-- 中文列 DescriptionChs / ToolTipChs 一律置 NULL。中文在第二步单独写入。
--
-- By leewheel 20261203

UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Brown Horse.

|cFF33FFF0Ground Mount|r' WHERE `ID` = 458;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable gray wolf.' WHERE `ID` = 459;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable White Stallion.' WHERE `ID` = 468;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Black Stallion.' WHERE `ID` = 470;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Palomino.' WHERE `ID` = 471;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Pinto.' WHERE `ID` = 472;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable black wolf.' WHERE `ID` = 578;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable red wolf.' WHERE `ID` = 579;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Timber Wolf.' WHERE `ID` = 580;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable winter wolf.' WHERE `ID` = 581;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable nether drake. Can only be summoned in Outland or Northrend.' WHERE `ID` = 3363;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons a Felsteed, which serves as a mount.' WHERE `ID` = 5784;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Chestnut Mare.' WHERE `ID` = 6648;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Dire Wolf.' WHERE `ID` = 6653;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Brown Wolf.' WHERE `ID` = 6654;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Gray Ram.' WHERE `ID` = 6777;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Black Ram.' WHERE `ID` = 6896;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable blue ram.' WHERE `ID` = 6897;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable White Ram.' WHERE `ID` = 6898;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Brown Ram.' WHERE `ID` = 6899;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Striped Frostsaber.' WHERE `ID` = 8394;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Emerald Raptor.' WHERE `ID` = 8395;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable tallstrider.' WHERE `ID` = 8396;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable skeletal horse.' WHERE `ID` = 8980;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Black Nightsaber.' WHERE `ID` = 10787;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Sabre Cat.' WHERE `ID` = 10788;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Spotted Frostsaber' WHERE `ID` = 10789;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Bengal Tiger.' WHERE `ID` = 10790;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Sabre Cat.' WHERE `ID` = 10792;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Striped Nightsaber.' WHERE `ID` = 10793;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Ivory Raptor.' WHERE `ID` = 10795;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Turquoise Raptor.' WHERE `ID` = 10796;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable raptor.' WHERE `ID` = 10798;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Violet Raptor.' WHERE `ID` = 10799;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable tallstrider.' WHERE `ID` = 10800;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable tallstrider.' WHERE `ID` = 10801;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable tallstrider.' WHERE `ID` = 10802;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable tallstrider.' WHERE `ID` = 10803;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable tallstrider.' WHERE `ID` = 10804;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Red Mechanostrider.' WHERE `ID` = 10873;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Blue Mechanostrider.' WHERE `ID` = 10969;
UPDATE `coa_client_spell_description` SET `Description` = 'Corrosive acid that deals ${$abs(0)} Nature damage every 3 sec and enables you to bypass $s2% of targets armor for $d.' WHERE `ID` = 13526;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons a Warhorse, which serves as a mount.' WHERE `ID` = 13819;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable White Mechanostrider Mod B. This is a very fast mount.' WHERE `ID` = 15779;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Green Mechanostrider.' WHERE `ID` = 15780;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable mechanical tallstrider.' WHERE `ID` = 15781;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Black Nightsaber. This is a very fast mount.' WHERE `ID` = 16055;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Ancient Frostsaber. This is a very fast mount.' WHERE `ID` = 16056;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Primal Leopard.' WHERE `ID` = 16058;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Tawny Sabercat.' WHERE `ID` = 16059;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Golden Sabercat.' WHERE `ID` = 16060;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Red Wolf. This is a very fast mount.' WHERE `ID` = 16080;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Winter Wolf. This is a very fast mount.' WHERE `ID` = 16081;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Palomino. This is a very fast mount.' WHERE `ID` = 16082;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a White Stallion. This is a very fast mount.' WHERE `ID` = 16083;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Mottled Red Raptor. This is a very fast mount.' WHERE `ID` = 16084;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Winterspring Frostsaber. This is a very fast mount.' WHERE `ID` = 17229;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Ivory Raptor. This is a very fast mount.' WHERE `ID` = 17450;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Green Mechanostrider.' WHERE `ID` = 17453;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Unpainted Mechanostrider.' WHERE `ID` = 17454;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Purple Mechanostrider.' WHERE `ID` = 17455;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Red and Blue Mechanostrider.' WHERE `ID` = 17456;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Fluorescent Green Mechanostrider.' WHERE `ID` = 17458;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Icy Blue Mechanostrider Mod A. This is a very fast mount.' WHERE `ID` = 17459;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Frost Ram. This is a very fast mount.' WHERE `ID` = 17460;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Black Ram. This is a very fast mount.' WHERE `ID` = 17461;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Red Skeletal Horse.' WHERE `ID` = 17462;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Blue Skeletal Horse.' WHERE `ID` = 17463;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Brown Skeletal Horse.' WHERE `ID` = 17464;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Green Skeletal Warhorse. This is a very fast mount.' WHERE `ID` = 17465;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Baron Rivendare''s Deathcharger. This is a very fast mount.' WHERE `ID` = 17481;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable kodo.' WHERE `ID` = 18363;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Gray Kodo.' WHERE `ID` = 18989;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Brown Kodo.' WHERE `ID` = 18990;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Green Kodo. This is a very fast mount.' WHERE `ID` = 18991;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Teal Kodo. This is a very fast mount.' WHERE `ID` = 18992;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Black War Steed. This is a very fast mount.' WHERE `ID` = 22717;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Black War Kodo. This is a very fast mount.' WHERE `ID` = 22718;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Black Battlestrider. This is a very fast mount.' WHERE `ID` = 22719;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Black War Ram. This is a very fast mount.' WHERE `ID` = 22720;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Black War Raptor. This is a very fast mount.' WHERE `ID` = 22721;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Red Skeletal Warhorse. This is a very fast mount.' WHERE `ID` = 22722;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Black War Tiger. This is a very fast mount.' WHERE `ID` = 22723;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Black War Wolf. This is a very fast mount.' WHERE `ID` = 22724;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons a Dreadsteed, which serves as a mount. This is a very fast mount.' WHERE `ID` = 23161;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons a Charger, which serves as a mount. This is a very fast mount.' WHERE `ID` = 23214;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Mistsaber. This is a very fast mount.' WHERE `ID` = 23219;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Dawnsaber. This is a very fast mount.' WHERE `ID` = 23220;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Frostsaber. This is a very fast mount.' WHERE `ID` = 23221;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Swift Yellow Mechanostrider. This is a very fast mount.' WHERE `ID` = 23222;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Swift White Mechanostrider. This is a very fast mount.' WHERE `ID` = 23223;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Swift Green Mechanostrider. This is a very fast mount.' WHERE `ID` = 23225;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Palomino. This is a very fast mount.' WHERE `ID` = 23227;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift White Steed. This is a very fast mount.' WHERE `ID` = 23228;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Brown Steed. This is a very fast mount.' WHERE `ID` = 23229;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Brown Ram. This is a very fast mount.' WHERE `ID` = 23238;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Gray Ram. This is a very fast mount.' WHERE `ID` = 23239;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift White Ram. This is a very fast mount.' WHERE `ID` = 23240;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Blue Raptor. This is a very fast mount.' WHERE `ID` = 23241;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Olive Raptor. This is a very fast mount.' WHERE `ID` = 23242;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Orange Raptor. This is a very fast mount.' WHERE `ID` = 23243;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Purple Skeletal Warhorse. This is a very fast mount.' WHERE `ID` = 23246;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Great White Kodo. This is a very fast mount.' WHERE `ID` = 23247;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Great Gray Kodo. This is a very fast mount.' WHERE `ID` = 23248;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Great Brown Kodo. This is a very fast mount.' WHERE `ID` = 23249;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Brown Wolf. This is a very fast mount.' WHERE `ID` = 23250;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Timber Wolf. This is a very fast mount.' WHERE `ID` = 23251;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Gray Wolf. This is a very fast mount.' WHERE `ID` = 23252;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Stormsaber. This is a very fast mount.' WHERE `ID` = 23338;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Frostwolf Howler. This is a very fast mount.' WHERE `ID` = 23509;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Stormpike Battle Charger. This is a very fast mount.' WHERE `ID` = 23510;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Bloodlord Mandokir''s raptor. This is a very fast mount.' WHERE `ID` = 24242;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses High Priest Thekal''s tiger. This is a very fast mount.' WHERE `ID` = 24252;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Chromatic Drake. This is a very fast mount. You wish!' WHERE `ID` = 24576;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a reindeer mount.' WHERE `ID` = 25675;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable reindeer.' WHERE `ID` = 25858;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable reindeer.' WHERE `ID` = 25859;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Qiraji battle tank. This is a very fast mount.' WHERE `ID` = 25863;
UPDATE `coa_client_spell_description` SET `Description` = 'Emits a high frequency sound, forcing a silithid tank to burrow out from its home beneath Ahn''Qiraj. The silithid is obedient to the summoner and can be used as a mount within the Ruins and Temple of Ahn''Qiraj. Any hostile action towards the rider forces the tank underground.' WHERE `ID` = 25953;
UPDATE `coa_client_spell_description` SET `Description` = 'Emits a high frequency sound, forcing a silithid tank to burrow out from its home beneath Ahn''Qiraj. The silithid is obedient to the summoner and can be used as a mount within the Ruins and Temple of Ahn''Qiraj. Any hostile action towards the rider forces the tank underground.' WHERE `ID` = 26054;
UPDATE `coa_client_spell_description` SET `Description` = 'Emits a high frequency sound, forcing a silithid tank to burrow out from its home beneath Ahn''Qiraj. The silithid is obedient to the summoner and can be used as a mount within the Ruins and Temple of Ahn''Qiraj. Any hostile action towards the rider forces the tank underground.' WHERE `ID` = 26055;
UPDATE `coa_client_spell_description` SET `Description` = 'Emits a high frequency sound, forcing a silithid tank to burrow out from its home beneath Ahn''Qiraj. The silithid is obedient to the summoner and can be used as a mount within the Ruins and Temple of Ahn''Qiraj. Any hostile action towards the rider forces the tank underground.' WHERE `ID` = 26056;
UPDATE `coa_client_spell_description` SET `Description` = '召唤或解散一只口须触手。
地面速度 40%、60%、100%。' WHERE `ID` = 26332;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Qiraji battle tank. This is a very fast mount.' WHERE `ID` = 26655;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Black Qiraji Battle Tank. This is a very fast mount.' WHERE `ID` = 26656;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Nether Drake. This is a very fast mount. You wish!' WHERE `ID` = 28828;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Naxxramas Deathcharger. This is a very fast mount.' WHERE `ID` = 29059;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable turtle. It may be slow, but it gets you off your feet!' WHERE `ID` = 30174;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons Kessel''s elekk to your aid!' WHERE `ID` = 30829;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons a Charger, which serves as a mount. Speed is increased by $s2%.' WHERE `ID` = 30837;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Qiraji battle tank. This is a very fast mount.' WHERE `ID` = 31700;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons Kessel''s elekk to your aid!' WHERE `ID` = 31973;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Golden Gryphon mount. This is a very fast mount.' WHERE `ID` = 32235;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Ebon Gryphon mount. This is a very fast mount.' WHERE `ID` = 32239;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Snowy Gryphon mount. This is a very fast mount.' WHERE `ID` = 32240;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Blue Gryphon mount. This is a very fast mount.' WHERE `ID` = 32242;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Tawny Wind Rider mount. This is a very fast mount.' WHERE `ID` = 32243;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Blue Wind Rider mount. This is a very fast mount.' WHERE `ID` = 32244;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Green Wind Rider mount. This is a very fast mount.' WHERE `ID` = 32245;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Red Wind Rider mount. This is a very fast mount.' WHERE `ID` = 32246;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Red Gryphon mount. This is a very fast mount.' WHERE `ID` = 32289;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Green Gryphon mount. This is a very fast mount.' WHERE `ID` = 32290;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Purple Gryphon mount. This is a very fast mount.' WHERE `ID` = 32292;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Green Wind Rider mount. This is a very fast mount.' WHERE `ID` = 32295;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Yellow Wind Rider mount. This is a very fast mount.' WHERE `ID` = 32296;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Purple Wind Rider mount. This is a very fast mount.' WHERE `ID` = 32297;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable phoenix. This is a very fast mount. Can only be summoned in Outland or Northrend.' WHERE `ID` = 32345;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a crappy rideable wyvern mount. This is an unbearably slow mount.' WHERE `ID` = 32420;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Blue Mechanostrider.' WHERE `ID` = 33630;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable mechanical tallstrider.' WHERE `ID` = 33631;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Pink Hawkstrider. This is a very fast mount.' WHERE `ID` = 33660;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable dodostrider mount. This is a very fast mount.' WHERE `ID` = 34068;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Brown Elekk.' WHERE `ID` = 34406;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Great Elite Elekk. This is a very fast mount.' WHERE `ID` = 34407;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons a Charger, which serves as a mount. This is a very fast mount.' WHERE `ID` = 34767;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons a warhorse, which serves as a mount.' WHERE `ID` = 34769;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Dark War Talbuk. This is a very fast mount.' WHERE `ID` = 34790;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Red Hawkstrider.' WHERE `ID` = 34795;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Cobalt War Talbuk. This is a very fast mount.' WHERE `ID` = 34896;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable White War Talbuk. This is a very fast mount.' WHERE `ID` = 34897;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Silver War Talbuk. This is a very fast mount.' WHERE `ID` = 34898;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Tan War Talbuk. This is a very fast mount.' WHERE `ID` = 34899;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Purple Hawkstrider.' WHERE `ID` = 35018;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Blue Hawkstrider.' WHERE `ID` = 35020;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Black Hawkstrider.' WHERE `ID` = 35022;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Green Hawkstrider. This is a very fast mount.' WHERE `ID` = 35025;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Purple Hawkstrider. This is a very fast mount.' WHERE `ID` = 35027;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Warstrider. This is a very fast mount.' WHERE `ID` = 35028;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Gray Elekk.' WHERE `ID` = 35710;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Purple Elekk.' WHERE `ID` = 35711;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Great Green Elekk. This is a very fast mount.' WHERE `ID` = 35712;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Great Blue Elekk. This is a very fast mount.' WHERE `ID` = 35713;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Great Purple Elekk. This is a very fast mount.' WHERE `ID` = 35714;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Attumen the Huntsman''s steed. This is a very fast mount.' WHERE `ID` = 36702;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Nether Drake mount.' WHERE `ID` = 37015;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vengeful Nether Drake.' WHERE `ID` = 37676;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Cobalt Riding Talbuk. This is a very fast mount.' WHERE `ID` = 39315;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Dark Riding Talbuk. This is a very fast mount.' WHERE `ID` = 39316;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Silver Riding Talbuk. This is a very fast mount.' WHERE `ID` = 39317;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Tan Riding Talbuk. This is a very fast mount.' WHERE `ID` = 39318;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable White Riding Talbuk. This is a very fast mount.' WHERE `ID` = 39319;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Dawnsaber. This is a very fast mount.' WHERE `ID` = 39450;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Green Riding Nether Ray mount. This is a very fast mount.' WHERE `ID` = 39798;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Red Riding Nether Ray mount. This is a very fast mount.' WHERE `ID` = 39800;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Purple Riding Nether Ray mount. This is a very fast mount.' WHERE `ID` = 39801;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Silver Riding Nether Ray mount. This is a very fast mount.' WHERE `ID` = 39802;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Blue Riding Nether Ray mount. This is a very fast mount.' WHERE `ID` = 39803;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a riding clefthoof. This is a very fast mount.' WHERE `ID` = 39910;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable phoenix. This is an extremely fast mount.

This is an extremely rare mount obtained from a 1% drop chance from Kael''thas!' WHERE `ID` = 40192;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable nether drake mount. This is a extremely fast mount. This mount can only be summoned in Outland.' WHERE `ID` = 40212;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a giant raven steed. This is a very fast mount.' WHERE `ID` = 41252;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Onyx Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 41513;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Azure Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 41514;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Cobalt Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 41515;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Purple Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 41516;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Veridian Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 41517;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Violet Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 41518;
UPDATE `coa_client_spell_description` SET `Description` = 'Shapeshift into a bear, increasing melee attack power by $1178s3, armor contribution from items by $1178s1%, and Stamina by $1178s2%. Also protects the caster from Polymorph effects and allows the use of various bear abilities.

The act of shapeshifting frees the caster of Polymorph and Movement Impairing effects.' WHERE `ID` = 42363;
UPDATE `coa_client_spell_description` SET `Description` = 'Shapeshift into a bear, increasing melee attack power by $1178s3, armor contribution from items by $1178s1%, and Stamina by $1178s2%. Also protects the caster from Polymorph effects and allows the use of various bear abilities.

The act of shapeshifting frees the caster of Polymorph and Movement Impairing effects.' WHERE `ID` = 42387;
UPDATE `coa_client_spell_description` SET `Description` = 'A Flying Broom! This can only be summoned in Outland or Northrend.' WHERE `ID` = 42667;
UPDATE `coa_client_spell_description` SET `Description` = 'A Swift Flying Broom! This is a very fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 42668;
UPDATE `coa_client_spell_description` SET `Description` = 'A magic broom!' WHERE `ID` = 42680;
UPDATE `coa_client_spell_description` SET `Description` = 'A swift magic broom! This is a very fast mount.' WHERE `ID` = 42683;
UPDATE `coa_client_spell_description` SET `Description` = 'A rickety magic broom! It barely works.' WHERE `ID` = 42692;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Armored Spectral Tiger.' WHERE `ID` = 42776;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Spectral Tiger. This is a adaptive mount.' WHERE `ID` = 42777;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Brutal Nether Drake.' WHERE `ID` = 43516;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Amani War Bear. This is a very fast mount.' WHERE `ID` = 43688;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Frost Wyrm. This is a very fast mount.' WHERE `ID` = 43810;
UPDATE `coa_client_spell_description` SET `Description` = '召唤或解散拉姆斯登的迅捷战羊。
地面速度 40%、60%、100%。' WHERE `ID` = 43880;
UPDATE `coa_client_spell_description` SET `Description` = '召唤或解散租来的赛跑山羊。
地面速度 40%、60%、100%。' WHERE `ID` = 43883;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Brewfest Ram.' WHERE `ID` = 43899;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Brewfest Ram. This is a very fast mount.' WHERE `ID` = 43900;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Cenarion War Hippogryph mount. This is a very fast mount.' WHERE `ID` = 43927;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Turbo-Charged Flying Machine. Requires 375 engineering skill to ride.' WHERE `ID` = 44151;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Flying Machine. Requires 300 engineering skill to ride.' WHERE `ID` = 44153;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Merciless Nether Drake mount. This is an extremely fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 44317;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a reindeer mount.' WHERE `ID` = 44655;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Merciless Nether Drake mount.' WHERE `ID` = 44744;
UPDATE `coa_client_spell_description` SET `Description` = '召唤或解散一只飞行驯鹿。此坐骑可以飞行。
地面速度 40%、60%、100%。' WHERE `ID` = 44824;
UPDATE `coa_client_spell_description` SET `Description` = '召唤或解散一只飞行驯鹿。此坐骑可以飞行。
地面速度 40%、60%、100%。' WHERE `ID` = 44825;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable turtle. It may be slow, but it gets you off your feet!' WHERE `ID` = 45177;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable X-51 Nether-Rocket mount. This is a very fast mount.' WHERE `ID` = 46197;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable X-51 Nether-Rocket X-TREME mount. This is a very fast mount.' WHERE `ID` = 46199;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Hawkstrider of Kael''thas Sunstrider. This is a very fast mount.' WHERE `ID` = 46628;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Elekk. This is a very fast mount.' WHERE `ID` = 47037;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable magical broom! This mount changes depending on your Riding skill and location.' WHERE `ID` = 47977;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Headless Horseman''s Mount.' WHERE `ID` = 48023;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Headless Horseman''s Mount.' WHERE `ID` = 48024;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Headless Horseman''s steed. This mount changes depending on your Riding skill and location.' WHERE `ID` = 48025;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Black War Elekk. This is a very fast mount.' WHERE `ID` = 48027;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your rideable Acherus Deathcharger. This is a very fast mount.' WHERE `ID` = 48778;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Zhevra. This is a very fast mount.' WHERE `ID` = 48954;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Vengeful Nether Drake mount.' WHERE `ID` = 49193;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses riding mount called Swift Zhevra. This mount changes depending on your Riding skill and location.' WHERE `ID` = 49322;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Brewfest Riding Kodo.' WHERE `ID` = 49378;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Great Brewfest Kodo. This is a very fast mount.' WHERE `ID` = 49379;
UPDATE `coa_client_spell_description` SET `Description` = 'Lead a parade in style.' WHERE `ID` = 49908;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Warp Stalker. This is a very fast mount.' WHERE `ID` = 50281;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Brewfest Kodo.' WHERE `ID` = 50869;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Brewfest ram.' WHERE `ID` = 50870;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses riding mount called Big Battle Bear. This mount changes depending on your Riding skill and location.' WHERE `ID` = 51412;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Headless Horseman''s Mount.' WHERE `ID` = 51617;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Headless Horseman''s Mount.' WHERE `ID` = 51621;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Frost Wyrm Mount. This is a very fast mount. This mount can only be summoned in Outland and Northrend.' WHERE `ID` = 51960;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Winged Steed of the Ebon Blade. This mount can only be summoned in Outland and Northrend. This mount changes speed depending on your Riding skill.' WHERE `ID` = 54726;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Winged Steed of the Ebon Blade. This mount can only be summoned in Outland and Northrend. This mount changes speed depending on your Riding skill.' WHERE `ID` = 54727;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Winged Steed of the Ebon Blade. This mount can only be summoned in Outland and Northrend. This mount changes speed depending on your Riding skill.' WHERE `ID` = 54729;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable White Polar Bear. This is a very fast mount.' WHERE `ID` = 54753;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons a swift spectral gryphon.' WHERE `ID` = 55164;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Amani War Bear. This is a very fast mount.' WHERE `ID` = 55293;
UPDATE `coa_client_spell_description` SET `Description` = 'Rides and parks a badass Mechano-hog. This is a very fast set of wheels.' WHERE `ID` = 55531;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Brutal Nether Drake mount.' WHERE `ID` = 58615;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Brown Steed. This is a very fast mount.' WHERE `ID` = 58819;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Big Blizzard Bear. This mount changes depending on your Riding skill.' WHERE `ID` = 58983;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Big Blizzard Bear.' WHERE `ID` = 58997;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Big Blizzard Bear.' WHERE `ID` = 58999;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Azure Drake. This is a very fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 59567;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Blue Drake. This is a very fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 59568;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Bronze Drake. This is a very fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 59569;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Red Drake. This is a very fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 59570;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Twilight Drake. This is a very fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 59571;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Black Polar Bear. This is a very fast mount.' WHERE `ID` = 59572;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Brown Polar Bear. This is a very fast mount.' WHERE `ID` = 59573;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Black Drake. This is a very fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 59650;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Black War Mammoth. This is a very fast mount.' WHERE `ID` = 59785;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Black War Mammoth. This is a very fast mount.' WHERE `ID` = 59788;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Wooly Mammoth. This is a very fast mount.' WHERE `ID` = 59791;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Wooly Mammoth. This is a very fast mount.' WHERE `ID` = 59793;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Ice Mammoth. This is a very fast mount.' WHERE `ID` = 59797;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Ice Mammoth. This is a very fast mount.' WHERE `ID` = 59799;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Grand Ice Mammoth. This is a very fast mount that can carry 3 passengers.' WHERE `ID` = 59802;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Grand Ice Mammoth. This is a very fast mount that can carry 3 passengers.' WHERE `ID` = 59804;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Red Proto-Drake. This is a very fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 59961;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Black Proto-Drake. This is an extremely fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 59976;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Blue Proto-Drake.' WHERE `ID` = 59996;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Time-Lost Proto-Drake. This is a very fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 60002;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Plagued Proto-Drake. This is an extremely fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 60021;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Violet Proto-Drake. This is a very fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 60024;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 60025;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable armored brown bear. This is a very fast mount.' WHERE `ID` = 60114;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable armored brown bear. This is a very fast mount.' WHERE `ID` = 60116;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable black war bear.' WHERE `ID` = 60118;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable black war bear.' WHERE `ID` = 60119;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons a Loaner Wind Rider mount. This is not a very fast mount.' WHERE `ID` = 60120;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Grand Caravan Mammoth. This is a very fast mount that can carry 3 passengers and vendors.' WHERE `ID` = 60136;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Grand Caravan Mammoth. This is a very fast mount that can carry 3 passengers and vendors.' WHERE `ID` = 60140;
UPDATE `coa_client_spell_description` SET `Description` = 'Rides and parks a rockin'' Mekgineer''s Chopper. This is a very fast set of wheels.' WHERE `ID` = 60424;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Armored Snowy Gryphon mount. This is a very fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 61229;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Armored Blue Wind Rider mount. This is a very fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 61230;
UPDATE `coa_client_spell_description` SET `Description` = 'A swift magic broom! This is a very fast mount.' WHERE `ID` = 61289;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Green Proto-Drake. This is a very fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 61294;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Magnificent Flying Carpet mount. This is a very fast mount.' WHERE `ID` = 61309;
UPDATE `coa_client_spell_description` SET `Description` = 'Calls forth the Traveler''s Tundra Mammoth, complete with two buddies! This is a very fast mammoth!' WHERE `ID` = 61425;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Swift Mooncloth Carpet. This is a very fast rug. Can only be used in Outland and Northrend. Requires 450 skill in tailoring to ride.' WHERE `ID` = 61442;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Swift Shadoweave Carpet. This is a very fast rug. Can only be used in Outland and Northrend. Requires 450 skill in tailoring to ride.' WHERE `ID` = 61444;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Swift Spellfire Carpet. This is a very fast rug. Can only be used in Outland and Northrend. Requires 450 skill in tailoring to ride.' WHERE `ID` = 61446;
UPDATE `coa_client_spell_description` SET `Description` = 'Calls forth the Traveler''s Tundra Mammoth, complete with two buddies! This is a very fast mammoth!' WHERE `ID` = 61447;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Flying Carpet mount. This is a very fast mount.' WHERE `ID` = 61451;
UPDATE `coa_client_spell_description` SET `Description` = 'Calls forth the Grand Black War Mammoth! This is a very fast mammoth! Allows two passengers to board that are in the same group as the driver.' WHERE `ID` = 61465;
UPDATE `coa_client_spell_description` SET `Description` = 'Calls forth the Grand Black War Mammoth! This is a very fast mammoth! Allows two passengers to board that are in the same group as the driver.' WHERE `ID` = 61467;
UPDATE `coa_client_spell_description` SET `Description` = 'Calls forth the Grand Ice Mammoth! This is a very fast mammoth! Allows two passengers to board that are in the same group as the driver.' WHERE `ID` = 61469;
UPDATE `coa_client_spell_description` SET `Description` = 'Calls forth the Grand Ice Mammoth! This is a very fast mammoth! Allows two passengers to board that are in the same group as the driver.' WHERE `ID` = 61470;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 61996;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 61997;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Black Dragonhawk Mount. This is a very fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 62048;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Stormwind Steed. This is a very fast mount.' WHERE `ID` = 63232;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Darkspear Raptor. This is a very fast mount.' WHERE `ID` = 63635;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Ironforge Ram. This is a very fast mount.' WHERE `ID` = 63636;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Darnassian Nightsaber. This is a very fast mount.' WHERE `ID` = 63637;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Gnomeregan Mechanostrider. This is a very fast mount.' WHERE `ID` = 63638;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Exodar Elekk. This is a very fast mount.' WHERE `ID` = 63639;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Orgrimmar Wolf. This is a very fast mount.' WHERE `ID` = 63640;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Thunder Bluff Kodo. This is a very fast mount.' WHERE `ID` = 63641;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Silvermoon Hawkstrider. This is a very fast mount.' WHERE `ID` = 63642;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Forsaken Warhorse. This is a very fast mount.' WHERE `ID` = 63643;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable mechanical gnome head. This is a very fast construction. This construction can only be summoned in Outland or Northrend.' WHERE `ID` = 63796;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Argent Hippogryph mount. This is a very fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 63844;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Ironbound Proto-Drake. This is an extremely fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 63956;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Rusted Proto-Drake. This is an extremely fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 63963;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Blue Skeletal Warhorse. This is a very fast mount.' WHERE `ID` = 64656;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable White Kodo.' WHERE `ID` = 64657;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Black Wolf.' WHERE `ID` = 64658;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Venomhide Ravasaur. This is a very fast mount.' WHERE `ID` = 64659;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Loaned Gryphon mount. This mount can only be summoned in the Storm Peaks, Icecrown and Sholazar Basin.' WHERE `ID` = 64681;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Sea Turtle. This mount can''t move very quickly on land, but she''s a great swimmer.

Due to her calm and steady nature, swim speed is not affected by effects that increase or decrease mount speed.' WHERE `ID` = 64731;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Loaned Wind Rider mount. This mount can only be summoned in the Storm Peaks, Icecrown and Sholazar Basin.' WHERE `ID` = 64761;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Deadly Gladiator''s Frost Wyrm mount. This is an extremely fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 64927;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Black Skeletal Horse.' WHERE `ID` = 64977;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Big Blizzard Bear.' WHERE `ID` = 64992;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Big Blizzard Bear.' WHERE `ID` = 64993;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Furious Gladiator''s Frost Wyrm mount. This is an extremely fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 65439;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Great Red Elekk. This is a very fast mount.' WHERE `ID` = 65637;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Moonsaber. This is a very fast mount.' WHERE `ID` = 65638;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift red Hawkstrider. This is a very fast mount.' WHERE `ID` = 65639;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Gray Steed. This is a very fast mount.' WHERE `ID` = 65640;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Great Golden Kodo. This is a very fast mount.' WHERE `ID` = 65641;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Turbostrider. This is a very fast mount.' WHERE `ID` = 65642;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Violet Ram. This is a very fast mount.' WHERE `ID` = 65643;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Purple Raptor. This is a very fast mount.' WHERE `ID` = 65644;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable White Skeletal Warhorse. This is a very fast mount.' WHERE `ID` = 65645;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Burgundy Wolf. This is a very fast mount.' WHERE `ID` = 65646;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Magic Rooster. No, seriously. This is a very fast mount.' WHERE `ID` = 65917;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Silver Covenant Hippogryph mount. This is a very fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 66087;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Sunreaver Dragonhawk mount. This is a very fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 66088;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Quel''dorei Steed. This is a very fast mount.' WHERE `ID` = 66090;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Sunreaver Hawkstrider. This is a very fast mount.' WHERE `ID` = 66091;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses riding mount called Magic Rooster. This mount changes depending on your Riding skill and location.' WHERE `ID` = 66122;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Magic Rooster. No, seriously. This is a very fast mount.' WHERE `ID` = 66123;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Magic Rooster. No, seriously. This is a very fast mount.' WHERE `ID` = 66124;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Ochre Skeletal Warhorse. This is a very fast mount.' WHERE `ID` = 66846;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Striped Dawnsaber.' WHERE `ID` = 66847;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons an Argent Charger, which serves as a mount. This is a very fast mount.' WHERE `ID` = 66906;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons an Argent Warhorse, which serves as a mount.' WHERE `ID` = 66907;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Relentless Gladiator''s Frost Wyrm mount. This is an extremely fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 67336;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Argent Warhorse. This is a very fast mount.' WHERE `ID` = 67466;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Horde Wolf. This is a very fast mount.' WHERE `ID` = 68056;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Alliance Steed. This is a very fast mount.' WHERE `ID` = 68057;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Crusader''s White Warhorse. This is a very fast mount.' WHERE `ID` = 68187;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Crusader''s Black Warhorse. This is a very fast mount.' WHERE `ID` = 68188;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Little White Stallion. This mount''s speed changes depending on your Riding skill.' WHERE `ID` = 68768;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Little Ivory Raptor. This mount''s speed changes depending on your Riding skill.' WHERE `ID` = 68769;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 69395;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Big Love Rocket. This mount changes depending on your Riding skill and location.' WHERE `ID` = 71342;
UPDATE `coa_client_spell_description` SET `Description` = '召唤或解散爱情火箭。
地面速度 40%、60%、100%。' WHERE `ID` = 71343;
UPDATE `coa_client_spell_description` SET `Description` = '召唤或解散爱情火箭。
地面速度 40%、60%、100%。' WHERE `ID` = 71344;
UPDATE `coa_client_spell_description` SET `Description` = '召唤或解散爱情火箭。
地面速度 40%、60%、100%。' WHERE `ID` = 71345;
UPDATE `coa_client_spell_description` SET `Description` = '召唤或解散爱情火箭。此坐骑可以飞行。
地面速度 40%、60%、100%。' WHERE `ID` = 71346;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 71347;
UPDATE `coa_client_spell_description` SET `Description` = '召唤或解散爱情火箭。此坐骑可以飞行。
地面速度 40%、60%、100%。' WHERE `ID` = 71349;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Wrathful Gladiator''s Frost Wyrm mount. This is an extremely fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 71810;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Invincible.' WHERE `ID` = 72281;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Invincible.' WHERE `ID` = 72282;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Invincible.' WHERE `ID` = 72283;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Invincible.' WHERE `ID` = 72284;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the flying undead horse Invincible. This mount changes depending on your Riding skill and location.' WHERE `ID` = 72286;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Icebound Frostbrood Vanquisher. This is an extremely fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 72807;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Bloodbathed Frostbrood Vanquisher. This is an extremely fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 72808;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your rideable Crimson Deathcharger. This is a very fast mount.' WHERE `ID` = 73313;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Blazing Hippogryph.' WHERE `ID` = 74854;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Blazing Hippogryph.' WHERE `ID` = 74855;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Blazing Hippogryph. This mount changes depending on your Riding skill.' WHERE `ID` = 74856;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Wooly White Rhino. This is a very fast mount.' WHERE `ID` = 74918;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Magnificent Flying Carpet. This is a very fast rug. Can only be used in Outland and Northrend. Requires 425 skill in tailoring to ride.' WHERE `ID` = 75387;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Frosty Flying Carpet. This is a very fast rug. Can only be used in Outland and Northrend. Requires 425 skill in tailoring to ride.' WHERE `ID` = 75596;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Celestial Steed.

This mount changes depending on your Riding skill and location.' WHERE `ID` = 75614;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Celestial Steed.' WHERE `ID` = 75617;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Celestial Steed.' WHERE `ID` = 75618;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Celestial Steed.' WHERE `ID` = 75619;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Celestial Steed.' WHERE `ID` = 75620;
UPDATE `coa_client_spell_description` SET `Description` = '召唤或解散 X-53 型观光火箭。此坐骑可以飞行。
地面速度 40%、60%、100%。' WHERE `ID` = 75957;
UPDATE `coa_client_spell_description` SET `Description` = '召唤或解散 X-53 型观光火箭。此坐骑可以飞行。
地面速度 40%、60%、100%。' WHERE `ID` = 75972;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons an X-53 Touring Rocket. This two-passenger mount''s speed depends upon your riding skill.' WHERE `ID` = 75973;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Celestial Steed.' WHERE `ID` = 76153;
UPDATE `coa_client_spell_description` SET `Description` = '召唤或解散 X-53 型观光火箭。此坐骑可以飞行。
地面速度 40%、60%、100%。' WHERE `ID` = 76154;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Phosphorescent Stone Drake.' WHERE `ID` = 79010;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Phosphorescent Stone Drake.' WHERE `ID` = 79015;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Phosphorescent Stone Drake.' WHERE `ID` = 79019;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 79020;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 79021;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felblaze Infernal.' WHERE `ID` = 79024;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felblaze Infernal.' WHERE `ID` = 79025;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felblaze Infernal.' WHERE `ID` = 79026;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 79035;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 79036;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Coldflame Infernal.' WHERE `ID` = 79040;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Coldflame Infernal.' WHERE `ID` = 79041;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Coldflame Infernal.' WHERE `ID` = 79042;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Coldflame Infernal.' WHERE `ID` = 79043;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Coldflame Infernal.' WHERE `ID` = 79044;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Frostshard Infernal.' WHERE `ID` = 79045;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Frostshard Infernal.' WHERE `ID` = 79046;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Frostshard Infernal.' WHERE `ID` = 79047;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 79048;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 79049;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Flarecore Infernal.' WHERE `ID` = 79050;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Flarecore Infernal.' WHERE `ID` = 79051;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Flarecore Infernal.' WHERE `ID` = 79053;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 79054;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 79056;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Hellfire Infernal.' WHERE `ID` = 79059;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Hellfire Infernal.' WHERE `ID` = 79064;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Hellfire Infernal.' WHERE `ID` = 79067;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 79068;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 79069;
UPDATE `coa_client_spell_description` SET `Description` = 'Magic Resistance to all elements increased by $s1.' WHERE `ID` = 80023;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tyrael''s Charger.' WHERE `ID` = 83102;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tyrael''s Charger.' WHERE `ID` = 83103;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tyrael''s Charger.' WHERE `ID` = 83104;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 83105;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 83106;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Prestigious Bloodforged Courser.' WHERE `ID` = 84194;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Prestigious Bloodforged Courser.' WHERE `ID` = 84196;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Prestigious Bloodforged Courser.' WHERE `ID` = 84197;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 84198;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 84199;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Crimson Skyblazer.' WHERE `ID` = 84279;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Crimson Skyblazer.' WHERE `ID` = 84280;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Crimson Skyblazer.' WHERE `ID` = 84281;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 84282;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 84283;
UPDATE `coa_client_spell_description` SET `Description` = 'Returns you to the entrance of the Orgrimmar.' WHERE `ID` = 84288;
UPDATE `coa_client_spell_description` SET `Description` = 'Returns you to the entrance of the Stormwind.' WHERE `ID` = 84289;
UPDATE `coa_client_spell_description` SET `Description` = 'Any death while in the open world with High-Risk Mode active will cause you to drop equipped gear, or Fel Com gold if your gear is insured, and items from your bag.

Enables High-Risk Open World PvP and grants 15% increased experience for killing Creatures or Players in the Open World. You cannot use flying mounts in High-Risk.

Allows you to loot new crafting materials, Bloodforged PvP gear, and Marks of War from the open world, and allows you to interact with Hidden Caches and Beast Nests.

Can only be cast while in a rested area!' WHERE `ID` = 84421;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Darkmoon Dirigible.' WHERE `ID` = 84794;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Darkmoon Dirigible.' WHERE `ID` = 84795;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Darkmoon Dirigible.' WHERE `ID` = 84796;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 84797;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 84798;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91611;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91612;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91613;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91614;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91616;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91617;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91618;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91619;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91620;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91621;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91622;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91623;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91624;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91625;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91626;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91627;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91628;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91629;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91657;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91659;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91660;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Spider.' WHERE `ID` = 91661;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91662;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91663;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Spider.' WHERE `ID` = 91664;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91665;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91666;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91667;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91668;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91669;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91670;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91671;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91672;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91673;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91674;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91675;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91676;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91677;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91678;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91679;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91680;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91681;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91683;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91685;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91686;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91687;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91688;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91689;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91690;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91691;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91692;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91693;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91694;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91695;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91696;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91697;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91698;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91699;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91700;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91701;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91702;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91703;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91704;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91705;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91709;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91711;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91712;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91713;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91714;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91715;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91716;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91717;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91718;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91719;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91720;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91721;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Amber Ardenmoth.' WHERE `ID` = 91727;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Duskflutter Ardenmoth.' WHERE `ID` = 91728;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Silky Shimmermoth.' WHERE `ID` = 91729;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vibrant Flutterwing.' WHERE `ID` = 91730;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91731;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91732;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91733;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91735;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91737;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91738;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91739;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91740;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91741;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91742;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91743;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91744;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91745;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91746;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91747;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91749;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 91750;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Dark Iron Hound.' WHERE `ID` = 91929;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Viridian Phase-Hunter.' WHERE `ID` = 91930;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Wandering Ancient Winter.' WHERE `ID` = 91931;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Wandering Ancient Summer.' WHERE `ID` = 91932;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Wandering Ancient Spring.' WHERE `ID` = 91933;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Wandering Ancient Fall.' WHERE `ID` = 91934;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Wandering Ancient Spring.' WHERE `ID` = 91936;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Wandering Ancient Summer.' WHERE `ID` = 91937;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Wandering Ancient Fall.' WHERE `ID` = 91938;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Wandering Ancient Winter.' WHERE `ID` = 91939;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Acid Belcher.' WHERE `ID` = 92445;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Biletooth Gnasher.' WHERE `ID` = 92446;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Crimson Slavermaw.' WHERE `ID` = 92449;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Vile Fiend.' WHERE `ID` = 92450;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 92497;
UPDATE `coa_client_spell_description` SET `Description` = 'Right Click to summon and dismiss your companion. Cannot be summoned in High-Risk Open World.' WHERE `ID` = 93417;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Gorm (Alliance).' WHERE `ID` = 93529;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Gorm (Horde).' WHERE `ID` = 93530;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Snail (Alliance).' WHERE `ID` = 93555;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Snail (Horde).' WHERE `ID` = 93556;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Wolf (Green).' WHERE `ID` = 93711;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Wolf (Orange).' WHERE `ID` = 93712;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Wolf (Purple).' WHERE `ID` = 93713;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Amber Ardenmoth.' WHERE `ID` = 93731;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Amber Ardenmoth.' WHERE `ID` = 93732;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Amber Ardenmoth.' WHERE `ID` = 93733;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Amber Ardenmoth.' WHERE `ID` = 93734;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Duskflutter Ardenmoth.' WHERE `ID` = 93735;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Duskflutter Ardenmoth.' WHERE `ID` = 93736;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Duskflutter Ardenmoth.' WHERE `ID` = 93737;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Duskflutter Ardenmoth.' WHERE `ID` = 93738;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Silky Shimmermoth.' WHERE `ID` = 93741;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Silky Shimmermoth.' WHERE `ID` = 93742;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Silky Shimmermoth.' WHERE `ID` = 93743;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Silky Shimmermoth.' WHERE `ID` = 93744;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vibrant Flutterwing.' WHERE `ID` = 93745;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vibrant Flutterwing.' WHERE `ID` = 93746;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vibrant Flutterwing.' WHERE `ID` = 93747;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vibrant Flutterwing.' WHERE `ID` = 93748;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Armored Frostboar.' WHERE `ID` = 93872;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Darkfang Warboar.' WHERE `ID` = 93873;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Palestrike Warboar.' WHERE `ID` = 93874;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Redsmoke Warboar.' WHERE `ID` = 93875;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sorceryhoof Warboar.' WHERE `ID` = 93876;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Frostbite Warboar.' WHERE `ID` = 93877;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Stonehide Warboar.' WHERE `ID` = 93878;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Umberhoof Warboar.' WHERE `ID` = 93879;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Demonhide Warboar.' WHERE `ID` = 93880;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Trained Rocktusk.' WHERE `ID` = 93881;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Great Greytusk.' WHERE `ID` = 93882;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wild Goretusk.' WHERE `ID` = 93883;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Oakhide Warboar.' WHERE `ID` = 93884;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious Skyflayer (Alliance).' WHERE `ID` = 93909;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious Skyflayer (Alliance).' WHERE `ID` = 93910;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious Skyflayer (Alliance).' WHERE `ID` = 93911;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious Skyflayer (Alliance).' WHERE `ID` = 93912;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious Skyflayer (Alliance).' WHERE `ID` = 93913;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious Skyflayer (Horde).' WHERE `ID` = 93915;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious Skyflayer (Horde).' WHERE `ID` = 93916;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious Skyflayer (Horde).' WHERE `ID` = 93917;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious Skyflayer (Horde).' WHERE `ID` = 93918;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious Skyflayer (Horde).' WHERE `ID` = 93919;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious Kaldorei Warsaber.' WHERE `ID` = 94766;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious Nightwing Kaldorei Warsaber.' WHERE `ID` = 94767;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Turtle (Alliance).' WHERE `ID` = 94768;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Turtle (Horde).' WHERE `ID` = 94769;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious Gilnean Warhorse.' WHERE `ID` = 94770;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious Skeletal Warhorse.' WHERE `ID` = 94771;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious Black Bonesteed.' WHERE `ID` = 94772;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious White Skeletal Warhorse.' WHERE `ID` = 94773;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious Warstalker (Horde).' WHERE `ID` = 94774;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Mechanostrider.' WHERE `ID` = 94775;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Basilisk (Alliance).' WHERE `ID` = 94776;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Basilisk (Horde).' WHERE `ID` = 94777;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Croaker (Horde).' WHERE `ID` = 94778;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Croaker (Alliance).' WHERE `ID` = 94779;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Elekk.' WHERE `ID` = 94780;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Fox (Alliance).' WHERE `ID` = 94781;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Fox (Horde).' WHERE `ID` = 94782;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Kodo.' WHERE `ID` = 94783;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Ram.' WHERE `ID` = 94784;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Scorpion.' WHERE `ID` = 94785;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Steed (Blue).' WHERE `ID` = 94786;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Steed (Cooper).' WHERE `ID` = 94787;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Steed (Red).' WHERE `ID` = 94788;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Steed (Silver).' WHERE `ID` = 94789;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious Warstalker (Alliance).' WHERE `ID` = 94790;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Trike.' WHERE `ID` = 94791;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious Warstrider.' WHERE `ID` = 94792;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Dreamtalon (Horde).' WHERE `ID` = 94793;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Dreamtalon (Alliance).' WHERE `ID` = 94794;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Moonblast (Alliance).' WHERE `ID` = 94795;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Moonblast (Horde).' WHERE `ID` = 94796;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Horde Vicious War Spider (Red).' WHERE `ID` = 94797;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Horde Vicious War Spider (Blue).' WHERE `ID` = 94798;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Horde Vicious War Spider (Black).' WHERE `ID` = 94799;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Alliance Vicious War Spider (Brown).' WHERE `ID` = 94800;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Alliance Vicious War Spider (Black).' WHERE `ID` = 94801;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Flametalon of Alysrazor. This is a very fast mount.' WHERE `ID` = 101542;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Vicious War Raptor. This is a very fast mount.' WHERE `ID` = 102015;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 102107;
UPDATE `coa_client_spell_description` SET `Description` = 'Transforms the caster into a Red Snail.' WHERE `ID` = 102115;
UPDATE `coa_client_spell_description` SET `Description` = 'Transforms the caster into a Blue Snail.' WHERE `ID` = 102116;
UPDATE `coa_client_spell_description` SET `Description` = 'Transforms the caster into a Brown Snail.' WHERE `ID` = 102117;
UPDATE `coa_client_spell_description` SET `Description` = 'Transforms the caster into a Purple Snail.' WHERE `ID` = 102118;
UPDATE `coa_client_spell_description` SET `Description` = 'Emits a high frequency sound, forcing a silithid tank to burrow out from its home beneath the Temple of Ahn''Qiraj. The silithid is obedient to the summoner. Any hostile action towards the rider forces the tank underground.' WHERE `ID` = 102146;
UPDATE `coa_client_spell_description` SET `Description` = 'Emits a high frequency sound, forcing a silithid tank to burrow out from its home beneath the Temple of Ahn''Qiraj. The silithid is obedient to the summoner. Any hostile action towards the rider forces the tank underground.' WHERE `ID` = 102147;
UPDATE `coa_client_spell_description` SET `Description` = 'Emits a high frequency sound, forcing a silithid tank to burrow out from its home beneath the Temple of Ahn''Qiraj. The silithid is obedient to the summoner. Any hostile action towards the rider forces the tank underground.' WHERE `ID` = 102148;
UPDATE `coa_client_spell_description` SET `Description` = 'Emits a high frequency sound, forcing a silithid tank to burrow out from its home beneath the Temple of Ahn''Qiraj. The silithid is obedient to the summoner. Any hostile action towards the rider forces the tank underground.' WHERE `ID` = 102149;
UPDATE `coa_client_spell_description` SET `Description` = 'Emits a high frequency sound, forcing a silithid tank to burrow out from its home beneath the Temple of Ahn''Qiraj. The silithid is obedient to the summoner. Any hostile action towards the rider forces the tank underground.' WHERE `ID` = 102246;
UPDATE `coa_client_spell_description` SET `Description` = 'Emits a high frequency sound, forcing a silithid tank to burrow out from its home beneath the Temple of Ahn''Qiraj. The silithid is obedient to the summoner. Any hostile action towards the rider forces the tank underground.' WHERE `ID` = 102247;
UPDATE `coa_client_spell_description` SET `Description` = 'Emits a high frequency sound, forcing a silithid tank to burrow out from its home beneath the Temple of Ahn''Qiraj. The silithid is obedient to the summoner. Any hostile action towards the rider forces the tank underground.' WHERE `ID` = 102248;
UPDATE `coa_client_spell_description` SET `Description` = 'Emits a high frequency sound, forcing a silithid tank to burrow out from its home beneath the Temple of Ahn''Qiraj. The silithid is obedient to the summoner. Any hostile action towards the rider forces the tank underground.' WHERE `ID` = 102249;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vengeful Nether Drake.' WHERE `ID` = 103066;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vengeful Nether Drake.' WHERE `ID` = 103067;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vengeful Nether Drake.' WHERE `ID` = 103068;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vengeful Nether Drake.' WHERE `ID` = 103069;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Brutal Nether Drake.' WHERE `ID` = 103070;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Brutal Nether Drake.' WHERE `ID` = 103071;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Brutal Nether Drake.' WHERE `ID` = 103072;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Brutal Nether Drake.' WHERE `ID` = 103073;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Arktos.' WHERE `ID` = 103074;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 113003;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Amani War Bear. This is a very fast mount.' WHERE `ID` = 143688;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Ironclad War Wolf. This mount changes depending on your Riding skill and location.' WHERE `ID` = 170013;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Ironclad War Wolf. This mount changes depending on your Riding skill and location.' WHERE `ID` = 170014;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Ironclad War Wolf. This mount changes depending on your Riding skill and location.' WHERE `ID` = 170015;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Flametouched Raven. This mount changes depending on your Riding skill and location.' WHERE `ID` = 170016;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Flametouched Raven.' WHERE `ID` = 170017;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Flametouched Raven.' WHERE `ID` = 170018;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Frostcharger. This mount changes depending on your Riding skill and location.' WHERE `ID` = 170019;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Frostcharger.' WHERE `ID` = 170020;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Frostcharger.' WHERE `ID` = 170021;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the White Deathcharger. This mount changes depending on your Riding skill and location.' WHERE `ID` = 170022;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses White Deathcharger.' WHERE `ID` = 170023;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses White Deathcharger.' WHERE `ID` = 170024;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Vicious War Lion. This mount changes depending on your Riding skill and location.' WHERE `ID` = 170025;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Vicious War Lion.' WHERE `ID` = 170026;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Vicious War Lion.' WHERE `ID` = 170027;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Prestigious War Horse. This mount changes depending on your Riding skill and location.' WHERE `ID` = 170028;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Prestigious War Horse.' WHERE `ID` = 170029;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Prestigious War Horse.' WHERE `ID` = 170030;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Prestigious War Wolf. This mount changes depending on your Riding skill and location.' WHERE `ID` = 170031;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Prestigious War Wolf.' WHERE `ID` = 170032;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Prestigious War Wolf.' WHERE `ID` = 170033;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Gilded Ravasaur. This mount changes depending on your Riding skill and location.' WHERE `ID` = 170034;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Gilded Ravasaur.' WHERE `ID` = 170035;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Gilded Ravasaur.' WHERE `ID` = 170036;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Undead Ravasaur. This mount changes depending on your Riding skill and location.' WHERE `ID` = 170037;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Undead Ravasaur.' WHERE `ID` = 170038;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Undead Ravasaur.' WHERE `ID` = 170039;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Gurubashi Blood Raptor. This mount changes depending on your Riding skill and location.' WHERE `ID` = 170040;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Gurubashi Blood Raptor.' WHERE `ID` = 170041;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Gurubashi Blood Raptor.' WHERE `ID` = 170042;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Cataclysmic Gladiator''s Twilight Drake mount.' WHERE `ID` = 170043;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Demonic Gladiator''s Storm Dragon mount.' WHERE `ID` = 170045;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Blue Vicious War Mechanostrider.' WHERE `ID` = 200734;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Black Vicious War Mechanostrider.' WHERE `ID` = 200735;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Red Vicious War Mechanostrider.' WHERE `ID` = 200736;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Amani War Bear. This is a very fast mount.' WHERE `ID` = 243688;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mystic Dreamrunner.

"When riding this mount, your thoughts often wander to far-off places."' WHERE `ID` = 254075;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mystic Dreamrunner.

"When riding this mount, your thoughts often wander to far-off places."' WHERE `ID` = 254076;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mystic Dreamrunner.

"When riding this mount, your thoughts often wander to far-off places."' WHERE `ID` = 254077;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [ph]' WHERE `ID` = 255835;
UPDATE `coa_client_spell_description` SET `Description` = 'Leap upon a divine steed, increasing your movement speed by $280260s2% and causing you to trample nearby enemies for ${$280261m3+$280261ppl3+$AP*.2+$sph*.4} Holy damage and slow their movement speed by $280264s1% for $280264d, every $280261t3 sec for $d.

Casting spells or abilities will end this effect early.' WHERE `ID` = 280262;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Gran Oso Polar Bailarin, es muy veloz.' WHERE `ID` = 286738;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Minas Rocket, es una montura unica y veloz.' WHERE `ID` = 286739;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Vaina de carreras, es una montura especial que solo los Ganadores de un Gran Prix podran llevar fuera de los circuitos.' WHERE `ID` = 286740;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Caballito de Mar Aguamarina. Es una montura muy rapida bajo el agua.' WHERE `ID` = 286741;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Caballito de Mar Azur. Es una montura muy rapida bajo el agua.' WHERE `ID` = 286742;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Caballito de Mar Esmeralda. Es una montura muy rapida bajo el agua.' WHERE `ID` = 286743;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Caballito de Mar Dorado. Es una montura muy rapida bajo el agua.' WHERE `ID` = 286744;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Caballito de Mar Amatista. Es una montura muy rapida bajo el agua.' WHERE `ID` = 286745;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Caballito de Mar Obsidiana. Es una montura muy rapida bajo el agua.' WHERE `ID` = 286746;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Caballito de los 7 Mares Ambar. Es una montura extremadamente rapida bajo el agua.' WHERE `ID` = 286747;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Caballito de los 7 Mares Atrigrado. Es una montura extremadamente rapida bajo el agua.' WHERE `ID` = 286748;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Oso Espectral. Es una montura extremadamente veloz.' WHERE `ID` = 286749;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Oso Espectral Dorado. Es una montura extremadamente veloz.' WHERE `ID` = 286750;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Camello marron de montar, es una montura veloz' WHERE `ID` = 286751;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Camello de montar gris, es una montura veloz' WHERE `ID` = 286752;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Camello de montar canela, es una montura veloz' WHERE `ID` = 286753;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Camello de montar blanco, es una montura veloz' WHERE `ID` = 286754;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Corcel de Guerra Majestuoso, es una montura veloz' WHERE `ID` = 286755;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Corcel de Guerra Glorioso, es una montura veloz' WHERE `ID` = 286756;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Corcel de Guerra Valeroso, es una montura veloz' WHERE `ID` = 286757;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Corcel de Guerra Victorioso, es una montura veloz' WHERE `ID` = 286758;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Lobo de Guerra Victorioso, es una montura veloz' WHERE `ID` = 286759;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Lobo de Guerra Valeroso, es una montura veloz' WHERE `ID` = 286760;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Lobo de Guerra Glorioso, es una montura veloz' WHERE `ID` = 286761;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Lobo de Guerra Majestuoso, es una montura veloz' WHERE `ID` = 286762;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Hell Bike de SoulAssassin, es extremadamente veloz.' WHERE `ID` = 286763;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Hot Rod Turboalimentado, esta montura de 3 pasajeros es extremadamente veloz.' WHERE `ID` = 286764;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Turbo Triciclo Goblin, es una montura veloz.' WHERE `ID` = 286765;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Triciclo Goblin, es una montura veloz.' WHERE `ID` = 286766;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Alma de los Aspectos, es extremadamente veloz.' WHERE `ID` = 286767;
UPDATE `coa_client_spell_description` SET `Description` = 'Emite un sonido de alta frecuencia que obliga a un tanque silítido a salir del lugar en el que habita situado bajo el Templo de Ahn\\''Qiraj. El tanque silítido obedece a quien lo ha invocado y se puede utilizar como montura en el Todo el mundo Fumetas. Por sus caracteristicas unicas, es capaz de alcanzar grandes velocidades.' WHERE `ID` = 286768;
UPDATE `coa_client_spell_description` SET `Description` = 'Emite un sonido de alta frecuencia que obliga a un tanque silítido a salir del lugar en el que habita situado bajo el Templo de Ahn\\''Qiraj. El tanque silítido obedece a quien lo ha invocado y se puede utilizar como montura en el Todo el mundo Fumetas. Por sus caracteristicas unicas, es capaz de alcanzar grandes velocidades.' WHERE `ID` = 286769;
UPDATE `coa_client_spell_description` SET `Description` = 'Emite un sonido de alta frecuencia que obliga a un tanque silítido a salir del lugar en el que habita situado bajo el Templo de Ahn\\''Qiraj. El tanque silítido obedece a quien lo ha invocado y se puede utilizar como montura en el Todo el mundo Fumetas. Por sus caracteristicas unicas, es capaz de alcanzar grandes velocidades.' WHERE `ID` = 286770;
UPDATE `coa_client_spell_description` SET `Description` = 'Emite un sonido de alta frecuencia que obliga a un tanque silítido a salir del lugar en el que habita situado bajo el Templo de Ahn\\''Qiraj. El tanque silítido obedece a quien lo ha invocado y se puede utilizar como montura en el Todo el mundo Fumetas. Por sus caracteristicas unicas, es capaz de alcanzar grandes velocidades.' WHERE `ID` = 286771;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Raptor Esqueletico de Marfil, es una montura muy veloz.' WHERE `ID` = 286772;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Raptor Esqueletico Fosil, es una montura muy veloz.' WHERE `ID` = 286773;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Raptor Esqueletico Vil, es una montura muy veloz.' WHERE `ID` = 286774;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Raptor Esqueletico Oscuro, es una montura muy veloz.' WHERE `ID` = 286775;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Raptor Esqueletico Esmeralda, es una montura muy veloz.' WHERE `ID` = 286776;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Raptor Esqueletico Ambar, es una montura muy veloz.' WHERE `ID` = 286777;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Raptor Esqueletico Rubi, es una montura extremadamente veloz.' WHERE `ID` = 286778;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Raptor Esqueletico Polar, es una montura extremadamente veloz.' WHERE `ID` = 286779;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Sable del Asedio, es extremadamente veloz.' WHERE `ID` = 286780;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Hyena del Asedio, es extremadamente veloz.' WHERE `ID` = 286781;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Tanque de Asedio Qiraji Ambar, es muy veloz.' WHERE `ID` = 286782;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Tanque de Asedio Qiraji Oscuro, es muy veloz.' WHERE `ID` = 286783;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Tanque de Asedio Qiraji Esmeralda, es muy veloz.' WHERE `ID` = 286784;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Tanque de Asedio Qiraji de Lava, es muy veloz.' WHERE `ID` = 286785;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Tortugon Esmeralda. Es una montura muy rapida bajo el agua.' WHERE `ID` = 286786;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Tortugon Sedimentario. Es una montura muy rapida bajo el agua.' WHERE `ID` = 286787;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Tortugon Ambar. Es una montura muy rapida bajo el agua.' WHERE `ID` = 286788;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Tortugon Selvatico. Es una montura muy rapida bajo el agua.' WHERE `ID` = 286789;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Tortugon de Azufre. Es una montura extremadamente rapida bajo el agua.' WHERE `ID` = 286790;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Tortugon Exotico. Es una montura extremadamente rapida bajo el agua.' WHERE `ID` = 286791;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Saltacharcos Azur. Es una montura muy rapida bajo el agua.' WHERE `ID` = 286792;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Saltacharcos Turquesa. Es una montura muy rapida bajo el agua.' WHERE `ID` = 286793;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Saltacharcos Oscuro. Es una montura muy rapida bajo el agua.' WHERE `ID` = 286794;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Saltacharcos Elemental. Es una montura muy rapida bajo el agua.' WHERE `ID` = 286795;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Saltacharcos Vil. Es una montura extremadamente rapida bajo el agua.' WHERE `ID` = 286796;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira al Draco de las Sombras Cromatico, es una montura extremadamente veloz.' WHERE `ID` = 286797;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Rojo, es una montura veloz y mitica de los mundos Vendetta.' WHERE `ID` = 286798;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Rojo Irradiado, es una montura bastante veloz y mitica de los mundos Vendetta.' WHERE `ID` = 286799;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka de Lava, es una montura muy veloz y mitica de los mundos Vendetta.' WHERE `ID` = 286800;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Crepuscular, es una montura extremadamente veloz y mitica de los mundos Vendetta.' WHERE `ID` = 286801;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Amarillo, es una montura veloz y mitica de los mundos Vendetta.' WHERE `ID` = 286802;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Amarillo Irradiado, es una montura bastante veloz y mitica de los mundos Vendetta.' WHERE `ID` = 286803;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka del Bucanero, es una montura muy veloz y mitica de los mundos Vendetta.' WHERE `ID` = 286804;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Pirata, es una montura extremadamente veloz y mitica de los mundos Vendetta.' WHERE `ID` = 286805;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Naranja, es una montura veloz y mitica de los mundos Vendetta.' WHERE `ID` = 286806;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Naranja Irradiado, es una montura bastante veloz y mitica de los mundos Vendetta.' WHERE `ID` = 286807;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Faberge, es una montura muy veloz y mitica de los mundos Vendetta.' WHERE `ID` = 286808;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Misterioso, es una montura extremadamente veloz y mitica de los mundos Vendetta.' WHERE `ID` = 286809;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Verde, es una montura veloz y mitica de los mundos Vendetta.' WHERE `ID` = 286810;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Verde Irradiado, es una montura bastante veloz y mitica de los mundos Vendetta.' WHERE `ID` = 286811;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka de la Plaga, es una montura muy veloz y mitica de los mundos Vendetta.' WHERE `ID` = 286812;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Zombi, es una montura extremadamente veloz y mitica de los mundos Vendetta.' WHERE `ID` = 286813;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Original, es una montura veloz y mitica de los mundos Vendetta.' WHERE `ID` = 286814;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Original Irradiado, es una montura bastante veloz y mitica de los mundos Vendetta.' WHERE `ID` = 286815;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Mistico, es una montura muy veloz y mitica de los mundos Vendetta.' WHERE `ID` = 286816;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Inmortal, es una montura extremadamente veloz y mitica de los mundos Vendetta.' WHERE `ID` = 286817;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Escoba Harry Popotter, es extremadamente veloz.' WHERE `ID` = 286818;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Escoba Harry Popotter Ectoplasmica, es muy veloz.' WHERE `ID` = 286819;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Chungo de Naps, es extremadamente veloz.' WHERE `ID` = 286820;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Chungo de Zulax, es extremadamente veloz.' WHERE `ID` = 286821;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Escoba Harry Popotter Roja, es muy veloz.' WHERE `ID` = 286822;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Escoba Harry Popotter Azul, es muy veloz.' WHERE `ID` = 286823;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Tigre del Olympo Celeste, es muy veloz.' WHERE `ID` = 286824;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Tigre del Olympo Esmeralda, es muy veloz.' WHERE `ID` = 286825;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Tigre del Olympo Infernal, es muy veloz.' WHERE `ID` = 286826;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Tigre del Olympo Oscuro, es muy veloz.' WHERE `ID` = 286827;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Tigre del Olympo Rabioso, es muy veloz.' WHERE `ID` = 286828;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka de las Sombras, es una montura extremadamente veloz y mitica de los mundos Vendetta.' WHERE `ID` = 286829;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka de Halloween, es una montura veloz y especial de Halloween para los jugadores de Fumetas.' WHERE `ID` = 286830;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Focaloca. Es una montura muy rapida bajo el agua.' WHERE `ID` = 286831;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Sable Acorazado de AleS, pese a su armadura es extremadamente veloz.' WHERE `ID` = 286832;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Sable Acorazado de Leesha, pese a su armadura es extremadamente veloz.' WHERE `ID` = 286833;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Sable Acorazado de Irondust, pese a su armadura es extremadamente veloz.' WHERE `ID` = 286834;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Sable Acorazado de Melus, pese a su armadura es extremadamente veloz.' WHERE `ID` = 286835;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Sable Colosal del Olympo, pese a su armadura es extremadamente veloz.' WHERE `ID` = 286836;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Cabrito de carga Marron, es una montura veloz.' WHERE `ID` = 286837;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Cabrito de carga Negro, es una montura veloz.' WHERE `ID` = 286838;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Cabrito de carga Canoso, es una montura veloz.' WHERE `ID` = 286839;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Cabrito de carga Albino, es una montura veloz.' WHERE `ID` = 286840;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Cabrito de carga Canela, es una montura veloz.' WHERE `ID` = 286842;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Cohete de kiparium Especial, es una montura veloz.' WHERE `ID` = 286843;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Cohetaco Geosincronico, es una montura veloz.' WHERE `ID` = 286844;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Corcel Espectral, es una montura veloz.' WHERE `ID` = 286846;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Lobo Espectral, es una montura veloz.' WHERE `ID` = 286847;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Hijo de Galeon, es una montura veloz.' WHERE `ID` = 286848;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Err Yak, es una montura veloz.' WHERE `ID` = 286849;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Gran Oso de Facebook, es una montura veloz y exclusiva de nuestros seguidores en Facebook.' WHERE `ID` = 286850;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Gran Oso de Twitter, es una montura veloz y exclusiva de nuestros seguidores en Twitter.' WHERE `ID` = 286851;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Chacal Runico del Amanecer, esta montura esta bendecida por los Dioses con una velocidad extrema.' WHERE `ID` = 286856;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Chacal Runico Selvatico, esta montura esta bendecida por los Dioses con una velocidad extrema.' WHERE `ID` = 286857;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Chacal Runico de la Tempestad, esta montura esta bendecida por los Dioses con una velocidad extrema.' WHERE `ID` = 286858;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Chacal Runico Lunar, esta montura esta bendecida por los Dioses con una velocidad extrema.' WHERE `ID` = 286859;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Chacal Runico del Abismo, esta montura esta bendecida por los Dioses con una velocidad sin parangon.' WHERE `ID` = 286860;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Quimera de Alamuerte, esta montura ha sido dotada por Kalathor con una velocidad sin parangon.' WHERE `ID` = 286861;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Rojo, Es una montura voladora veloz y mitica de los mundos Vendetta. Esta montura solo se puede utilizar en Terrallende o Rasganorte.' WHERE `ID` = 286862;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Rojo Irradiado, Es una montura voladora bastante veloz y mitica de los mundos Vendetta. Esta montura solo se puede utilizar en Terrallende o Rasganorte.' WHERE `ID` = 286863;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka de Lava, Es una montura voladora muy veloz y mitica de los mundos Vendetta. Esta montura solo se puede utilizar en Terrallende o Rasganorte.' WHERE `ID` = 286864;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Crepuscular, Es una montura voladora extremadamente veloz y mitica de los mundos Vendetta. Esta montura solo se puede utilizar en Terrallende o Rasganorte.' WHERE `ID` = 286865;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Amarillo, Es una montura voladora veloz y mitica de los mundos Vendetta. Esta montura solo se puede utilizar en Terrallende o Rasganorte.' WHERE `ID` = 286866;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Amarillo Irradiado, Es una montura voladora bastante veloz y mitica de los mundos Vendetta. Esta montura solo se puede utilizar en Terrallende o Rasganorte.' WHERE `ID` = 286867;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka del Bucanero, Es una montura voladora muy veloz y mitica de los mundos Vendetta. Esta montura solo se puede utilizar en Terrallende o Rasganorte.' WHERE `ID` = 286868;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Pirata, Es una montura voladora extremadamente veloz y mitica de los mundos Vendetta. Esta montura solo se puede utilizar en Terrallende o Rasganorte.' WHERE `ID` = 286869;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Naranja, Es una montura voladora veloz y mitica de los mundos Vendetta. Esta montura solo se puede utilizar en Terrallende o Rasganorte.' WHERE `ID` = 286870;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Naranja Irradiado, Es una montura voladora bastante veloz y mitica de los mundos Vendetta. Esta montura solo se puede utilizar en Terrallende o Rasganorte.' WHERE `ID` = 286871;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Faberge, Es una montura voladora muy veloz y mitica de los mundos Vendetta. Esta montura solo se puede utilizar en Terrallende o Rasganorte.' WHERE `ID` = 286872;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Misterioso, Es una montura voladora extremadamente veloz y mitica de los mundos Vendetta. Esta montura solo se puede utilizar en Terrallende o Rasganorte.' WHERE `ID` = 286873;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Verde, Es una montura voladora veloz y mitica de los mundos Vendetta. Esta montura solo se puede utilizar en Terrallende o Rasganorte.' WHERE `ID` = 286874;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Verde Irradiado, Es una montura voladora bastante veloz y mitica de los mundos Vendetta. Esta montura solo se puede utilizar en Terrallende o Rasganorte.' WHERE `ID` = 286875;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka de la Plaga, Es una montura voladora muy veloz y mitica de los mundos Vendetta. Esta montura solo se puede utilizar en Terrallende o Rasganorte.' WHERE `ID` = 286876;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Zombi, Es una montura voladora extremadamente veloz y mitica de los mundos Vendetta. Esta montura solo se puede utilizar en Terrallende o Rasganorte.' WHERE `ID` = 286877;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Original, Es una montura voladora veloz y mitica de los mundos Vendetta. Esta montura solo se puede utilizar en Terrallende o Rasganorte.' WHERE `ID` = 286878;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Original Irradiado, Es una montura voladora bastante veloz y mitica de los mundos Vendetta. Esta montura solo se puede utilizar en Terrallende o Rasganorte.' WHERE `ID` = 286879;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Mistico, Es una montura voladora muy veloz y mitica de los mundos Vendetta. Esta montura solo se puede utilizar en Terrallende o Rasganorte.' WHERE `ID` = 286880;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Inmortal, Es una montura voladora extremadamente veloz y mitica de los mundos Vendetta. Esta montura solo se puede utilizar en Terrallende o Rasganorte.' WHERE `ID` = 286881;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka de las Sombras volador, Es una montura voladora extremadamente veloz y mitica de los mundos Vendetta. Esta montura solo se puede utilizar en Terrallende o Rasganorte.' WHERE `ID` = 286882;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Angrash, la Garra de Sangre, esta montura esta bendecida por Magox con una velocidad sin parangon.' WHERE `ID` = 286883;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Anshar, el Tormento Eterno, esta montura esta bendecida por Tryphena con una velocidad sin parangon.' WHERE `ID` = 286884;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Gran Oso Negro Bailarin, es muy veloz.' WHERE `ID` = 286885;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Alma del Olympo, esta montura fue creada por Soldan despues de fumar matuja del huerto secreto de EnDeR, tiene una velocidad sin parangon.' WHERE `ID` = 286886;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira al mitico Sable Mistico de EnDeR, esta montura ha sido mejorada en el Bastion de los Caidos y tiene una velocidad extraordinaria!' WHERE `ID` = 286887;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ruby Spiritclaw' WHERE `ID` = 286888;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azure Spiritclaw' WHERE `ID` = 286889;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un San BerHalloween. Es una montura muy veloz y especial de Halloween para los jugadores de Fumetas.' WHERE `ID` = 286892;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Telaceniza de Halloween Naranja. Es una montura muy veloz y especial de Halloween para los jugadores de Fumetas.' WHERE `ID` = 286893;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Telaceniza de Halloween Morada. Es una montura muy veloz y especial de Halloween para los jugadores de Fumetas.' WHERE `ID` = 286894;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Telaceniza de Halloween Roja. Es una montura muy veloz y especial de Halloween para los jugadores de Fumetas.' WHERE `ID` = 286895;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Telaceniza de Halloween Amarilla. Es una montura muy veloz y especial de Halloween para los jugadores de Fumetas.' WHERE `ID` = 286896;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Telaceniza de Halloween Verde. Es una montura muy veloz y especial de Halloween para los jugadores de Fumetas.' WHERE `ID` = 286897;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un San BerChristmas, es una montura muy veloz.' WHERE `ID` = 286898;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Pegaso Celeste, es una montura muy veloz.' WHERE `ID` = 286899;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Pegaso Rubi, es una montura muy veloz.' WHERE `ID` = 286900;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Trineo de Papa Noel, esta montura tiene una velocidad extrema.' WHERE `ID` = 286907;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Hoja de Marijuana, esta montura tiene una velocidad extrema.' WHERE `ID` = 286908;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Regalo Flotante, es una montura muy veloz.' WHERE `ID` = 286909;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Golem Azur, es una montura muy veloz.' WHERE `ID` = 286910;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Golem Terraneo, es una montura muy veloz.' WHERE `ID` = 286911;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Golem Rubi, es una montura muy veloz.' WHERE `ID` = 286912;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Golem Oscuro, es una montura muy veloz.' WHERE `ID` = 286913;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Post-it de Facebook, es una montura muy veloz.' WHERE `ID` = 286914;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Post-it de Twitter, es una montura muy veloz.' WHERE `ID` = 286915;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Chiste Flotante, es una montura muy veloz.' WHERE `ID` = 286916;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un reno domado. Sera Rudolf?' WHERE `ID` = 286918;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Chungo Escoces de Soldan, es extremadamente veloz.' WHERE `ID` = 286919;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira al Rey de los Chungos, reservado para los mejores gladiadores de las Arenas esta montura tiene una velocidad sin parangon.' WHERE `ID` = 286920;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Titansteel War Wolf' WHERE `ID` = 286921;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Ih Shin Ron que se puede montar, es muy veloz.' WHERE `ID` = 286922;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Er Shin Ron que se puede montar, es muy veloz.' WHERE `ID` = 286923;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un San Shin Ron que se puede montar, es muy veloz.' WHERE `ID` = 286924;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Shu Shin Ron que se puede montar, es muy veloz.' WHERE `ID` = 286925;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Un Shin Ron que se puede montar, es muy veloz.' WHERE `ID` = 286926;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Ryu Shin Ron que se puede montar, es muy veloz.' WHERE `ID` = 286927;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Chi Shin Ron que se puede montar, es muy veloz.' WHERE `ID` = 286928;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Ih Shin Ron Acorazado que se puede montar, es muy veloz.' WHERE `ID` = 286929;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Er Shin Ron Acorazado que se puede montar, es muy veloz.' WHERE `ID` = 286930;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un San Shin Ron Acorazado que se puede montar, es muy veloz.' WHERE `ID` = 286931;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Shu Shin Ron Acorazado que se puede montar, es muy veloz.' WHERE `ID` = 286932;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Un Shin Ron Acorazado que se puede montar, es muy veloz.' WHERE `ID` = 286933;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Ryu Shin Ron Acorazado que se puede montar, es muy veloz.' WHERE `ID` = 286934;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Chi Shin Ron Acorazado que se puede montar, es muy veloz.' WHERE `ID` = 286935;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Alexstraszo que se puede montar, es muy veloz.' WHERE `ID` = 286936;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Alexstraszi que se puede montar, es muy veloz.' WHERE `ID` = 286937;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Alexstrasza que se puede montar, es muy veloz.' WHERE `ID` = 286938;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Tarecgosa que se puede montar, es muy veloz.' WHERE `ID` = 286939;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Un PALO!! que se puede montar, es muy veloz.' WHERE `ID` = 286940;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Un PALO!! que se puede montar, es muy veloz.' WHERE `ID` = 286941;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Cuervo aterrador, reservada para los mejores coleccionistas de monturas tiene una velocidad sin parangon.' WHERE `ID` = 286942;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Nube Kinton, reservada para los valientes que consiguen reunir las 7 Bolas de Dragon esta montura tiene una velocidad sin parangon.' WHERE `ID` = 286943;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Suu Shinchuu que se puede montar, es muy veloz.' WHERE `ID` = 286945;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Carraco Kezanico Amarillo, es una montura muy veloz.' WHERE `ID` = 286950;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Carraco Kezanico Verde, es una montura muy veloz.' WHERE `ID` = 286951;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Carraco Kezanico Azul, es una montura muy veloz.' WHERE `ID` = 286952;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Carraco Kezanico Rojo, es una montura muy veloz.' WHERE `ID` = 286953;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Sable Acorazado de Fua, pese a su armadura es extremadamente veloz.' WHERE `ID` = 286960;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retiura un Chungo de Maac, es extremadamente veloz.' WHERE `ID` = 286961;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retiura un Chungo de Konne, es extremadamente veloz.' WHERE `ID` = 286962;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Sable Acorazado de Voltak, pese a su armadura es extremadamente veloz.' WHERE `ID` = 286963;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Hoja Marijuanera, esta montura tiene una velocidad extrema.' WHERE `ID` = 286964;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Tormento de Guerra, esta montura tiene una velocidad espectacular.' WHERE `ID` = 286965;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Asaltante Qiraji Rubi, es extremadamente veloz.' WHERE `ID` = 286966;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Asaltante Qiraji Obsidiana, es extremadamente veloz.' WHERE `ID` = 286967;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Asaltante Qiraji Azur, es extremadamente veloz.' WHERE `ID` = 286968;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Asaltante Qiraji Helado, es extremadamente veloz.' WHERE `ID` = 286969;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Asaltante Qiraji Esmeralda, es extremadamente veloz.' WHERE `ID` = 286970;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Asaltante Qiraji Ocre, es extremadamente veloz.' WHERE `ID` = 286971;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Asaltante Qiraji Dorado, es extremadamente veloz.' WHERE `ID` = 286972;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Tormento de Batalla, esta montura tiene una velocidad espectacular.' WHERE `ID` = 286973;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Acechador Qiraji Rubi, es extremadamente veloz.' WHERE `ID` = 286974;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Acechador Qiraji Obsidiana, es extremadamente veloz.' WHERE `ID` = 286975;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Acechador Qiraji Azur, es extremadamente veloz.' WHERE `ID` = 286976;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Acechador Qiraji Helado, es extremadamente veloz.' WHERE `ID` = 286977;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Acechador Qiraji Esmeralda, es extremadamente veloz.' WHERE `ID` = 286978;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Acechador Qiraji Ocre, es extremadamente veloz.' WHERE `ID` = 286979;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Acechador Qiraji Dorado, es extremadamente veloz.' WHERE `ID` = 286980;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Calabaza Siniestra, es una montura muy veloz' WHERE `ID` = 286983;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Can del Nucleo, es una montura extremadamente veloz.' WHERE `ID` = 286984;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Can del Nucleo Vil, es una montura extremadamente veloz.' WHERE `ID` = 286985;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Escudo de Dalamar, es una montura muy veloz.' WHERE `ID` = 286996;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Escudo de Tarsys, es una montura muy veloz.' WHERE `ID` = 286997;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Escudo de Mythos, es una montura muy veloz.' WHERE `ID` = 286998;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Escudo Runico, es una montura muy veloz.' WHERE `ID` = 286999;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Candy Crush Naga, muy colorida pero es una montura muy veloz' WHERE `ID` = 287000;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Turbo Santa, cuando Santa Claus no está con su trineo se pasa buen rato con ella.' WHERE `ID` = 287002;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Talbuk de Draenor Esmeralda, es una montura muy veloz' WHERE `ID` = 287003;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Talbuk de Draenor Agatha, es una montura muy veloz' WHERE `ID` = 287004;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Talbuk de Draenor Obsidiana, es una montura muy veloz' WHERE `ID` = 287005;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Talbuk de Draenor Ambar, es una montura muy veloz' WHERE `ID` = 287006;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Talbuk de Draenor Amatista, es una montura muy veloz' WHERE `ID` = 287007;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a tu Wonkalathor, es una montura extremadamente veloz y exclusiva.' WHERE `ID` = 287009;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Can del Nucleo Aurico, es una montura muy veloz.' WHERE `ID` = 287010;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Vaina de Carreras Manta RamAir, tiene una velocidad sin parangón.' WHERE `ID` = 287011;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Vaina de Carreras Galactic Power Engineering, tiene una velocidad sin parangón.' WHERE `ID` = 287012;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Vaina de Carreras Balta-Trabaat, tiene una velocidad sin parangón.' WHERE `ID` = 287013;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Vaina de Carreras Keizar-Volvec, tiene una velocidad sin parangón.' WHERE `ID` = 287014;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Vaina de Carreras Farwan & Glott, tiene una velocidad sin parangón.' WHERE `ID` = 287015;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Vaina de Carreras JAK Racing, tiene una velocidad sin parangón.' WHERE `ID` = 287016;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Vaina de Carreras Cedo Partu, tiene una velocidad sin parangón.' WHERE `ID` = 287017;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Xj-6 AirSpeeder Manta RamAir, tiene una velocidad sin parangón.' WHERE `ID` = 287018;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Xj-6 AirSpeeder Galactic Power Engineering, tiene una velocidad sin parangón.' WHERE `ID` = 287019;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Xj-6 AirSpeeder Balta-Trabaat, tiene una velocidad sin parangón.' WHERE `ID` = 287020;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Xj-6 AirSpeeder Keizar-Volvec, tiene una velocidad sin parangón.' WHERE `ID` = 287021;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Xj-6 AirSpeeder Farwan & Glott, tiene una velocidad sin parangón.' WHERE `ID` = 287022;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Xj-6 AirSpeeder JAK Racing, tiene una velocidad sin parangón.' WHERE `ID` = 287023;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Xj-6 AirSpeeder Cedo Partu, tiene una velocidad sin parangón.' WHERE `ID` = 287024;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu 74-Z Speeder Bike Anakin Version, tiene una velocidad sin parangón.' WHERE `ID` = 287025;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu 74-Z Speeder Bike Obiwan Version, tiene una velocidad sin parangón.' WHERE `ID` = 287026;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu 74-Z Speeder Bike Windu Version, tiene una velocidad sin parangón.' WHERE `ID` = 287027;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu 74-Z Speeder Bike Ahsoka Version, tiene una velocidad sin parangón.' WHERE `ID` = 287028;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu 74-Z Speeder Bike Yoda Version, tiene una velocidad sin parangón.' WHERE `ID` = 287029;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu X-34 Land Speeder, tiene una velocidad sin parangón.' WHERE `ID` = 287030;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu FC-20 Speeder Bike, tiene una velocidad sin parangón.' WHERE `ID` = 287031;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a tu Yeti de Guerra Sangrienta, es una montura muy veloz.' WHERE `ID` = 287032;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a tu Yeti de Guerra Fria, es una montura muy veloz.' WHERE `ID` = 287033;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a tu Yeti de Guerra Despiadada, es una montura muy veloz.' WHERE `ID` = 287034;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a tu Gronnito Incansable, es una montura muy veloz.' WHERE `ID` = 287035;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a tu Gronnito Hulkeado, es una montura muy veloz.' WHERE `ID` = 287036;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a tu Gronnito Furioso, es una montura muy veloz.' WHERE `ID` = 287037;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a tu Principe de los Chungos, es una montura muy veloz.' WHERE `ID` = 287038;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un NaviCar, cuando nieva mucho Santa Claus prefiere ir bien protegido.' WHERE `ID` = 287040;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un NaviDragster, cuando Santa Claus se levanta to heavy usa este cacharraco.' WHERE `ID` = 287041;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Corcel del Soldado de Frente de Guerra.' WHERE `ID` = 287043;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Corcel del Sargento de Frente de Guerra.' WHERE `ID` = 287044;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Corcel del Teniente de Frente de Guerra.' WHERE `ID` = 287045;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira Corcel del General de Frente de Guerra.' WHERE `ID` = 287047;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Lobo del Soldado de Frente de Guerra.' WHERE `ID` = 287048;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Lobo del Sargento de Frente de Guerra.' WHERE `ID` = 287049;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Lobo del Teniente de Frente de Guerra.' WHERE `ID` = 287050;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira Lobo del General de Frente de Guerra.' WHERE `ID` = 287052;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Rompemundos obsidiana, tiene una velocidad sin parangón.' WHERE `ID` = 287053;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Sable Acorazado de Nadi, reservado para los mejores gladiadores de las Arenas esta montura tiene una velocidad sin parangon.' WHERE `ID` = 287054;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Hiena de alabastro, es extremadamente veloz.' WHERE `ID` = 287058;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Hiena del desierto, es extremadamente veloz.' WHERE `ID` = 287059;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Hiena de la tundra, es extremadamente veloz.' WHERE `ID` = 287060;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Ren''dorai Hawkstrider.' WHERE `ID` = 287062;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Colmihierro Vil, es una montura muy veloz.' WHERE `ID` = 287063;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Hiena de caravana, es extremadamente veloz.' WHERE `ID` = 287064;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Alatormenta Apaciguado que se puede montar, es extremadamente veloz.' WHERE `ID` = 287065;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Alatormenta Contrariado que se puede montar, es extremadamente veloz.' WHERE `ID` = 287066;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Alatormenta Enfurecido que se puede montar, es extremadamente veloz.' WHERE `ID` = 287067;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Alatormenta Rabioso que se puede montar, es extremadamente veloz.' WHERE `ID` = 287068;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Mega Sapo Azul que se puede montar, es extremadamente veloz.' WHERE `ID` = 287069;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Mega Sapo Verde que se puede montar, es extremadamente veloz.' WHERE `ID` = 287070;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Mega Sapo Amarillo que se puede montar, es extremadamente veloz.' WHERE `ID` = 287071;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Mega Sapo Morado que se puede montar, es extremadamente veloz.' WHERE `ID` = 287072;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Mega Sapo Podrido que se puede montar, es extremadamente veloz.' WHERE `ID` = 287073;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Mega Sapo Rojo que se puede montar, es extremadamente veloz.' WHERE `ID` = 287074;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Mega Sapo Celeste que se puede montar, es extremadamente veloz.' WHERE `ID` = 287075;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Atracador del Tiempo infinito, es extremadamente veloz.' WHERE `ID` = 287076;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Plomo, es extremadamente veloz.' WHERE `ID` = 287077;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Plata, es extremadamente veloz.' WHERE `ID` = 287078;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Colmihierro blindado, es extremadamente veloz.' WHERE `ID` = 287080;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Can del averno, es extremadamente veloz.' WHERE `ID` = 287081;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Sable de llamas primigenio, es extremadamente veloz.' WHERE `ID` = 287082;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a tu Sabueso del Carcelero, es una montura muy veloz.' WHERE `ID` = 287085;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Destrero de Tyrael, tiene una velocidad sin parangón.' WHERE `ID` = 287089;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Mecazancudo de Mecandria, tiene una velocidad sin parangón.' WHERE `ID` = 287091;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Hogrus, el cerdo de la buena suerte, tiene una velocidad sin parangón.' WHERE `ID` = 287097;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Tormenta glacial de las mareas, tiene una velocidad sin parangón.' WHERE `ID` = 287099;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Ruiditos la Bromista, tiene una velocidad sin parangón.' WHERE `ID` = 287100;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Shu-zen, el Centinela Divino, tiene una velocidad sin parangón.' WHERE `ID` = 287103;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Observador Vil, tiene una velocidad sin parangón.' WHERE `ID` = 287104;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your King''s Noble Charger' WHERE `ID` = 287105;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Unicornio Acorazado Oscuro, es una montura veloz' WHERE `ID` = 287107;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Unicornio Acorazado Angosto, es una montura veloz' WHERE `ID` = 287108;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Unicornio Acorazado Azur, es una montura veloz' WHERE `ID` = 287109;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Unicornio Acorazado Abisal, es una montura veloz' WHERE `ID` = 287110;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Unicornio Acorazado Helado, es una montura veloz' WHERE `ID` = 287111;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Unicornio Acorazado Ardiente, es una montura veloz' WHERE `ID` = 287112;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Gran Unicornio Acorazado Infernal, es una montura muy veloz' WHERE `ID` = 287113;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Gran Unicornio Acorazado Vil, es una montura muy veloz' WHERE `ID` = 287114;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Gran Unicornio Acorazado Celestial, es una montura muy veloz' WHERE `ID` = 287115;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Gran Unicornio Acorazado Sagrado, es una montura muy veloz' WHERE `ID` = 287116;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Permavermis embrujado, tiene una velocidad sin parangón.' WHERE `ID` = 287117;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Gran Porro de Xokas, el padre de los poggets.' WHERE `ID` = 287118;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Zorro de Alterac, es una montura muy veloz' WHERE `ID` = 287119;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Gran Unicornio Blindado de Guerra, es una montura impepinablemente veloz' WHERE `ID` = 287120;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Camello viejuno, por su edad es una montura muy lenta.' WHERE `ID` = 287121;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Hundidor Mordaz. Recuerda subirte siempre por detrás, si no, te pillará!' WHERE `ID` = 287122;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Hydrax, Son of Helya' WHERE `ID` = 287123;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Chungo de Halloween. Es una montura muy veloz y especial de Halloween 2020.' WHERE `ID` = 287136;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Vermis de Ultratumba. Es una montura muy veloz y especial de Halloween 2020.' WHERE `ID` = 287137;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Triceratops Acorazado de Guerra. Es una montura muy veloz de la Temporada II de Arenas.' WHERE `ID` = 287141;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Deslizador de la Orden Celeste. Es una montura muy veloz de la Temporada II de Arenas.' WHERE `ID` = 287144;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Corcel Blindado de Kul\\''tiras. Es una montura muy veloz de la Temporada II de Arenas.' WHERE `ID` = 287145;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Escorpion Blindado de la Garra de Sangre. Es una montura muy veloz de la Temporada II de Arenas.' WHERE `ID` = 287146;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Chungo de Maldraxxus. Es una montura muy veloz de las Tierras Sombrías.' WHERE `ID` = 287147;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Chungo Acorazado de Maldraxxus. Es una montura muy veloz de las Tierras Sombrías.' WHERE `ID` = 287148;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Incinerador Escamavapor, montura exclusiva del primer aniversario Vendetta.' WHERE `ID` = 287149;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Elemental de las Fauces. Traido a Azeroth desde mas allá del velo.' WHERE `ID` = 287150;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Kiura, Hija de Lath. Es una montura muy veloz' WHERE `ID` = 287160;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Noobie, es muy veloz.' WHERE `ID` = 287163;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira la Tempestad enfurecida de los Clarividentes, es una montura muy veloz.' WHERE `ID` = 287177;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira la Tempestad ardiente de los Clarividentes, es una montura muy veloz.' WHERE `ID` = 287178;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Presagio letal de los Hojas de las Sombras, es una montura muy veloz.' WHERE `ID` = 287180;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Presagio funesto de los Hojas de las Sombras, es una montura muy veloz.' WHERE `ID` = 287181;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Disco arcano de los Archimagos, es una montura muy veloz.' WHERE `ID` = 287186;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Disco candente de los Archimagos, es una montura muy veloz.' WHERE `ID` = 287187;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Disco helado de los Archimagos, es una montura muy veloz.' WHERE `ID` = 287188;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Buscador juraluz de los Sumos sacerdotes, es una montura muy veloz.' WHERE `ID` = 287192;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Buscador sagrado de los Sumos sacerdotes, es una montura muy veloz.' WHERE `ID` = 287193;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Planeta de Kaio, es una montura muy veloz.' WHERE `ID` = 287202;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Freezer Pod, es una montura muy veloz.' WHERE `ID` = 287203;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Caballito del Sien Negro, es una montura muy veloz.' WHERE `ID` = 287224;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Caballito del Sien Verde, es una montura muy veloz.' WHERE `ID` = 287225;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Caballito del Sien Morado, es una montura muy veloz.' WHERE `ID` = 287226;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Caballito del Sien Rojo, es una montura muy veloz.' WHERE `ID` = 287227;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Caballito del Sien Blanco, es una montura muy veloz.' WHERE `ID` = 287228;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Tuneladora de Korio, es una montura muy veloz.' WHERE `ID` = 287229;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Tuneladora de Korio Deluxe, es una montura muy veloz.' WHERE `ID` = 287230;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Fangorn, es una montura muy veloz. Cambia de color según las estaciones!' WHERE `ID` = 287231;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a una Rata de Astraroth, es una montura muy veloz. Mira bien en las esquinas!' WHERE `ID` = 287232;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira al caballo volador no-muerto Invencible. Esta montura cambia según tu habilidad en equitación y la zona en la que estés.' WHERE `ID` = 287234;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a un corcel celestial. Esta montura cambia según tu habilidad en equitación y la zona en la que estés.' WHERE `ID` = 287235;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un gran cohete de amor, que se puede montar. Esta montura cambia según tu habilidad en equitación y la zona en la que estés.' WHERE `ID` = 287236;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Cohete de paseo X-53. La velocidad de esta montura de dos pasajeros depende de tu habilidad de equitació y la zona en la que estés.' WHERE `ID` = 287237;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira al Surcador del Cielo de Zafiro, es una montura muy veloz.' WHERE `ID` = 287238;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gritscale, Son of Sandscream' WHERE `ID` = 287240;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Mano de Soldan, es una montura muy veloz.' WHERE `ID` = 287241;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Mano de Mirio, es una montura muy veloz.' WHERE `ID` = 287242;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Mano de Melus, es una montura muy veloz.' WHERE `ID` = 287243;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Mano de EnDeR, es una montura muy veloz.' WHERE `ID` = 287244;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Mano de Feitizo, es una montura muy veloz.' WHERE `ID` = 287245;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Mano de Stan, es una montura muy veloz.' WHERE `ID` = 287246;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Alatumba Obsidiana, es una montura muy veloz.' WHERE `ID` = 287247;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Alatumba Magistral, es una montura muy veloz.' WHERE `ID` = 287248;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Alatumba del Salto del Pecado, es una montura muy veloz.' WHERE `ID` = 287250;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Comealmas Pecaminoso, es una montura muy veloz.' WHERE `ID` = 287251;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Comealmas Desencadenado, es una montura muy veloz.' WHERE `ID` = 287252;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Comealmas Rabioso, es una montura muy veloz.' WHERE `ID` = 287255;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Cosechadora mielabdome, es una montura muy veloz.' WHERE `ID` = 287263;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Cabrito congelado de los difuntos, es una montura muy veloz' WHERE `ID` = 287264;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Cabrito marino de los difuntos, es una montura muy veloz' WHERE `ID` = 287265;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Cabrito venenoso de los difuntos, es una montura muy veloz' WHERE `ID` = 287266;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Quilen Soberano. Traída desde los confines de Pandaria, por unos Grúmmels ruidosos de un aspecto extraño.' WHERE `ID` = 287270;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Micifuz calentado por el sol, tiene una velocidad sin parangón.' WHERE `ID` = 287271;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Micifuz congelado por el invierno, tiene una velocidad sin parangón.' WHERE `ID` = 287272;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Zancanubes fulgurante, es una montura muy veloz' WHERE `ID` = 287273;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Mini Unicornio oscuros, es una montura muy veloz' WHERE `ID` = 287277;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Mini Unicornio puro, es una montura muy veloz' WHERE `ID` = 287278;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Mini Unicornio dorado, es una montura muy veloz' WHERE `ID` = 287279;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Mini Unicornio helado, es una montura muy veloz' WHERE `ID` = 287280;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Gizmo, es una montura muy veloz' WHERE `ID` = 287281;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Gazmo, es una montura muy veloz' WHERE `ID` = 287282;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Gezmo, es una montura muy veloz' WHERE `ID` = 287283;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Gozmo, es una montura muy veloz' WHERE `ID` = 287284;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Guzmo, es una montura muy veloz' WHERE `ID` = 287285;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira al Buscaestelar luminoso, es una montura muy veloz.' WHERE `ID` = 287286;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Salvajizo de la ventisca, tiene una velocidad sin parangón.' WHERE `ID` = 287287;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Salvajizo invernal, tiene una velocidad sin parangón.' WHERE `ID` = 287288;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Tormento Invernal, montura exclusiva del evento de Navidad.' WHERE `ID` = 287289;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a un draco de Onyxia que se puede montar, es muy veloz.' WHERE `ID` = 287291;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Buitre del Sien Negro, es una montura muy veloz.' WHERE `ID` = 287292;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Buitre del Sien Azul, es una montura muy veloz.' WHERE `ID` = 287293;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Buitre del Sien Marron, es una montura muy veloz.' WHERE `ID` = 287294;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Buitre del Sien Morado, es una montura muy veloz.' WHERE `ID` = 287295;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Buitre del Sien Rojo, es una montura muy veloz.' WHERE `ID` = 287296;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Buitre del Sien Blanco, es una montura muy veloz.' WHERE `ID` = 287297;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Cohete Lunar, traído directamente de Heroes of the Storm!' WHERE `ID` = 287298;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a un Guardian Alado. Es una montura voladora extremadamente veloz.' WHERE `ID` = 287305;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a un Jinete del viento Espectral. Es una montura voladora extremadamente veloz.' WHERE `ID` = 287307;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a un Grifo espectral espectral. Es una montura voladora extremadamente veloz.' WHERE `ID` = 287308;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Loro Azul del BarbaSien, es una montura muy veloz.' WHERE `ID` = 287309;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Loro Verde del BarbaSien, es una montura muy veloz.' WHERE `ID` = 287310;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Loro Rojo del BarbaSien, es una montura muy veloz.' WHERE `ID` = 287311;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Quimera Acorazada. Es una montura voladora muy veloz.' WHERE `ID` = 287317;
UPDATE `coa_client_spell_description` SET `Description` = '¡Un cohete X-TREMO de montar! Es muy veloz.' WHERE `ID` = 287319;
UPDATE `coa_client_spell_description` SET `Description` = '¡Un cohete X-TREMO de montar! Es muy veloz.' WHERE `ID` = 287320;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Abejorro de batalla verde, es muy veloz.' WHERE `ID` = 287321;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Abejorro de batalla amarillo, es muy veloz.' WHERE `ID` = 287322;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Abejorro de batalla rojo, es muy veloz.' WHERE `ID` = 287323;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Abejorro de batalla rosa, es muy veloz.' WHERE `ID` = 287324;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Avion de Combate F-70, es extremadamente veloz.' WHERE `ID` = 287325;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Avion de Combate F-80, es extremadamente veloz.' WHERE `ID` = 287326;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Avion de Combate F-90, es extremadamente veloz. Esta montura es de 2 pasajeros.' WHERE `ID` = 287327;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un F-60 de la Estirpe Negra, es extremadamente veloz.' WHERE `ID` = 287328;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un F-60 del Baron Rojo, es muy veloz.' WHERE `ID` = 287329;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un F-60 Perla Azur, es muy veloz.' WHERE `ID` = 287330;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un F-60 de Kitty, es muy veloz.' WHERE `ID` = 287331;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un F-60 del Camu, es muy veloz.' WHERE `ID` = 287332;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a un Draco de las Sombras. Es una montura voladora extremadamente veloz.' WHERE `ID` = 287335;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a un Vermis del Nucleo. Es una montura voladora extremadamente veloz.' WHERE `ID` = 287336;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Draco Sangriento Acorazado. Es una montura voladora muy veloz.' WHERE `ID` = 287337;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Fur-endship Fox mount.' WHERE `ID` = 287338;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a un Engendro de Galakras que se puede montar. Es extremadamente veloz.' WHERE `ID` = 287339;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Alfombra de Aladino. Es una montura voladora muy veloz.' WHERE `ID` = 287340;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a un Fenix Oscuro. Es una montura voladora extremadamente veloz.' WHERE `ID` = 287342;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Fenix pandaren Esmeralda. Es una montura voladora muy veloz.' WHERE `ID` = 287343;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Fenix pandaren Cinereo. Es una montura voladora muy veloz.' WHERE `ID` = 287344;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Fenix pandaren Violeta. Es una montura voladora muy veloz.' WHERE `ID` = 287345;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Fenix pandaren Carmesi. Es una montura voladora muy veloz.' WHERE `ID` = 287346;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Gran Dracoleon. Es una montura voladora muy veloz.' WHERE `ID` = 287347;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Gran Dracoleon Acorazado. Es una montura voladora muy veloz.' WHERE `ID` = 287348;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Gran Grifo. Es una montura voladora muy veloz.' WHERE `ID` = 287349;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Gran Grifo Acorazado. Es una montura voladora muy veloz.' WHERE `ID` = 287350;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un hipogrifo llameante que se puede montar.' WHERE `ID` = 287351;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Sable Acorazado de Twitch, tiene una velocidad sin parangon.' WHERE `ID` = 287354;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Alfombra de fuego de hechizo. Es una montura voladora muy veloz.' WHERE `ID` = 287355;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Alfombra de tela de las sombras. Es una montura voladora muy veloz.' WHERE `ID` = 287356;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Alfombra de tela lunar. Es una montura voladora muy veloz.' WHERE `ID` = 287357;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Alfombra de tela illidari. Es una montura voladora muy veloz.' WHERE `ID` = 287358;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Alfombra de tela helada. Es una montura voladora muy veloz.' WHERE `ID` = 287359;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Alfombra de tela magnifica. Es una montura voladora muy veloz.' WHERE `ID` = 287360;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Quilen Imperial. Es una montura voladora muy veloz.' WHERE `ID` = 287361;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses The Key of the Everlasting Treasure' WHERE `ID` = 287364;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Tzar Rey de los corcelesl, tiene una velocidad sin parangón.' WHERE `ID` = 287365;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Garfa de fuego de Alysrazor. Es muy veloz.' WHERE `ID` = 287366;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Garfa vil demenciado. Es muy veloz.' WHERE `ID` = 287367;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Garfavacua de la Estrella Oscura. Es muy veloz.' WHERE `ID` = 287368;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Pantera de zafiro, es una montura muy veloz.' WHERE `ID` = 287375;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Pantera de jade, es una montura muy veloz.' WHERE `ID` = 287376;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Pantera de piedrasol, es una montura muy veloz.' WHERE `ID` = 287378;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Pantera de amatista, es una montura muy veloz.' WHERE `ID` = 287379;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Basilisco fornido de Romeo, es una montura muy veloz.' WHERE `ID` = 287380;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Sable del cortejo, es una montura muy veloz.' WHERE `ID` = 287381;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Raptor del Amor, es una montura veloz' WHERE `ID` = 287383;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Polilla poliamorosa, tiene una velocidad sin parangón.' WHERE `ID` = 287384;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Salvajizo Amoroso, tiene una velocidad sin parangón.' WHERE `ID` = 287385;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Alafilada del anochecer, tiene una velocidad sin parangón.' WHERE `ID` = 287386;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a un Alafuego Comprometido. Es una montura extremadamente veloz.' WHERE `ID` = 287387;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Polilla pura reluciente, tiene una velocidad sin parangón.' WHERE `ID` = 287394;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Polilla de Arden aleteoscuro, tiene una velocidad sin parangón.' WHERE `ID` = 287395;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Polilla brillante sedosa, tiene una velocidad sin parangón.' WHERE `ID` = 287396;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Alfombra del amor. Es una montura muy veloz.' WHERE `ID` = 287401;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Gallimimus Marron, es una montura veloz' WHERE `ID` = 287403;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Gallimimus Verde, es una montura veloz' WHERE `ID` = 287404;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Gallimimus Turquesa, es una montura veloz' WHERE `ID` = 287405;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Gallimimus Amarillo, es una montura veloz' WHERE `ID` = 287406;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Alafilada granate, tiene una velocidad sin parangón.' WHERE `ID` = 287407;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Alafilada rasante, tiene una velocidad sin parangón.' WHERE `ID` = 287408;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Alafilada albino, tiene una velocidad sin parangón.' WHERE `ID` = 287409;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Alafilada feroz, tiene una velocidad sin parangón.' WHERE `ID` = 287410;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Magulladura feroz, es una montura veloz.' WHERE `ID` = 287411;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Magulladura albino, es una montura veloz.' WHERE `ID` = 287412;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Magulladura granate, es una montura veloz.' WHERE `ID` = 287413;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Magulladura rasante, es una montura veloz.' WHERE `ID` = 287414;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Cuervo Aterrador Vil, tiene una velocidad sin parangón.' WHERE `ID` = 287416;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Cuervo Aterrador Llameante, tiene una velocidad sin parangón.' WHERE `ID` = 287417;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Salvajizo de la tierra alta, tiene una velocidad sin parangón.' WHERE `ID` = 287419;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Salvajizo plateado, tiene una velocidad sin parangón.' WHERE `ID` = 287420;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Salvajizo tocado por el sol, tiene una velocidad sin parangón.' WHERE `ID` = 287421;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Salvajizo dorado, tiene una velocidad sin parangón.' WHERE `ID` = 287422;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Gallimimus Albino, es una montura veloz' WHERE `ID` = 287429;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Salvajizo de los dioses, tiene una velocidad sin parangón.' WHERE `ID` = 287430;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Salvajizo de la matuja, tiene una velocidad sin parangón.' WHERE `ID` = 287431;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Hydralana, the Wicked' WHERE `ID` = 287432;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Hydralina, Queen of the Deep Dance' WHERE `ID` = 287433;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Triruz, the Dark One' WHERE `ID` = 287434;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Immialle, the Enlightened' WHERE `ID` = 287435;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Immaculate Spiritclaw' WHERE `ID` = 287436;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Micifuz Amoroso, tiene una velocidad sin parangón.' WHERE `ID` = 287437;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Deslizador de la Orden Celeste. Es una montura muy veloz de la Temporada II de Arenas.' WHERE `ID` = 287446;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Misty Spiritclaw' WHERE `ID` = 287447;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Raptor Marihuano, es una montura veloz' WHERE `ID` = 287448;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Micifuz fumado de matuja, tiene una velocidad sin parangón.' WHERE `ID` = 287449;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Infernal Direwolf' WHERE `ID` = 287450;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el ComeMatuja oscuro, tiene una velocidad sin parangón.' WHERE `ID` = 287451;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el ComeMatuja ocre, tiene una velocidad sin parangón.' WHERE `ID` = 287452;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el ComeMatuja, tiene una velocidad sin parangón.' WHERE `ID` = 287453;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el ComeMatuja palido, tiene una velocidad sin parangón.' WHERE `ID` = 287454;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Matujer, es una montura muy veloz. Cambia de color según las estaciones!' WHERE `ID` = 287455;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Marijuaner, es una montura muy veloz. Cambia de color según las estaciones!' WHERE `ID` = 287456;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mossbeard' WHERE `ID` = 287457;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Hoja Jamaicana, esta montura tiene una velocidad extrema.' WHERE `ID` = 287458;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Nube Cabreada, esta montura tiene una velocidad extrema.' WHERE `ID` = 287459;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Nube Helada, esta montura tiene una velocidad extrema.' WHERE `ID` = 287460;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Nube Feliz, esta montura tiene una velocidad extrema.' WHERE `ID` = 287461;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Nube Llorona, esta montura tiene una velocidad extrema.' WHERE `ID` = 287462;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Nube Contenta, esta montura tiene una velocidad extrema.' WHERE `ID` = 287463;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Donatello, es una montura veloz' WHERE `ID` = 287470;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Michelangelo, es una montura veloz' WHERE `ID` = 287471;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Leonardo, es una montura veloz' WHERE `ID` = 287472;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Raphael, es una montura veloz' WHERE `ID` = 287473;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Alatrueno de alabastro. Es una montura muy veloz.' WHERE `ID` = 287474;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Garfatormenta de alabastro. Es una montura muy veloz.' WHERE `ID` = 287475;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Catapulta de despojos, es una montura muy veloz.' WHERE `ID` = 287476;
UPDATE `coa_client_spell_description` SET `Description` = 'Summon and dismiss a Bloody Carrion Worm.' WHERE `ID` = 287477;
UPDATE `coa_client_spell_description` SET `Description` = 'Summon and dismiss a Purple Carrion Worm.' WHERE `ID` = 287478;
UPDATE `coa_client_spell_description` SET `Description` = 'Summon and dismiss a Dirty Carrion Worm.' WHERE `ID` = 287479;
UPDATE `coa_client_spell_description` SET `Description` = 'Summon and dismiss a Pink Carrion Worm.' WHERE `ID` = 287480;
UPDATE `coa_client_spell_description` SET `Description` = 'Summon and dismiss a Garnet Carrion Worm.' WHERE `ID` = 287481;
UPDATE `coa_client_spell_description` SET `Description` = 'Summon and dismiss a Pale Carrion Worm.' WHERE `ID` = 287482;
UPDATE `coa_client_spell_description` SET `Description` = 'Summon and dismiss a Shrub Carrion Worm.' WHERE `ID` = 287483;
UPDATE `coa_client_spell_description` SET `Description` = 'Summon and dismiss a Dark Carrion Worm.' WHERE `ID` = 287484;
UPDATE `coa_client_spell_description` SET `Description` = 'Summon and dismiss a Verdant Carrion Worm.' WHERE `ID` = 287485;
UPDATE `coa_client_spell_description` SET `Description` = 'Summon and dismiss a Reddish Carrion Worm.' WHERE `ID` = 287486;
UPDATE `coa_client_spell_description` SET `Description` = 'Summon and dismiss a White Carrion Worm.' WHERE `ID` = 287487;
UPDATE `coa_client_spell_description` SET `Description` = 'Summon and dismiss a Golden Carrion Worm.' WHERE `ID` = 287488;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Cazador de fase viridiano que se puede montar, es extremadamente veloz.' WHERE `ID` = 287489;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Bambi marron, es una montura muy veloz' WHERE `ID` = 287490;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Bambi verde, es una montura muy veloz' WHERE `ID` = 287491;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Bambi gris, es una montura muy veloz' WHERE `ID` = 287492;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Bambi naranja, es una montura muy veloz' WHERE `ID` = 287493;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Bambi lila, es una montura muy veloz' WHERE `ID` = 287494;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Bambi blanco, es una montura muy veloz' WHERE `ID` = 287495;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Bebe Alce Palido, es una montura muy veloz' WHERE `ID` = 287497;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Bebe Alce Oscuro, es una montura muy veloz' WHERE `ID` = 287498;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Bebe Bebe Alce Albino, es una montura muy veloz' WHERE `ID` = 287499;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Raptorcito zandalari negro, es una montura veloz' WHERE `ID` = 287501;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Raptorcito zandalari azul, es una montura veloz' WHERE `ID` = 287502;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Raptorcito zandalari rojo, es una montura veloz' WHERE `ID` = 287503;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Raptorcito zandalari blanco, es una montura veloz' WHERE `ID` = 287504;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Hipopotamito celestial, es una montura veloz' WHERE `ID` = 287517;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Hipopotamito purpura, es una montura veloz' WHERE `ID` = 287518;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Hipopotamito azul, es una montura veloz' WHERE `ID` = 287519;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Hipopotamito verde, es una montura veloz' WHERE `ID` = 287520;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Hipopotamito rojo, es una montura veloz' WHERE `ID` = 287521;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Hipopotamito blanco, es una montura veloz' WHERE `ID` = 287522;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Kart de Carreras Rojo, es una montura muy veloz.' WHERE `ID` = 287523;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Kart de Carreras Azul, es una montura muy veloz.' WHERE `ID` = 287524;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Kart de Carreras Verde, es una montura muy veloz.' WHERE `ID` = 287525;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Kart de Carreras Lila, es una montura muy veloz.' WHERE `ID` = 287526;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Kart de Carreras Amarillo, es una montura muy veloz.' WHERE `ID` = 287527;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Kart de Carreras Celeste, es una montura muy veloz.' WHERE `ID` = 287528;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Kart de Carreras Blanco, es una montura muy veloz.' WHERE `ID` = 287529;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Kart de Carreras Negro, es una montura muy veloz.' WHERE `ID` = 287530;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Everlasting Cinderstalker.' WHERE `ID` = 287531;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Matujero, es una montura veloz y mitica de los mundos Vendetta.' WHERE `ID` = 287532;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Tricoma Loco, esta montura tiene una velocidad extrema.' WHERE `ID` = 287533;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Tricoma Enrabiado, esta montura tiene una velocidad extrema.' WHERE `ID` = 287534;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Tricoma Radiactivo, esta montura tiene una velocidad extrema.' WHERE `ID` = 287535;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Tricoma Mohoso, esta montura tiene una velocidad extrema.' WHERE `ID` = 287536;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Tricoma Helado, esta montura tiene una velocidad extrema.' WHERE `ID` = 287537;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Acechador Illidari, tiene una velocidad sin parangon.' WHERE `ID` = 287538;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Acechador Illidari vil, tiene una velocidad sin parangon.' WHERE `ID` = 287539;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Acechador Illidari azur, tiene una velocidad sin parangon.' WHERE `ID` = 287540;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Acechador Illidari oscuro, tiene una velocidad sin parangon.' WHERE `ID` = 287541;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Sable vil, tiene una velocidad sin parangon.' WHERE `ID` = 287542;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Can de fuerza vil, tiene una velocidad sin parangón.' WHERE `ID` = 287546;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Can de poder vil, es extremadamente veloz.' WHERE `ID` = 287547;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Infernal Llamarada Vil, es extremadamente veloz.' WHERE `ID` = 287548;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Acechador de tumbas, es una montura veloz' WHERE `ID` = 287549;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Ravasaurio engalanado, es una montura veloz' WHERE `ID` = 287550;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Buscavenas saltador, tiene una velocidad sin parangón.' WHERE `ID` = 287555;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Sanguinario desbocado, tiene una velocidad sin parangón.' WHERE `ID` = 287556;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a tu Chungo del Inframundo, es una montura muy veloz.' WHERE `ID` = 287558;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a tu Chungo Zombi del Inframundo, es una montura muy veloz.' WHERE `ID` = 287559;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Infernal Trocescarcha, es extremadamente veloz.' WHERE `ID` = 287561;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Venganza, tiene una velocidad sin parangón.' WHERE `ID` = 287562;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Gargola de piedra caliza, tiene una velocidad sin parangón.' WHERE `ID` = 287563;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Gargola de alabastro, tiene una velocidad sin parangón.' WHERE `ID` = 287564;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Caminamuerte distorsionado por los residuos, tiene una velocidad sin parangón.' WHERE `ID` = 287566;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Radiant Direwolf' WHERE `ID` = 287567;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Sobrestante de Zereth, tiene una velocidad sin parangón.' WHERE `ID` = 287568;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Vermis de ascuas humeante, tiene una velocidad sin parangón.' WHERE `ID` = 287569;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Brutosaurio de caravana, es una montura muy veloz' WHERE `ID` = 287570;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Arygos, el Centinela de la Encrucijada, tiene una velocidad sin parangón.' WHERE `ID` = 287572;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Asaroz, el Desvelado, tiene una velocidad sin parangón.' WHERE `ID` = 287574;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Wrathion Acorazado, tiene una velocidad sin parangón.' WHERE `ID` = 287579;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Gran vermis atiborrada de esencia abisal, tiene una velocidad sin parangón.' WHERE `ID` = 287580;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Gran vermis atiborrada de esencia oscura, tiene una velocidad sin parangón.' WHERE `ID` = 287581;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Gran vermis atiborrada de esencia rosada, tiene una velocidad sin parangón.' WHERE `ID` = 287582;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Gran vermis atiborrada de esencia vil, tiene una velocidad sin parangón.' WHERE `ID` = 287583;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira al Devorador de almas de Pridda, es una montura muy veloz' WHERE `ID` = 287584;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Corredor Nieblabrillante, es una montura muy veloz' WHERE `ID` = 287586;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Cierva de Arden deambulante, es una montura muy veloz' WHERE `ID` = 287588;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Corcel de Zereth carcinizado, tiene una velocidad sin parangón.' WHERE `ID` = 287589;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Sable de runas, es una montura muy veloz' WHERE `ID` = 287592;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Gusano del abismo, es extremadamente veloz.' WHERE `ID` = 287593;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Gusano mental del amante de enigmas, es extremadamente veloz.' WHERE `ID` = 287594;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Serpiente del abismo, es extremadamente veloz.' WHERE `ID` = 287595;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Serpiente sangrienta de Nazjatar, es extremadamente veloz.' WHERE `ID` = 287596;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sha-touched Spiritclaw' WHERE `ID` = 287597;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Raya de las mareas ankoan, es extremadamente veloz.' WHERE `ID` = 287598;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 287599;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Raya hinchada azsh\\''ari, es extremadamente veloz.' WHERE `ID` = 287600;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Planeador de huesos Kalu\\''ak, es extremadamente veloz.' WHERE `ID` = 287604;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Faldomero junior, es extremadamente veloz.' WHERE `ID` = 287606;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Faldomero junior bilioso, es extremadamente veloz.' WHERE `ID` = 287607;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Faldomero junior azulado, es extremadamente veloz.' WHERE `ID` = 287608;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Faldomero junior rojillo, es extremadamente veloz.' WHERE `ID` = 287610;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a una Protovermis razaescarcha que se puede montar. Es extremadamente veloz.' WHERE `ID` = 287611;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Garfatormenta Azabache. Es una montura muy veloz.' WHERE `ID` = 287612;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Alatrueno Azabache. Es una montura muy veloz.' WHERE `ID` = 287613;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Rojo, es una montura veloz y mitica de los mundos Vendetta.' WHERE `ID` = 287615;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Rojo, es una montura veloz y mitica de los mundos Vendetta.' WHERE `ID` = 287616;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Wonka Rojo, es una montura veloz y mitica de los mundos Vendetta.' WHERE `ID` = 287617;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Vermis de ascuas humeante, tiene una velocidad sin parangón.' WHERE `ID` = 287619;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Cuervo tormentoso, tiene una velocidad sin parangón.' WHERE `ID` = 287620;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Maligno vil, es extremadamente veloz.' WHERE `ID` = 287621;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Rechinador dientebilis, es extremadamente veloz.' WHERE `ID` = 287622;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Telix el Cuernotormenta, es muy veloz.' WHERE `ID` = 287625;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Todoterreno matujero, tiene una velocidad sin parangón.' WHERE `ID` = 287627;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Grrloc gigantesco. Es una montura muy veloz.' WHERE `ID` = 287628;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Grrloc matujero. Es una montura muy veloz.' WHERE `ID` = 287629;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Pegaso llameante, es una montura muy veloz.' WHERE `ID` = 287630;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Pegaso matujero, es una montura muy veloz.' WHERE `ID` = 287631;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Nube Matujera, esta montura tiene una velocidad extrema.' WHERE `ID` = 287632;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Distorsion de Almas Vil, tiene una velocidad sin parangón.' WHERE `ID` = 287634;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Otterreal Thundertrotter' WHERE `ID` = 287635;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Ursoc, es una montura muy veloz.' WHERE `ID` = 287636;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Rudolf, esta montura tiene una velocidad extrema.' WHERE `ID` = 287638;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Argi, es una montura muy veloz.' WHERE `ID` = 287640;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Ergo, es una montura muy veloz.' WHERE `ID` = 287641;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Irgu, es una montura muy veloz.' WHERE `ID` = 287642;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Orga, es una montura muy veloz.' WHERE `ID` = 287643;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Urge, es una montura muy veloz.' WHERE `ID` = 287644;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Trineo invernal. Es una montura muy veloz.' WHERE `ID` = 287645;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Trineo de Navidad. Es una montura muy veloz.' WHERE `ID` = 287646;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Amalgama de ira, tiene una velocidad sin parangón.' WHERE `ID` = 287651;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Trenecito ChuChu, es muy veloz para ser de juguete.' WHERE `ID` = 287657;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Buzz Lightyear, es muy veloz para ser de juguete.' WHERE `ID` = 287658;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Trenecito divertido, es muy veloz para ser de juguete.' WHERE `ID` = 287660;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Trenecito amoroso, es muy veloz para ser de juguete.' WHERE `ID` = 287661;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Trenecito clasico, es muy veloz para ser de juguete.' WHERE `ID` = 287662;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un MGOD, tiene una velocidad sin parangón.' WHERE `ID` = 287663;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Hundidor Punzante. Recuerda subirte siempre por detrás, si no, te pillará!' WHERE `ID` = 287664;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Ash''adar, Harbinger of the Dawn.' WHERE `ID` = 287665;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Mini Vorquin amoroso, es una montura muy veloz.' WHERE `ID` = 287666;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Vorquin amoroso acorazado, es una montura muy veloz' WHERE `ID` = 287667;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Vorquin amoroso, es una montura muy veloz' WHERE `ID` = 287668;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Profanador de la arboleda, es una montura muy veloz.' WHERE `ID` = 287669;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Loro amoroso, es una montura muy veloz.' WHERE `ID` = 287672;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Jade, el Vidente Brillante, tiene una velocidad sin parangón.' WHERE `ID` = 287673;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Mutonka del amor, es una montura veloz y mitica de los mundos Vendetta.' WHERE `ID` = 287674;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira al Reptadraco de Gladiador obsidiana de Pridda, tiene una velocidad sin parangón.' WHERE `ID` = 287676;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira al Cenizas de Bruzock Rey de Roca Negra, tiene una velocidad sin parangón.' WHERE `ID` = 287677;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases speed by ${$w2}%.' WHERE `ID` = 287679;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Soaring Sky Fox mount.' WHERE `ID` = 287680;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Twilight Sky Prowler mount.' WHERE `ID` = 287681;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 287682;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Chacal Runico Celeste, esta montura esta bendecida por los Dioses con una velocidad extrema.' WHERE `ID` = 287683;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Chacal Runico Puro, esta montura esta bendecida por los Dioses con una velocidad extrema.' WHERE `ID` = 287684;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Chacal Runico Etereo, esta montura esta bendecida por los Dioses con una velocidad extrema.' WHERE `ID` = 287685;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Dark Custom Chopper, esta montura de 2 pasajeros es extremadamente veloz.' WHERE `ID` = 287686;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a un Mecano-Tank modelo 58-B, es una montura muy rapida.' WHERE `ID` = 287687;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a un Mecano-Tank modelo 75-G, es una montura muy rapida.' WHERE `ID` = 287688;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a un Mecano-Tank modelo 50-R, es una montura muy rapida.' WHERE `ID` = 287689;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a un Mecano-Tank modelo 57-B, es una montura muy rapida.' WHERE `ID` = 287690;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a un Mecano-Tank de Guerra, es una montura extramadamente rapida' WHERE `ID` = 287691;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Tigre Espectral Dorado, es una montura extremadamente veloz' WHERE `ID` = 287692;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Majestic Azure Peafowl. This is a flying mount.' WHERE `ID` = 287693;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Sable Mistico Celeste, es una montura veloz' WHERE `ID` = 287694;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Sable Mistico Carmesi, es una montura veloz' WHERE `ID` = 287695;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Sable Mistico Albino, es una montura veloz' WHERE `ID` = 287696;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Velociraptor Agresivo, es una montura veloz' WHERE `ID` = 287697;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Velociraptor Energizante, es una montura veloz' WHERE `ID` = 287698;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Velociraptor Exotico, es una montura veloz' WHERE `ID` = 287699;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Velociraptor Suntuoso, es una montura veloz' WHERE `ID` = 287700;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Oso de Guerra Abisal, es una montura veloz.' WHERE `ID` = 287701;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Oso de Guerra Akafi, es una montura veloz.' WHERE `ID` = 287702;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Oso de Guerra Invernal, es una montura veloz.' WHERE `ID` = 287703;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Oso de Guerra Polar, es una montura extremadamente veloz.' WHERE `ID` = 287704;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Oso de Guerra Pardo, es una montura veloz.' WHERE `ID` = 287705;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Brilliant Sunburst Peafowl. This is a flying mount.' WHERE `ID` = 287706;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Starry Twilight Peafowl. This is a flying mount.' WHERE `ID` = 287707;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Enfriamundos azur, tiene una velocidad sin parangón.' WHERE `ID` = 287710;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Ondeamostacho maravilloso, tiene una velocidad sin parangón.' WHERE `ID` = 287711;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Interceptor TIE. Es una montura voladora extremadamente veloz.' WHERE `ID` = 287712;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Caza TIE. Es una montura voladora extremadamente veloz.' WHERE `ID` = 287713;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Bombardero TIE. Es una montura voladora extremadamente veloz.' WHERE `ID` = 287714;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Interceptor de Anakin Skywalker, tiene una velocidad sin parangón.' WHERE `ID` = 287715;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira el Interceptor de Obi-Wan Kenobi, tiene una velocidad sin parangón.' WHERE `ID` = 287716;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un VectromTM22, tiene una velocidad sin parangón.' WHERE `ID` = 287717;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un VectromTM23, tiene una velocidad sin parangón.' WHERE `ID` = 287718;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira la Razor Crest, tiene una velocidad sin parangón.' WHERE `ID` = 287719;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Tie Fighter, tiene una velocidad sin parangón.' WHERE `ID` = 287720;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Infiltrador Sith, tiene una velocidad sin parangón.' WHERE `ID` = 287721;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Tie Whisper, tiene una velocidad sin parangón.' WHERE `ID` = 287722;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un X-Wing, tiene una velocidad sin parangón.' WHERE `ID` = 287723;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Lanzadera de clase Lambda, tiene una velocidad sin parangón.' WHERE `ID` = 287724;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Vaina de Carreras Sebulba, tiene una velocidad sin parangón.' WHERE `ID` = 287725;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu Xj-6 AirSpeeder, tiene una velocidad sin parangón.' WHERE `ID` = 287726;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira tu 74-Z Speeder Bike Tatooine Version, tiene una velocidad sin parangón.' WHERE `ID` = 287727;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira al Destrero jurafauces, esta montura tiene una velocidad espectacular.' WHERE `ID` = 287728;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Deslizador de carga de Tazavesh, esta montura tiene una velocidad espectacular.' WHERE `ID` = 287732;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Deslizador de carga birlado, esta montura tiene una velocidad espectacular.' WHERE `ID` = 287734;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira un Deslizador de carga de plata, esta montura tiene una velocidad espectacular.' WHERE `ID` = 287735;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Blazefang Direwolf' WHERE `ID` = 287736;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses an Inferno Armoredon.' WHERE `ID` = 287741;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Hailstorm Armoredon.' WHERE `ID` = 287742;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Fyrakk, llama de las Sombras, tiene una velocidad sin parangón.' WHERE `ID` = 287745;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira a Fyrakk, el flameante, tiene una velocidad sin parangón.' WHERE `ID` = 287746;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Chopper vil, es extremadamente veloz.' WHERE `ID` = 287747;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira la Chopper del Rey Lich, es extremadamente veloz.' WHERE `ID` = 287750;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira la Chopper de midas, es extremadamente veloz.' WHERE `ID` = 287751;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Escoba espectral roja, es extremadamente veloz.' WHERE `ID` = 287752;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Escoba espectral azul, es extremadamente veloz.' WHERE `ID` = 287753;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Escoba espectral cyan, es extremadamente veloz.' WHERE `ID` = 287754;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Escoba espectral morada, es extremadamente veloz.' WHERE `ID` = 287755;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Escoba espectral amarilla, es extremadamente veloz.' WHERE `ID` = 287756;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Escoba espectral verde, es extremadamente veloz.' WHERE `ID` = 287757;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira al Reptadraco oscuro de Pridda, tiene una velocidad sin parangón.' WHERE `ID` = 287760;
UPDATE `coa_client_spell_description` SET `Description` = 'Invoca y retira una Ventisca vinculada, tiene una velocidad sin parangón.' WHERE `ID` = 287761;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 287844;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases your movement speed by $s2%.' WHERE `ID` = 291020;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 300011;
UPDATE `coa_client_spell_description` SET `Description` = 'Periodic or channeled damage dealt now has a $h% chance to curse your target, applying |cffffffffMind Rot|r.@s:560714:0@' WHERE `ID` = 300300;
UPDATE `coa_client_spell_description` SET `Description` = 'Reaching 60 |cffcfa6ffInsanity|r increases your damage dealt by $573285s1% for $573285d.' WHERE `ID` = 300307;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases your Strength by $s1%.' WHERE `ID` = 300382;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases Armor contribution from items by $s1% and increases your magic resistances by ${$m2+$ppl2}.' WHERE `ID` = 300553;
UPDATE `coa_client_spell_description` SET `Description` = 'Raise your shield and reflect the next harmful spell cast on you within $d.

While active, being hit by a spell restores $500493s1 Energy.' WHERE `ID` = 300927;
UPDATE `coa_client_spell_description` SET `Description` = 'Reduces a creatures movement speed by $303019s1% for $303038d.' WHERE `ID` = 303051;
UPDATE `coa_client_spell_description` SET `Description` = 'Reduces a creatures movement speed by $312813s1% for $303038d.' WHERE `ID` = 312850;
UPDATE `coa_client_spell_description` SET `Description` = 'Reduces a creatures movement speed by $316813s1% for $303038d.' WHERE `ID` = 316850;
UPDATE `coa_client_spell_description` SET `Description` = 'Reduces a creatures movement speed by $320813s1% for $303038d.' WHERE `ID` = 320850;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Amani War Bear. This is a very fast mount.' WHERE `ID` = 343688;
UPDATE `coa_client_spell_description` SET `Description` = 'Break off a piece of Tender Dragonhawk Meat and offer it to Edwin''s Duskhound.' WHERE `ID` = 355164;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bullet Romper Warframe.' WHERE `ID` = 364104;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bullet Romper Warframe.' WHERE `ID` = 364105;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bullet Romper Warframe.' WHERE `ID` = 364106;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bullet Romper Warframe.' WHERE `ID` = 364107;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bullet Romper Warframe.' WHERE `ID` = 364108;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Yellow Nitro Junk.' WHERE `ID` = 364109;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Blue Nitro Junk.' WHERE `ID` = 364110;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Purple Nitro Junk.' WHERE `ID` = 364111;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Red Nitro Junk.' WHERE `ID` = 364112;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Green Nitro Junk.' WHERE `ID` = 364113;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Black Nitro Junk.' WHERE `ID` = 364114;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Armored Alliance Wonka.' WHERE `ID` = 364115;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felsteel Wonka.' WHERE `ID` = 364116;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Armored Horde Wonka.' WHERE `ID` = 364117;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gizmo''s Wonka.' WHERE `ID` = 364118;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Insignia Red Wonka.' WHERE `ID` = 364119;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Insignia Red Wonka.' WHERE `ID` = 364120;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Insignia Red Wonka.' WHERE `ID` = 364121;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Insignia Red Wonka.' WHERE `ID` = 364122;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Insignia Red Wonka.' WHERE `ID` = 364123;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cyan Winged Wonka.' WHERE `ID` = 364124;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cyan Winged Wonka.' WHERE `ID` = 364125;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cyan Winged Wonka.' WHERE `ID` = 364126;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cyan Winged Wonka.' WHERE `ID` = 364127;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cyan Winged Wonka.' WHERE `ID` = 364128;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Purple Winged Wonka.' WHERE `ID` = 364129;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Purple Winged Wonka.' WHERE `ID` = 364130;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Purple Winged Wonka.' WHERE `ID` = 364131;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Purple Winged Wonka.' WHERE `ID` = 364132;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Purple Winged Wonka.' WHERE `ID` = 364133;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Orange Winged Wonka.' WHERE `ID` = 364134;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Orange Winged Wonka.' WHERE `ID` = 364135;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Orange Winged Wonka.' WHERE `ID` = 364136;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Orange Winged Wonka.' WHERE `ID` = 364137;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Orange Winged Wonka.' WHERE `ID` = 364138;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your R.D. 01 X-treme Rocket.' WHERE `ID` = 364139;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your R.D. 01 X-treme Rocket.' WHERE `ID` = 364140;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your R.D. 01 X-treme Rocket.' WHERE `ID` = 364141;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your R.D. 01 X-treme Rocket.' WHERE `ID` = 364142;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your R.D. 01 X-treme Rocket.' WHERE `ID` = 364143;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your G.L.D. 02 X-treme Rocket.' WHERE `ID` = 364144;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your G.L.D. 02 X-treme Rocket.' WHERE `ID` = 364145;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your G.L.D. 02 X-treme Rocket.' WHERE `ID` = 364146;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your G.L.D. 02 X-treme Rocket.' WHERE `ID` = 364147;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your G.L.D. 02 X-treme Rocket.' WHERE `ID` = 364148;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your B.L. 03 X-treme Rocket.' WHERE `ID` = 364149;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your B.L. 03 X-treme Rocket.' WHERE `ID` = 364150;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your B.L. 03 X-treme Rocket.' WHERE `ID` = 364151;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your B.L. 03 X-treme Rocket.' WHERE `ID` = 364152;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your B.L. 03 X-treme Rocket.' WHERE `ID` = 364153;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your P.R.P. 04 X-treme Rocket.' WHERE `ID` = 364154;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your P.R.P. 04 X-treme Rocket.' WHERE `ID` = 364155;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your P.R.P. 04 X-treme Rocket.' WHERE `ID` = 364156;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your P.R.P. 04 X-treme Rocket.' WHERE `ID` = 364157;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your P.R.P. 04 X-treme Rocket.' WHERE `ID` = 364158;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your G.R. 05 X-treme Rocket.' WHERE `ID` = 364159;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your G.R. 05 X-treme Rocket.' WHERE `ID` = 364160;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your G.R. 05 X-treme Rocket.' WHERE `ID` = 364161;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your G.R. 05 X-treme Rocket.' WHERE `ID` = 364162;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your G.R. 05 X-treme Rocket.' WHERE `ID` = 364163;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Golden Crocolisk.' WHERE `ID` = 364164;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Radiant Crocolisk.' WHERE `ID` = 364165;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Midnight Crocolisk.' WHERE `ID` = 364166;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Weathered Crocolisk.' WHERE `ID` = 364167;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Hateful Duck.' WHERE `ID` = 364168;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Hateful Duck.' WHERE `ID` = 364169;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Hateful Duck.' WHERE `ID` = 364170;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Hateful Duck.' WHERE `ID` = 364171;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Hateful Duck.' WHERE `ID` = 364172;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Chestnut Duck.' WHERE `ID` = 364173;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Chestnut Duck.' WHERE `ID` = 364174;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Chestnut Duck.' WHERE `ID` = 364175;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Chestnut Duck.' WHERE `ID` = 364176;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Chestnut Duck.' WHERE `ID` = 364177;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Verdant River Duck.' WHERE `ID` = 364178;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Verdant River Duck.' WHERE `ID` = 364179;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Verdant River Duck.' WHERE `ID` = 364180;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Verdant River Duck.' WHERE `ID` = 364181;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Verdant River Duck.' WHERE `ID` = 364182;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sea Foam Duck.' WHERE `ID` = 364183;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sea Foam Duck.' WHERE `ID` = 364184;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sea Foam Duck.' WHERE `ID` = 364185;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sea Foam Duck.' WHERE `ID` = 364186;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sea Foam Duck.' WHERE `ID` = 364187;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sunray Duck.' WHERE `ID` = 364188;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sunray Duck.' WHERE `ID` = 364189;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sunray Duck.' WHERE `ID` = 364190;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sunray Duck.' WHERE `ID` = 364191;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sunray Duck.' WHERE `ID` = 364192;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lucky Lunar Rocket.' WHERE `ID` = 364193;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lucky Lunar Rocket.' WHERE `ID` = 364194;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lucky Lunar Rocket.' WHERE `ID` = 364195;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lucky Lunar Rocket.' WHERE `ID` = 364196;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lucky Lunar Rocket.' WHERE `ID` = 364197;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sapphire Rocket.' WHERE `ID` = 364198;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sapphire Rocket.' WHERE `ID` = 364199;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sapphire Rocket.' WHERE `ID` = 364200;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sapphire Rocket.' WHERE `ID` = 364201;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sapphire Rocket.' WHERE `ID` = 364202;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Emerald Rocket.' WHERE `ID` = 364203;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Emerald Rocket.' WHERE `ID` = 364204;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Emerald Rocket.' WHERE `ID` = 364205;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Emerald Rocket.' WHERE `ID` = 364206;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Emerald Rocket.' WHERE `ID` = 364207;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cute Pink Rocket.' WHERE `ID` = 364208;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cute Pink Rocket.' WHERE `ID` = 364209;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cute Pink Rocket.' WHERE `ID` = 364210;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cute Pink Rocket.' WHERE `ID` = 364211;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cute Pink Rocket.' WHERE `ID` = 364212;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Golden Lunar Rocket.' WHERE `ID` = 364213;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Golden Lunar Rocket.' WHERE `ID` = 364214;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Golden Lunar Rocket.' WHERE `ID` = 364215;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Golden Lunar Rocket.' WHERE `ID` = 364216;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Golden Lunar Rocket.' WHERE `ID` = 364217;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azzar Faire Rocket.' WHERE `ID` = 364218;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azzar Faire Rocket.' WHERE `ID` = 364219;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azzar Faire Rocket.' WHERE `ID` = 364220;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azzar Faire Rocket.' WHERE `ID` = 364221;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azzar Faire Rocket.' WHERE `ID` = 364222;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Jumping Recycled Robot Talkin.' WHERE `ID` = 364223;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Polished Jumping Recycled Robot Talkin.' WHERE `ID` = 364224;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Jumping Rusty Robot Talkin.' WHERE `ID` = 364225;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Reaver Head.' WHERE `ID` = 364226;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Reaver Head.' WHERE `ID` = 364227;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Reaver Head.' WHERE `ID` = 364228;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Reaver Head.' WHERE `ID` = 364229;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Reaver Head.' WHERE `ID` = 364230;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wrathful Fel Reaver Head.' WHERE `ID` = 364231;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wrathful Fel Reaver Head.' WHERE `ID` = 364232;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wrathful Fel Reaver Head.' WHERE `ID` = 364233;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wrathful Fel Reaver Head.' WHERE `ID` = 364234;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wrathful Fel Reaver Head.' WHERE `ID` = 364235;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable A.B.Y.S.S Platform.' WHERE `ID` = 364236;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable A.B.Y.S.S Platform.' WHERE `ID` = 364237;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable A.B.Y.S.S Platform.' WHERE `ID` = 364238;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable A.B.Y.S.S Platform.' WHERE `ID` = 364239;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable A.B.Y.S.S Platform.' WHERE `ID` = 364240;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Classic Toy Train.' WHERE `ID` = 364241;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Intergalactic Toy Train.' WHERE `ID` = 364242;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Flame Toy Train.' WHERE `ID` = 364243;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sunshine Toy Train.' WHERE `ID` = 364244;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bubblegum Toy Train.' WHERE `ID` = 364245;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Coal Toy Train.' WHERE `ID` = 364246;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Skittering Shadowfang.' WHERE `ID` = 364247;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Black Skittering Shadowfang.' WHERE `ID` = 364248;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scarlet Skittering Shadowfang.' WHERE `ID` = 364249;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Beloved Raptor of an Ancient King.' WHERE `ID` = 364250;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azzar Faire Bear.' WHERE `ID` = 364251;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gizmo Insignia Hat.' WHERE `ID` = 364252;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gizmo Insignia Hat.' WHERE `ID` = 364253;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gizmo Insignia Hat.' WHERE `ID` = 364254;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gizmo Insignia Hat.' WHERE `ID` = 364255;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gizmo Insignia Hat.' WHERE `ID` = 364256;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Great Magic Azzar Faire Ticket.' WHERE `ID` = 364257;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Great Magic Azzar Faire Ticket.' WHERE `ID` = 364258;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Great Magic Azzar Faire Ticket.' WHERE `ID` = 364259;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Great Magic Azzar Faire Ticket.' WHERE `ID` = 364260;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Great Magic Azzar Faire Ticket.' WHERE `ID` = 364261;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lightning Charged Cloud.' WHERE `ID` = 364262;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lightning Charged Cloud.' WHERE `ID` = 364263;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lightning Charged Cloud.' WHERE `ID` = 364264;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lightning Charged Cloud.' WHERE `ID` = 364265;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lightning Charged Cloud.' WHERE `ID` = 364266;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Whispering Snow Cloud.' WHERE `ID` = 364267;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Whispering Snow Cloud.' WHERE `ID` = 364268;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Whispering Snow Cloud.' WHERE `ID` = 364269;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Whispering Snow Cloud.' WHERE `ID` = 364270;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Whispering Snow Cloud.' WHERE `ID` = 364271;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Golden Rain Cloud.' WHERE `ID` = 364272;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Golden Rain Cloud.' WHERE `ID` = 364273;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Golden Rain Cloud.' WHERE `ID` = 364274;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Golden Rain Cloud.' WHERE `ID` = 364275;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Golden Rain Cloud.' WHERE `ID` = 364276;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Melancholic Rain Cloud.' WHERE `ID` = 364277;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Melancholic Rain Cloud.' WHERE `ID` = 364278;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Melancholic Rain Cloud.' WHERE `ID` = 364279;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Melancholic Rain Cloud.' WHERE `ID` = 364280;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Melancholic Rain Cloud.' WHERE `ID` = 364281;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sparkling Cloud.' WHERE `ID` = 364282;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sparkling Cloud.' WHERE `ID` = 364283;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sparkling Cloud.' WHERE `ID` = 364284;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sparkling Cloud.' WHERE `ID` = 364285;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sparkling Cloud.' WHERE `ID` = 364286;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Pink Crystal Snail.' WHERE `ID` = 364287;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Amber Crystal Snail.' WHERE `ID` = 364288;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Charcoal Crystal Snail.' WHERE `ID` = 364289;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azure Crystal Snail.' WHERE `ID` = 364290;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tan Crystal Snail.' WHERE `ID` = 364291;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Jade Crystal Snail.' WHERE `ID` = 364292;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Argent Crystal Snail.' WHERE `ID` = 364293;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ruby Crystal Snail.' WHERE `ID` = 364294;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Russet Crystal Snail.' WHERE `ID` = 364295;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sapphire Crystal Snail.' WHERE `ID` = 364296;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Shiny Tidewater Pincer.' WHERE `ID` = 364297;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tidewater Pincer.' WHERE `ID` = 364298;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Brew barrel.' WHERE `ID` = 364299;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ebony Spiteful Frog.' WHERE `ID` = 364300;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cerulean Spiteful Frog.' WHERE `ID` = 364301;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lemon Spiteful Frog.' WHERE `ID` = 364302;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Verdant Spiteful Frog.' WHERE `ID` = 364303;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Amber Spiteful Frog.' WHERE `ID` = 364304;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Crimson Spiteful Frog.' WHERE `ID` = 364305;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Jumping Faire Robot Talkin.' WHERE `ID` = 364307;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Jumping Azzar Robot Talkin.' WHERE `ID` = 364308;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azzar Faire Anti-gravity Office.' WHERE `ID` = 364343;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azzar Faire Anti-gravity Office.' WHERE `ID` = 364344;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azzar Faire Anti-gravity Office.' WHERE `ID` = 364345;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azzar Faire Anti-gravity Office.' WHERE `ID` = 364346;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azzar Faire Anti-gravity Office.' WHERE `ID` = 364347;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Refined Anti-gravity Office.' WHERE `ID` = 364348;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Refined Anti-gravity Office.' WHERE `ID` = 364349;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Refined Anti-gravity Office.' WHERE `ID` = 364350;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Refined Anti-gravity Office.' WHERE `ID` = 364351;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Refined Anti-gravity Office.' WHERE `ID` = 364352;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Rusty Anti-gravity Office.' WHERE `ID` = 364353;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Rusty Anti-gravity Office.' WHERE `ID` = 364354;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Rusty Anti-gravity Office.' WHERE `ID` = 364355;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Rusty Anti-gravity Office.' WHERE `ID` = 364356;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Rusty Anti-gravity Office.' WHERE `ID` = 364357;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azzar Opulent Anti-gravity Office.' WHERE `ID` = 364358;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azzar Opulent Anti-gravity Office.' WHERE `ID` = 364359;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azzar Opulent Anti-gravity Office.' WHERE `ID` = 364360;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azzar Opulent Anti-gravity Office.' WHERE `ID` = 364361;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azzar Opulent Anti-gravity Office.' WHERE `ID` = 364362;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Green Winged Wonka.' WHERE `ID` = 364394;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Green Winged Wonka.' WHERE `ID` = 364395;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Green Winged Wonka.' WHERE `ID` = 364396;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Green Winged Wonka.' WHERE `ID` = 364397;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Green Winged Wonka.' WHERE `ID` = 364398;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Yellow Winged Wonka.' WHERE `ID` = 364399;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Yellow Winged Wonka.' WHERE `ID` = 364400;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Yellow Winged Wonka.' WHERE `ID` = 364401;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Yellow Winged Wonka.' WHERE `ID` = 364402;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Yellow Winged Wonka.' WHERE `ID` = 364403;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Void''s Escape.' WHERE `ID` = 364430;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Void''s Escape.' WHERE `ID` = 364431;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Void''s Escape.' WHERE `ID` = 364432;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Void''s Escape.' WHERE `ID` = 364433;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Void''s Escape.' WHERE `ID` = 364434;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons a Undead Warhorse, which serves as a mount.' WHERE `ID` = 364435;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons a Undead Charger, which serves as a mount. This is a very fast mount.' WHERE `ID` = 364436;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons a Undead Warhorse, which serves as a mount.' WHERE `ID` = 364437;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons a Undead Charger, which serves as a mount. This is a very fast mount.' WHERE `ID` = 364438;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Mishu. This is a very fast mount.' WHERE `ID` = 364443;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Wildmane. This is a very fast mount.' WHERE `ID` = 364444;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Void Rat.' WHERE `ID` = 364445;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mutant Void Rat.' WHERE `ID` = 364446;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Void Lab Rat.' WHERE `ID` = 364447;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Subjugated Chimeric Embryo.' WHERE `ID` = 364448;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Subjugated Altered Chimeric Embryo.' WHERE `ID` = 364449;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Subjugated Toxic Chimeric Embryo.' WHERE `ID` = 364450;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Black Faire Nestling.' WHERE `ID` = 364451;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Brown Faire Nestling.' WHERE `ID` = 364452;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Green Faire Nestling.' WHERE `ID` = 364453;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Pink Faire Nestling.' WHERE `ID` = 364454;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Yellow Faire Nestling.' WHERE `ID` = 364455;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mech Faire Nestling.' WHERE `ID` = 364456;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your White Faire Nestling.' WHERE `ID` = 364457;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Herbaceous Floral Snail' WHERE `ID` = 364460;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Albino Floral Snail' WHERE `ID` = 364461;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Twilight Floral Snail' WHERE `ID` = 364462;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Autumnal Floral Snail' WHERE `ID` = 364463;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Goblin Tricycle' WHERE `ID` = 364464;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Turbo-Charged Goblin Tricycle' WHERE `ID` = 364465;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Goblin Racing Pod' WHERE `ID` = 364466;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Treasure-Extractor G-774' WHERE `ID` = 364467;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Great Treasure-Extractor G-3000' WHERE `ID` = 364468;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Carnivarus Cutting' WHERE `ID` = 364470;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Carnivarus Cutting' WHERE `ID` = 364471;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Carnivarus Cutting' WHERE `ID` = 364472;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Carnivarus Cutting' WHERE `ID` = 364473;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Carnivarus Cutting' WHERE `ID` = 364474;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Pale Carnivarus Cutting' WHERE `ID` = 364475;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Pale Carnivarus Cutting' WHERE `ID` = 364476;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Pale Carnivarus Cutting' WHERE `ID` = 364477;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Pale Carnivarus Cutting' WHERE `ID` = 364478;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Pale Carnivarus Cutting' WHERE `ID` = 364479;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azure Carnivarus Cutting' WHERE `ID` = 364480;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azure Carnivarus Cutting' WHERE `ID` = 364481;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azure Carnivarus Cutting' WHERE `ID` = 364482;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azure Carnivarus Cutting' WHERE `ID` = 364483;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azure Carnivarus Cutting' WHERE `ID` = 364484;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Crimson Carnivarus Cutting' WHERE `ID` = 364485;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Crimson Carnivarus Cutting' WHERE `ID` = 364486;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Crimson Carnivarus Cutting' WHERE `ID` = 364487;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Crimson Carnivarus Cutting' WHERE `ID` = 364488;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Crimson Carnivarus Cutting' WHERE `ID` = 364489;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Shadow Force' WHERE `ID` = 364490;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Shadow Force' WHERE `ID` = 364491;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Shadow Force' WHERE `ID` = 364492;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Shadow Force' WHERE `ID` = 364493;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Shadow Force' WHERE `ID` = 364494;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Umbral Force' WHERE `ID` = 364495;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Umbral Force' WHERE `ID` = 364496;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Umbral Force' WHERE `ID` = 364497;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Umbral Force' WHERE `ID` = 364498;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Umbral Force' WHERE `ID` = 364499;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Force' WHERE `ID` = 364500;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Force' WHERE `ID` = 364501;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Force' WHERE `ID` = 364502;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Force' WHERE `ID` = 364503;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Force' WHERE `ID` = 364504;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Miniature Legion Ship' WHERE `ID` = 364505;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Miniature Legion Ship' WHERE `ID` = 364506;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Miniature Legion Ship' WHERE `ID` = 364507;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Miniature Legion Ship' WHERE `ID` = 364508;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Miniature Legion Ship' WHERE `ID` = 364509;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Golden Spectral Duck' WHERE `ID` = 364510;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Golden Spectral Duck' WHERE `ID` = 364511;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Golden Spectral Duck' WHERE `ID` = 364512;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Golden Spectral Duck' WHERE `ID` = 364513;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Golden Spectral Duck' WHERE `ID` = 364514;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Silver Spectral Duck' WHERE `ID` = 364515;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Silver Spectral Duck' WHERE `ID` = 364516;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Silver Spectral Duck' WHERE `ID` = 364517;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Silver Spectral Duck' WHERE `ID` = 364518;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Silver Spectral Duck' WHERE `ID` = 364519;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bronze Spectral Duck' WHERE `ID` = 364520;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bronze Spectral Duck' WHERE `ID` = 364521;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bronze Spectral Duck' WHERE `ID` = 364522;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bronze Spectral Duck' WHERE `ID` = 364523;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bronze Spectral Duck' WHERE `ID` = 364524;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Goblin Super Sonic Reactor' WHERE `ID` = 364525;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Goblin Super Sonic Reactor' WHERE `ID` = 364526;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Goblin Super Sonic Reactor' WHERE `ID` = 364527;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Goblin Super Sonic Reactor' WHERE `ID` = 364528;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Goblin Super Sonic Reactor' WHERE `ID` = 364529;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Black Goblin Aerial Propulsor' WHERE `ID` = 364530;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Black Goblin Aerial Propulsor' WHERE `ID` = 364531;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Black Goblin Aerial Propulsor' WHERE `ID` = 364532;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Black Goblin Aerial Propulsor' WHERE `ID` = 364533;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Black Goblin Aerial Propulsor' WHERE `ID` = 364534;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Red Goblin Aerial Propulsor' WHERE `ID` = 364535;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Red Goblin Aerial Propulsor' WHERE `ID` = 364536;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Red Goblin Aerial Propulsor' WHERE `ID` = 364537;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Red Goblin Aerial Propulsor' WHERE `ID` = 364538;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Red Goblin Aerial Propulsor' WHERE `ID` = 364539;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Blue Goblin Aerial Propulsor' WHERE `ID` = 364540;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Blue Goblin Aerial Propulsor' WHERE `ID` = 364541;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Blue Goblin Aerial Propulsor' WHERE `ID` = 364542;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Blue Goblin Aerial Propulsor' WHERE `ID` = 364543;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Blue Goblin Aerial Propulsor' WHERE `ID` = 364544;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Green Goblin Aerial Propulsor' WHERE `ID` = 364545;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Green Goblin Aerial Propulsor' WHERE `ID` = 364546;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Green Goblin Aerial Propulsor' WHERE `ID` = 364547;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Green Goblin Aerial Propulsor' WHERE `ID` = 364548;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Green Goblin Aerial Propulsor' WHERE `ID` = 364549;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Yellow Goblin Aerial Propulsor' WHERE `ID` = 364550;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Yellow Goblin Aerial Propulsor' WHERE `ID` = 364551;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Yellow Goblin Aerial Propulsor' WHERE `ID` = 364552;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Yellow Goblin Aerial Propulsor' WHERE `ID` = 364553;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Yellow Goblin Aerial Propulsor' WHERE `ID` = 364554;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Discarded Aerial Attraction: Series X' WHERE `ID` = 364555;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Discarded Aerial Attraction: Series X' WHERE `ID` = 364556;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Discarded Aerial Attraction: Series X' WHERE `ID` = 364557;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Discarded Aerial Attraction: Series X' WHERE `ID` = 364558;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Discarded Aerial Attraction: Series X' WHERE `ID` = 364559;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Black Rocket-Missile' WHERE `ID` = 364560;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Black Rocket-Missile' WHERE `ID` = 364561;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Black Rocket-Missile' WHERE `ID` = 364562;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Black Rocket-Missile' WHERE `ID` = 364563;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Black Rocket-Missile' WHERE `ID` = 364564;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Blue Rocket-Missile' WHERE `ID` = 364565;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Blue Rocket-Missile' WHERE `ID` = 364566;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Blue Rocket-Missile' WHERE `ID` = 364567;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Blue Rocket-Missile' WHERE `ID` = 364568;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Blue Rocket-Missile' WHERE `ID` = 364569;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Green Rocket-Missile' WHERE `ID` = 364570;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Green Rocket-Missile' WHERE `ID` = 364571;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Green Rocket-Missile' WHERE `ID` = 364572;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Green Rocket-Missile' WHERE `ID` = 364573;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Green Rocket-Missile' WHERE `ID` = 364574;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Purple Rocket-Missile' WHERE `ID` = 364575;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Purple Rocket-Missile' WHERE `ID` = 364576;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Purple Rocket-Missile' WHERE `ID` = 364577;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Purple Rocket-Missile' WHERE `ID` = 364578;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Purple Rocket-Missile' WHERE `ID` = 364579;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Red Rocket-Missile' WHERE `ID` = 364580;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Red Rocket-Missile' WHERE `ID` = 364581;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Red Rocket-Missile' WHERE `ID` = 364582;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Red Rocket-Missile' WHERE `ID` = 364583;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Red Rocket-Missile' WHERE `ID` = 364584;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Red Rocket-Missile' WHERE `ID` = 364585;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Red Rocket-Missile' WHERE `ID` = 364586;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Red Rocket-Missile' WHERE `ID` = 364587;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Red Rocket-Missile' WHERE `ID` = 364588;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unstable Red Rocket-Missile' WHERE `ID` = 364589;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Faire Firecracker' WHERE `ID` = 364590;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Faire Firecracker' WHERE `ID` = 364591;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Faire Firecracker' WHERE `ID` = 364592;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Faire Firecracker' WHERE `ID` = 364593;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Faire Firecracker' WHERE `ID` = 364594;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Encapsulated Void Orb' WHERE `ID` = 364595;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Encapsulated Void Orb' WHERE `ID` = 364596;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Encapsulated Void Orb' WHERE `ID` = 364597;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Encapsulated Void Orb' WHERE `ID` = 364598;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Encapsulated Void Orb' WHERE `ID` = 364599;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Void Combat Airship' WHERE `ID` = 364600;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Void Combat Airship' WHERE `ID` = 364601;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Void Combat Airship' WHERE `ID` = 364602;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Void Combat Airship' WHERE `ID` = 364603;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Void Combat Airship' WHERE `ID` = 364604;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Luxurious Goblin Combat Cruiser' WHERE `ID` = 364605;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Luxurious Goblin Combat Cruiser' WHERE `ID` = 364606;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Luxurious Goblin Combat Cruiser' WHERE `ID` = 364607;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Luxurious Goblin Combat Cruiser' WHERE `ID` = 364608;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Luxurious Goblin Combat Cruiser' WHERE `ID` = 364609;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Blue Gnomish Terratransformer' WHERE `ID` = 364610;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Red Gnomish Terratransformer' WHERE `ID` = 364611;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Red Goblin Terratransformer' WHERE `ID` = 364612;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Yellow Goblin Terratransformer' WHERE `ID` = 364613;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Turbo-Blue Goblin Surfboard' WHERE `ID` = 364614;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Turbo-Blue Goblin Surfboard' WHERE `ID` = 364615;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Turbo-Blue Goblin Surfboard' WHERE `ID` = 364616;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Turbo-Blue Goblin Surfboard' WHERE `ID` = 364617;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Turbo-Blue Goblin Surfboard' WHERE `ID` = 364618;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Turbo-Green Goblin Surfboard' WHERE `ID` = 364619;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Turbo-Green Goblin Surfboard' WHERE `ID` = 364620;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Turbo-Green Goblin Surfboard' WHERE `ID` = 364621;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Turbo-Green Goblin Surfboard' WHERE `ID` = 364622;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Turbo-Green Goblin Surfboard' WHERE `ID` = 364623;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Turbo-Red Goblin Surfboard' WHERE `ID` = 364624;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Turbo-Red Goblin Surfboard' WHERE `ID` = 364625;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Turbo-Red Goblin Surfboard' WHERE `ID` = 364626;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Turbo-Red Goblin Surfboard' WHERE `ID` = 364627;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Turbo-Red Goblin Surfboard' WHERE `ID` = 364628;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Turbo-Ivory Goblin Surfboard' WHERE `ID` = 364629;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Turbo-Ivory Goblin Surfboard' WHERE `ID` = 364630;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Turbo-Ivory Goblin Surfboard' WHERE `ID` = 364631;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Turbo-Ivory Goblin Surfboard' WHERE `ID` = 364632;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Turbo-Ivory Goblin Surfboard' WHERE `ID` = 364633;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Candy Copter.' WHERE `ID` = 364648;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Candy Copter.' WHERE `ID` = 364649;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Candy Copter.' WHERE `ID` = 364650;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Candy Copter.' WHERE `ID` = 364651;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Candy Copter.' WHERE `ID` = 364652;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Candy Copter.' WHERE `ID` = 364653;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Rusty Buzzsaw Ripper' WHERE `ID` = 364688;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Rusty Buzzsaw Ripper' WHERE `ID` = 364689;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Rusty Buzzsaw Ripper' WHERE `ID` = 364690;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Rusty Buzzsaw Ripper' WHERE `ID` = 364691;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Rusty Buzzsaw Ripper' WHERE `ID` = 364692;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azzar Faire Buzzsaw Ripper' WHERE `ID` = 364693;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azzar Faire Buzzsaw Ripper' WHERE `ID` = 364694;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azzar Faire Buzzsaw Ripper' WHERE `ID` = 364695;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azzar Faire Buzzsaw Ripper' WHERE `ID` = 364696;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azzar Faire Buzzsaw Ripper' WHERE `ID` = 364697;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Void Wonka.' WHERE `ID` = 364776;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Insignia Red Wonka.' WHERE `ID` = 364778;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cyan Wonka.' WHERE `ID` = 364779;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Purple Wonka.' WHERE `ID` = 364780;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ochre Wonka.' WHERE `ID` = 364781;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Green Wonka.' WHERE `ID` = 364782;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Yellow Wonka.' WHERE `ID` = 364783;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felcharger' WHERE `ID` = 364830;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wrathful Felcharger' WHERE `ID` = 364831;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Void Charger' WHERE `ID` = 364832;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felsteel Arachnid' WHERE `ID` = 364833;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wrathful Felsteel Arachnid' WHERE `ID` = 364834;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felslate Basilisk' WHERE `ID` = 364835;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Raven' WHERE `ID` = 364836;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Raven' WHERE `ID` = 364837;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Raven' WHERE `ID` = 364838;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Raven' WHERE `ID` = 364839;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Raven' WHERE `ID` = 364840;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Wyvern' WHERE `ID` = 364843;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Wyvern' WHERE `ID` = 364844;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Wyvern' WHERE `ID` = 364845;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Wyvern' WHERE `ID` = 364846;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Wyvern' WHERE `ID` = 364847;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Bat' WHERE `ID` = 364848;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Bat' WHERE `ID` = 364849;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Bat' WHERE `ID` = 364850;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Bat' WHERE `ID` = 364851;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Bat' WHERE `ID` = 364852;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Hippogryph' WHERE `ID` = 364853;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Hippogryph' WHERE `ID` = 364854;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Hippogryph' WHERE `ID` = 364855;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Hippogryph' WHERE `ID` = 364856;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Hippogryph' WHERE `ID` = 364857;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Gryphon' WHERE `ID` = 364858;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Gryphon' WHERE `ID` = 364859;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Gryphon' WHERE `ID` = 364860;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Gryphon' WHERE `ID` = 364861;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Voidbound Gryphon' WHERE `ID` = 364862;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Somber Torment' WHERE `ID` = 364863;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Somber Torment' WHERE `ID` = 364864;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Somber Torment' WHERE `ID` = 364865;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Somber Torment' WHERE `ID` = 364866;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Somber Torment' WHERE `ID` = 364867;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Armored Voidborne Noctivagant' WHERE `ID` = 364868;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Armored Voidborne Noctivagant' WHERE `ID` = 364869;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Armored Voidborne Noctivagant' WHERE `ID` = 364870;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Armored Voidborne Noctivagant' WHERE `ID` = 364871;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Armored Voidborne Noctivagant' WHERE `ID` = 364872;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Armored Voidwing' WHERE `ID` = 364873;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Armored Voidwing' WHERE `ID` = 364874;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Armored Voidwing' WHERE `ID` = 364875;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Armored Voidwing' WHERE `ID` = 364876;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Armored Voidwing' WHERE `ID` = 364877;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lightcharger' WHERE `ID` = 364882;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Darkwell Phoenix' WHERE `ID` = 364884;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Darkwell Phoenix' WHERE `ID` = 364885;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Darkwell Phoenix' WHERE `ID` = 364886;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Darkwell Phoenix' WHERE `ID` = 364887;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Darkwell Phoenix' WHERE `ID` = 364888;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Spiritborne Moose' WHERE `ID` = 364941;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Spiritborne Wolf' WHERE `ID` = 364942;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Spiritborne Spider' WHERE `ID` = 364943;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Rootbound Beast' WHERE `ID` = 364944;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dark Rootbound Beast' WHERE `ID` = 364945;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Pale Rootbound Beast' WHERE `ID` = 364946;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Shadowburn War Yak' WHERE `ID` = 364947;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364948;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ashhorn Mountain Goat' WHERE `ID` = 364949;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364950;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364951;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364952;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364953;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364954;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364955;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364956;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364957;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364958;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364959;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364960;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364961;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364962;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364963;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364964;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364965;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364966;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364967;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364968;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364969;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364970;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364971;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364972;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364973;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364974;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364975;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364976;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364977;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364978;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364979;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364980;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364981;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364982;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364983;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364984;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364985;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364986;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364987;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364989;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364990;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364991;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364992;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364993;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364994;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364995;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364996;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364997;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364998;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 364999;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365000;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365001;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365002;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365003;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365004;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365005;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365006;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365007;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365008;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365009;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ancient Spiritwalker.' WHERE `ID` = 365010;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Subjugated Chimeric Embryo.' WHERE `ID` = 365023;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Subjugated Chimeric Embryo.' WHERE `ID` = 365024;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Subjugated Chimeric Embryo.' WHERE `ID` = 365025;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Subjugated Chimeric Embryo.' WHERE `ID` = 365026;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Subjugated Altered Chimeric Embryo.' WHERE `ID` = 365027;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Subjugated Altered Chimeric Embryo.' WHERE `ID` = 365028;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Subjugated Altered Chimeric Embryo.' WHERE `ID` = 365029;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Subjugated Altered Chimeric Embryo.' WHERE `ID` = 365030;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Subjugated Toxic Chimeric Embryo.' WHERE `ID` = 365031;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Subjugated Toxic Chimeric Embryo.' WHERE `ID` = 365032;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Subjugated Toxic Chimeric Embryo.' WHERE `ID` = 365033;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Subjugated Toxic Chimeric Embryo.' WHERE `ID` = 365034;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Adorned Black Stallion' WHERE `ID` = 365200;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Adorned Bay Stallion' WHERE `ID` = 365201;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Adorned Chestnut Stallion' WHERE `ID` = 365202;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Adorned Grey Stallion' WHERE `ID` = 365203;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Adorned Palomino Stallion' WHERE `ID` = 365204;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Adorned Pale Stallion' WHERE `ID` = 365205;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Adorned Piebald Stallion' WHERE `ID` = 365206;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Adorned Pinto Stallion' WHERE `ID` = 365207;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Adorned Dark Bay Stallion' WHERE `ID` = 365208;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Adorned White Stallion' WHERE `ID` = 365209;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Adorned Undead Stallion' WHERE `ID` = 365210;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Black Riding Yak' WHERE `ID` = 365211;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Midnight Riding Yak' WHERE `ID` = 365212;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Brown Riding Yak' WHERE `ID` = 365213;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bay Riding Yak' WHERE `ID` = 365214;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Armored Riding Yak' WHERE `ID` = 365215;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Blue Riding Yak' WHERE `ID` = 365216;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your White Riding Yak' WHERE `ID` = 365217;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Chestnut Riding Yak' WHERE `ID` = 365218;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Golden Riding Yak' WHERE `ID` = 365219;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ochre Riding Yak' WHERE `ID` = 365220;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Charcoal Riding Yak' WHERE `ID` = 365221;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Black Armored Yak' WHERE `ID` = 365222;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Midnight Armored Yak' WHERE `ID` = 365223;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Brown Armored Yak' WHERE `ID` = 365224;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bay Armored Yak' WHERE `ID` = 365225;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Armored Riding Yak' WHERE `ID` = 365226;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Blue Armored Yak' WHERE `ID` = 365227;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your White Armored Yak' WHERE `ID` = 365228;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Chestnut Armored Yak' WHERE `ID` = 365229;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Golden Armored Yak' WHERE `ID` = 365230;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ochre Armored Yak' WHERE `ID` = 365231;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Charcoal Armored Yak' WHERE `ID` = 365232;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scadeald Goat' WHERE `ID` = 365233;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scadeald Black Goat' WHERE `ID` = 365234;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scadeald Spotted Goat' WHERE `ID` = 365235;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scadeald White Goat' WHERE `ID` = 365236;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scadeald Red Goat' WHERE `ID` = 365237;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scadeald Chestnut Goat' WHERE `ID` = 365238;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scadeald Pale Goat' WHERE `ID` = 365239;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scadeald Battle Goat' WHERE `ID` = 365240;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scadeald Black Battle Goat' WHERE `ID` = 365241;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scadeald Spotted Battle Goat' WHERE `ID` = 365242;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scadeald White Battle Goat' WHERE `ID` = 365243;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scadeald Red Battle Goat' WHERE `ID` = 365244;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scadeald Chestnut Battle Goat' WHERE `ID` = 365245;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scadeald Pale Battle Goat' WHERE `ID` = 365246;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wingless Gryphon' WHERE `ID` = 365247;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365248;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365249;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365250;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365251;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365252;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365253;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dark Iron Armored Yak' WHERE `ID` = 365254;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Undead Armored Horse' WHERE `ID` = 365255;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Goat of Winter' WHERE `ID` = 365256;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Midnight Black Stallion' WHERE `ID` = 365257;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bay Stallion' WHERE `ID` = 365258;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Chestnut Stallion' WHERE `ID` = 365259;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Grey Stallion' WHERE `ID` = 365260;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Palomino Stallion' WHERE `ID` = 365261;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Pale Stallion' WHERE `ID` = 365262;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Piebald Stallion' WHERE `ID` = 365263;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Pinto Stallion' WHERE `ID` = 365264;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dark Bay Stallion' WHERE `ID` = 365265;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your White Stallion' WHERE `ID` = 365266;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Undead Stallion' WHERE `ID` = 365267;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365283;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365284;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365285;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365286;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365287;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365288;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365289;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365290;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365291;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365292;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365293;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365294;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365295;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365296;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365297;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Drakkari War Leopard' WHERE `ID` = 365298;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sapphire War Leopard' WHERE `ID` = 365299;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Amethyst War Leopard' WHERE `ID` = 365300;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ivory War Leopard' WHERE `ID` = 365301;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Shadow War Leopard' WHERE `ID` = 365302;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Umber War Leopard' WHERE `ID` = 365303;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Grimfang War Leopard' WHERE `ID` = 365304;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Nightspot War Leopard' WHERE `ID` = 365305;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dustfang War Leopard' WHERE `ID` = 365306;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Stormhide War Leopard' WHERE `ID` = 365307;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Frostshade War Leopard' WHERE `ID` = 365308;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Emberfang War Leopard' WHERE `ID` = 365309;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Venomhide War Leopard' WHERE `ID` = 365310;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Blighted War Leopard' WHERE `ID` = 365311;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wounded Blightfang' WHERE `ID` = 365312;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365313;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365314;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365315;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365316;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365317;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365318;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365319;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365320;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365321;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365322;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365323;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365324;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365325;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365326;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365327;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your War Prowler' WHERE `ID` = 365328;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cobalt Glacier Prowler' WHERE `ID` = 365329;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mystic Void Prowler' WHERE `ID` = 365330;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ivory Battle Prowler' WHERE `ID` = 365331;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Nightshade Prowler' WHERE `ID` = 365332;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Earthfury Prowler' WHERE `ID` = 365333;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Obsidian Prowler' WHERE `ID` = 365334;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Shadowspot Prowler' WHERE `ID` = 365335;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ashsand Prowler' WHERE `ID` = 365336;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ironstorm Prowler' WHERE `ID` = 365337;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mistfrost Prowler' WHERE `ID` = 365338;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bloodfire Prowler' WHERE `ID` = 365339;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ruin Vile Prowler' WHERE `ID` = 365340;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Blight-Infested Prowler' WHERE `ID` = 365341;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Battle-Scarred Prowler' WHERE `ID` = 365342;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365343;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365344;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365345;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365346;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Glacierfang War Leopard' WHERE `ID` = 365347;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your [PH]' WHERE `ID` = 365348;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Frostbite Prowler' WHERE `ID` = 365349;
UPDATE `coa_client_spell_description` SET `Description` = 'Bound to Morgwena''s Will' WHERE `ID` = 365384;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Crestchroma Chameleon' WHERE `ID` = 365406;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Animatronic Gizmo' WHERE `ID` = 365419;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Animatronic Gizmo' WHERE `ID` = 365420;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Animatronic Gizmo' WHERE `ID` = 365421;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Animatronic Gizmo' WHERE `ID` = 365422;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Animatronic Gizmo' WHERE `ID` = 365423;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Raven' WHERE `ID` = 365426;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Raven' WHERE `ID` = 365427;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Raven' WHERE `ID` = 365428;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Raven' WHERE `ID` = 365429;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Raven' WHERE `ID` = 365430;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Raven' WHERE `ID` = 365431;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Raven' WHERE `ID` = 365432;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Raven' WHERE `ID` = 365433;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Raven' WHERE `ID` = 365434;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Raven' WHERE `ID` = 365435;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Raven' WHERE `ID` = 365436;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Raven' WHERE `ID` = 365437;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Raven' WHERE `ID` = 365438;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Raven' WHERE `ID` = 365439;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Raven' WHERE `ID` = 365440;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Shadowburn Minecart' WHERE `ID` = 365450;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Emberdeep Minecart' WHERE `ID` = 365451;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Titan-Delver Minecart' WHERE `ID` = 365452;
UPDATE `coa_client_spell_description` SET `Description` = 'Awards 250 Runes of Ascension.

4 Silver Marks of War will upgrade into 1 Golden Mark of War.' WHERE `ID` = 413116;
UPDATE `coa_client_spell_description` SET `Description` = 'Awards 1000 Runes of Ascension.' WHERE `ID` = 413117;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Amani War Bear. This is a very fast mount.' WHERE `ID` = 443688;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498614;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498615;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498616;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498617;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498618;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498619;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498620;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Magnificent Flying Carpet mount. This is a very fast mount.' WHERE `ID` = 498631;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Magnificent Flying Carpet mount. This is a very fast mount.' WHERE `ID` = 498632;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Magnificent Flying Carpet mount. This is a very fast mount.' WHERE `ID` = 498633;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Magnificent Flying Carpet mount. This is a very fast mount.' WHERE `ID` = 498634;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Flying Carpet mount. This is a very fast mount.' WHERE `ID` = 498635;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Flying Carpet mount. This is a very fast mount.' WHERE `ID` = 498636;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Flying Carpet mount. This is a very fast mount.' WHERE `ID` = 498637;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable X-51 Nether-Rocket X-TREME mount. This is a very fast mount.' WHERE `ID` = 498638;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable X-51 Nether-Rocket X-TREME mount. This is a very fast mount.' WHERE `ID` = 498639;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable X-51 Nether-Rocket X-TREME mount. This is a very fast mount.' WHERE `ID` = 498640;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable X-51 Nether-Rocket X-TREME mount. This is a very fast mount.' WHERE `ID` = 498641;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable X-51 Nether-Rocket mount. This is a very fast mount.' WHERE `ID` = 498642;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable X-51 Nether-Rocket mount. This is a very fast mount.' WHERE `ID` = 498643;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable X-51 Nether-Rocket mount. This is a very fast mount.' WHERE `ID` = 498644;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Purple Gryphon mount. This is a very fast mount.' WHERE `ID` = 498645;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Purple Gryphon mount. This is a very fast mount.' WHERE `ID` = 498646;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Purple Gryphon mount. This is a very fast mount.' WHERE `ID` = 498647;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Purple Gryphon mount. This is a very fast mount.' WHERE `ID` = 498648;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Green Gryphon mount. This is a very fast mount.' WHERE `ID` = 498649;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Green Gryphon mount. This is a very fast mount.' WHERE `ID` = 498650;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Green Gryphon mount. This is a very fast mount.' WHERE `ID` = 498651;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Green Gryphon mount. This is a very fast mount.' WHERE `ID` = 498652;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Red Gryphon mount. This is a very fast mount.' WHERE `ID` = 498653;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Red Gryphon mount. This is a very fast mount.' WHERE `ID` = 498654;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Red Gryphon mount. This is a very fast mount.' WHERE `ID` = 498655;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Red Gryphon mount. This is a very fast mount.' WHERE `ID` = 498656;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Blue Gryphon mount. This is a very fast mount.' WHERE `ID` = 498657;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Blue Gryphon mount. This is a very fast mount.' WHERE `ID` = 498658;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Blue Gryphon mount. This is a very fast mount.' WHERE `ID` = 498659;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Blue Gryphon mount. This is a very fast mount.' WHERE `ID` = 498660;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Snowy Gryphon mount. This is a very fast mount.' WHERE `ID` = 498661;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Snowy Gryphon mount. This is a very fast mount.' WHERE `ID` = 498662;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Snowy Gryphon mount. This is a very fast mount.' WHERE `ID` = 498663;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Ebon Gryphon mount. This is a very fast mount.' WHERE `ID` = 498664;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Ebon Gryphon mount. This is a very fast mount.' WHERE `ID` = 498665;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Ebon Gryphon mount. This is a very fast mount.' WHERE `ID` = 498666;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Golden Gryphon mount. This is a very fast mount.' WHERE `ID` = 498667;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Golden Gryphon mount. This is a very fast mount.' WHERE `ID` = 498668;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Golden Gryphon mount. This is a very fast mount.' WHERE `ID` = 498669;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Tawny Wind Rider mount. This is a very fast mount.' WHERE `ID` = 498670;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Tawny Wind Rider mount. This is a very fast mount.' WHERE `ID` = 498671;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Tawny Wind Rider mount. This is a very fast mount.' WHERE `ID` = 498672;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Blue Wind Rider mount. This is a very fast mount.' WHERE `ID` = 498673;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Blue Wind Rider mount. This is a very fast mount.' WHERE `ID` = 498674;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Blue Wind Rider mount. This is a very fast mount.' WHERE `ID` = 498675;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Green Wind Rider mount. This is a very fast mount.' WHERE `ID` = 498676;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Green Wind Rider mount. This is a very fast mount.' WHERE `ID` = 498677;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Green Wind Rider mount. This is a very fast mount.' WHERE `ID` = 498678;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Red Wind Rider mount. This is a very fast mount.' WHERE `ID` = 498679;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Red Wind Rider mount. This is a very fast mount.' WHERE `ID` = 498680;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Red Wind Rider mount. This is a very fast mount.' WHERE `ID` = 498681;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Red Wind Rider mount. This is a very fast mount.' WHERE `ID` = 498682;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Green Wind Rider mount. This is a very fast mount.' WHERE `ID` = 498683;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Green Wind Rider mount. This is a very fast mount.' WHERE `ID` = 498684;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Green Wind Rider mount. This is a very fast mount.' WHERE `ID` = 498685;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Green Wind Rider mount. This is a very fast mount.' WHERE `ID` = 498686;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Yellow Wind Rider mount. This is a very fast mount.' WHERE `ID` = 498687;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Yellow Wind Rider mount. This is a very fast mount.' WHERE `ID` = 498688;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Yellow Wind Rider mount. This is a very fast mount.' WHERE `ID` = 498689;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Yellow Wind Rider mount. This is a very fast mount.' WHERE `ID` = 498690;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Purple Wind Rider mount. This is a very fast mount.' WHERE `ID` = 498691;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Purple Wind Rider mount. This is a very fast mount.' WHERE `ID` = 498692;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Purple Wind Rider mount. This is a very fast mount.' WHERE `ID` = 498693;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Purple Wind Rider mount. This is a very fast mount.' WHERE `ID` = 498694;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Green Riding Nether Ray mount. This is a very fast mount.' WHERE `ID` = 498695;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Green Riding Nether Ray mount. This is a very fast mount.' WHERE `ID` = 498696;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Green Riding Nether Ray mount. This is a very fast mount.' WHERE `ID` = 498697;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Green Riding Nether Ray mount. This is a very fast mount.' WHERE `ID` = 498698;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Purple Riding Nether Ray mount. This is a very fast mount.' WHERE `ID` = 498699;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Purple Riding Nether Ray mount. This is a very fast mount.' WHERE `ID` = 498700;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Purple Riding Nether Ray mount. This is a very fast mount.' WHERE `ID` = 498701;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Purple Riding Nether Ray mount. This is a very fast mount.' WHERE `ID` = 498702;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Red Riding Nether Ray mount. This is a very fast mount.' WHERE `ID` = 498703;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Red Riding Nether Ray mount. This is a very fast mount.' WHERE `ID` = 498704;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Red Riding Nether Ray mount. This is a very fast mount.' WHERE `ID` = 498705;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Red Riding Nether Ray mount. This is a very fast mount.' WHERE `ID` = 498706;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Silver Riding Nether Ray mount. This is a very fast mount.' WHERE `ID` = 498707;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Silver Riding Nether Ray mount. This is a very fast mount.' WHERE `ID` = 498708;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Silver Riding Nether Ray mount. This is a very fast mount.' WHERE `ID` = 498709;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Silver Riding Nether Ray mount. This is a very fast mount.' WHERE `ID` = 498710;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Blue Riding Nether Ray mount. This is a very fast mount.' WHERE `ID` = 498711;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Blue Riding Nether Ray mount. This is a very fast mount.' WHERE `ID` = 498712;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Blue Riding Nether Ray mount. This is a very fast mount.' WHERE `ID` = 498713;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Blue Riding Nether Ray mount. This is a very fast mount.' WHERE `ID` = 498714;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Violet Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 498715;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Violet Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 498716;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Violet Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 498717;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Violet Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 498718;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Veridian Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 498719;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Veridian Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 498720;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Veridian Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 498721;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Veridian Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 498722;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Purple Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 498723;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Purple Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 498724;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Purple Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 498725;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Purple Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 498726;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Cobalt Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 498727;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Cobalt Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 498728;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Cobalt Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 498729;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Cobalt Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 498730;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Azure Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 498731;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Azure Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 498732;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Azure Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 498733;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Azure Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 498734;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Onyx Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 498735;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Onyx Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 498736;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Onyx Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 498737;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Onyx Netherwing Drake mount. This is a very fast mount.' WHERE `ID` = 498738;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable phoenix. This is an extremely fast mount.' WHERE `ID` = 498739;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable phoenix. This is an extremely fast mount.

This is an extremely rare mount obtained from a 1% drop chance from Kael''thas!' WHERE `ID` = 498740;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable phoenix. This is an extremely fast mount.

This is an extremely rare mount obtained from a 1% drop chance from Kael''thas!' WHERE `ID` = 498741;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable phoenix. This is an extremely fast mount.

This is an extremely rare mount obtained from a 1% drop chance from Kael''thas!' WHERE `ID` = 498742;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Cenarion War Hippogryph mount. This is a very fast mount.' WHERE `ID` = 498757;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Cenarion War Hippogryph mount. This is a very fast mount.' WHERE `ID` = 498758;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Cenarion War Hippogryph mount. This is a very fast mount.' WHERE `ID` = 498759;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Cenarion War Hippogryph mount. This is a very fast mount.' WHERE `ID` = 498760;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498785;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498786;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498787;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498788;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498789;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498790;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498791;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498792;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498793;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498794;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498795;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498796;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498799;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498800;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498801;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498802;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498803;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498804;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498805;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 498806;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499160;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499161;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499162;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499163;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499164;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499165;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499166;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499167;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499168;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499169;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499170;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499171;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499172;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499173;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499174;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499175;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499176;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499177;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499178;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499179;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499180;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499181;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499182;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499183;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499184;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499185;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499186;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499187;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499188;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499189;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499190;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499191;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499192;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499193;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499194;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499195;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499196;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499197;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499198;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499199;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499200;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499201;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499202;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499203;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499204;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499205;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499206;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499207;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499208;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499209;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499210;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499211;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499212;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499214;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499215;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499216;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499217;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499218;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499220;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499221;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499222;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499223;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499224;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499539;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499540;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499541;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499542;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499566;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499567;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499568;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499569;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499570;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499571;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499572;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499573;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499574;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499575;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499576;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499577;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499578;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499579;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499580;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499581;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499582;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499583;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499584;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499585;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499596;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499597;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499598;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499599;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499600;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Frostcharger. This mount changes depending on your Riding skill and location.' WHERE `ID` = 499601;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Frostcharger. This mount changes depending on your Riding skill and location.' WHERE `ID` = 499602;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the horse called Valorous Charger. This mount changes depending on your Riding skill and location.' WHERE `ID` = 499603;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the horse called Valorous Charger. This mount changes depending on your Riding skill and location.' WHERE `ID` = 499604;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Grinning Reaver.' WHERE `ID` = 499605;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Grinning Reaver.' WHERE `ID` = 499606;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499607;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499608;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499609;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499610;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499611;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499612;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499613;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499614;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499615;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499616;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499617;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499618;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499619;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499620;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499621;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499622;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499623;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499624;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499625;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499626;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499627;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499628;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499629;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499630;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499631;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499632;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499633;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499634;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499635;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499636;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499637;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499638;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499639;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499640;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499641;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499642;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499643;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499644;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499645;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499646;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499647;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499648;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499649;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499650;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499651;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499652;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499653;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499654;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499655;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499656;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499657;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499658;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499659;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499660;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499661;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499662;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499668;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499669;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499670;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Grey Riding Yak.

"Riding Yaks are bred to be slimmer and more agile than their kin."' WHERE `ID` = 499671;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Grey Riding Yak.

"Riding Yaks are bred to be slimmer and more agile than their kin."' WHERE `ID` = 499672;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Grey Riding Yak.

"Riding Yaks are bred to be slimmer and more agile than their kin."' WHERE `ID` = 499673;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Predatory Bloodgazer.

"The sheer amount of raw red berries these fierce omnivors consume gives them their distinctive eye color."' WHERE `ID` = 499674;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Predatory Bloodgazer.

"The sheer amount of raw red berries these fierce omnivors consume gives them their distinctive eye color."' WHERE `ID` = 499675;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Predatory Bloodgazer.

"The sheer amount of raw red berries these fierce omnivors consume gives them their distinctive eye color."' WHERE `ID` = 499676;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Viridian Sharptalon.' WHERE `ID` = 499677;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Viridian Sharptalon.' WHERE `ID` = 499678;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Viridian Sharptalon.' WHERE `ID` = 499679;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Brilliant Direbeak.

"The shimmering hides of these deceptively fierce and coordinated beasts is intended to confuse and disorient prey."' WHERE `ID` = 499680;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Brilliant Direbeak.

"The shimmering hides of these deceptively fierce and coordinated beasts is intended to confuse and disorient prey."' WHERE `ID` = 499681;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Brilliant Direbeak.

"The shimmering hides of these deceptively fierce and coordinated beasts is intended to confuse and disorient prey."' WHERE `ID` = 499682;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Snowfeather Hunter.

"Capable of hiding in a fog bank until prey approaches, then slicing them open with one claw-raised jump."' WHERE `ID` = 499683;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Snowfeather Hunter.

"Capable of hiding in a fog bank until prey approaches, then slicing them open with one claw-raised jump."' WHERE `ID` = 499684;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Snowfeather Hunter.

"Capable of hiding in a fog bank until prey approaches, then slicing them open with one claw-raised jump."' WHERE `ID` = 499685;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lucid Nightmare.

"When riding this mount, your thoughts often wander to far-off places."' WHERE `ID` = 499686;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lucid Nightmare.

"When riding this mount, your thoughts often wander to far-off places."' WHERE `ID` = 499687;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lucid Nightmare.

"When riding this mount, your thoughts often wander to far-off places."' WHERE `ID` = 499688;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499756;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499757;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499758;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499759;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499760;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499761;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499762;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499764;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499765;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499766;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499767;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499768;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499769;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499770;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499771;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499772;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499773;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499774;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499775;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499776;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499777;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499778;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499779;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499780;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499781;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499782;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499783;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499784;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499785;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499786;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499787;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499788;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499789;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Chaotic Runesaber.' WHERE `ID` = 499793;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Chaotic Runesaber.' WHERE `ID` = 499794;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vulpine Familiar.' WHERE `ID` = 499795;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vulpine Familiar.' WHERE `ID` = 499796;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Valarjar Stormwing.' WHERE `ID` = 499797;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Valarjar Stormwing.' WHERE `ID` = 499798;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Golden Vulpine Familiar.' WHERE `ID` = 499799;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Golden Vulpine Familiar.' WHERE `ID` = 499800;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sky Golem.' WHERE `ID` = 499801;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sky Golem.' WHERE `ID` = 499802;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Obsidian Worldbreaker.' WHERE `ID` = 499803;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Obsidian Worldbreaker.' WHERE `ID` = 499804;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your G.M.O.D.' WHERE `ID` = 499805;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your G.M.O.D.' WHERE `ID` = 499806;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499807;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499808;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499809;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499810;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499811;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499812;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Shadow Fel Hound.' WHERE `ID` = 499813;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Shadow Fel Hound.' WHERE `ID` = 499814;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Accursed Wrathsteed.' WHERE `ID` = 499815;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Accursed Wrathsteed.' WHERE `ID` = 499816;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Soulhound.' WHERE `ID` = 499817;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Soulhound.' WHERE `ID` = 499818;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Mystic Runesaber.' WHERE `ID` = 499819;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Mystic Runesaber.' WHERE `ID` = 499820;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499821;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499822;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499823;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Tan Riding Camel.' WHERE `ID` = 499824;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Tan Riding Camel.' WHERE `ID` = 499825;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Tan Riding Camel.' WHERE `ID` = 499826;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Brown Riding Camel.' WHERE `ID` = 499827;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Brown Riding Camel.' WHERE `ID` = 499828;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Brown Riding Camel.' WHERE `ID` = 499829;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Grey Riding Camel.' WHERE `ID` = 499830;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Grey Riding Camel.' WHERE `ID` = 499831;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Grey Riding Camel.' WHERE `ID` = 499832;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable White Riding Camel.' WHERE `ID` = 499833;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable White Riding Camel.' WHERE `ID` = 499834;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable White Riding Camel.' WHERE `ID` = 499835;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Minion of Grumpus.' WHERE `ID` = 499836;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Minion of Grumpus.' WHERE `ID` = 499837;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Minion of Grumpus.' WHERE `ID` = 499838;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Vicious White Bonesteed.' WHERE `ID` = 499839;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Vicious White Bonesteed.' WHERE `ID` = 499840;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Vicious White Bonesteed.' WHERE `ID` = 499841;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499842;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499843;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499844;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499845;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499846;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499847;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499848;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499849;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499850;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499851;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499852;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499853;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499854;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499855;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499856;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499857;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499858;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 499859;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Stonehide Elderhorn.' WHERE `ID` = 499860;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Stonehide Elderhorn.' WHERE `ID` = 499861;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Stonehide Elderhorn.' WHERE `ID` = 499862;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Vicious Black Bonesteed.' WHERE `ID` = 499863;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Vicious Black Bonesteed.' WHERE `ID` = 499864;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Vicious Black Bonesteed.' WHERE `ID` = 499865;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Vicious Black Warsaber.' WHERE `ID` = 499866;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Vicious Black Warsaber.' WHERE `ID` = 499867;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Vicious Black Warsaber.' WHERE `ID` = 499868;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your G.M.O.D.' WHERE `ID` = 499869;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your G.M.O.D.' WHERE `ID` = 499870;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your G.M.O.D.' WHERE `ID` = 499871;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Yellow Marsh Hopper.' WHERE `ID` = 499872;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Yellow Marsh Hopper.' WHERE `ID` = 499873;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Yellow Marsh Hopper.' WHERE `ID` = 499874;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Green Marsh Hopper.' WHERE `ID` = 499875;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Green Marsh Hopper.' WHERE `ID` = 499876;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Green Marsh Hopper.' WHERE `ID` = 499877;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Blue Marsh Hopper.' WHERE `ID` = 499878;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Blue Marsh Hopper.' WHERE `ID` = 499879;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Blue Marsh Hopper.' WHERE `ID` = 499880;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Sandy Nightsaber.' WHERE `ID` = 499881;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Sandy Nightsaber.' WHERE `ID` = 499882;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Sandy Nightsaber.' WHERE `ID` = 499883;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Umber Nightsaber.' WHERE `ID` = 499884;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Umber Nightsaber.' WHERE `ID` = 499885;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Umber Nightsaber.' WHERE `ID` = 499886;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Frightened Kodo.' WHERE `ID` = 499887;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Frightened Kodo.' WHERE `ID` = 499888;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Frightened Kodo.' WHERE `ID` = 499889;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Kaldorei Nightsaber.' WHERE `ID` = 499890;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Kaldorei Nightsaber.' WHERE `ID` = 499891;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Kaldorei Nightsaber.' WHERE `ID` = 499892;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Blackpaw.' WHERE `ID` = 499893;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Blackpaw.' WHERE `ID` = 499894;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Blackpaw.' WHERE `ID` = 499895;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Breezestrider Stallion.' WHERE `ID` = 499902;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Breezestrider Stallion.' WHERE `ID` = 499903;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Breezestrider Stallion.' WHERE `ID` = 499904;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Onyx War Hyena.' WHERE `ID` = 499905;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Onyx War Hyena.' WHERE `ID` = 499906;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Onyx War Hyena.' WHERE `ID` = 499907;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Spectral Tiger. This is a very fast mount.' WHERE `ID` = 499909;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Spectral Tiger.' WHERE `ID` = 499910;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Armored Spectral Tiger.' WHERE `ID` = 499911;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Armored Swift Spectral Tiger. This is a very fast mount.' WHERE `ID` = 499912;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Obsidian Worldbreaker.' WHERE `ID` = 499915;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Obsidian Worldbreaker.' WHERE `ID` = 499916;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Obsidian Worldbreaker.' WHERE `ID` = 499917;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Bloodgorged Crawg.' WHERE `ID` = 499919;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Bloodgorged Crawg.' WHERE `ID` = 499920;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Bloodgorged Crawg.' WHERE `ID` = 499921;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mechagon Peacekeeper.' WHERE `ID` = 499922;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mechagon Peacekeeper.' WHERE `ID` = 499923;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mechagon Peacekeeper.' WHERE `ID` = 499924;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sky Golem.' WHERE `ID` = 499925;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sky Golem.' WHERE `ID` = 499926;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sky Golem.' WHERE `ID` = 499927;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Royal Snapdragon.' WHERE `ID` = 499928;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Royal Snapdragon.' WHERE `ID` = 499929;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Royal Snapdragon.' WHERE `ID` = 499930;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Golden Vulpine Familiar.' WHERE `ID` = 499931;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Golden Vulpine Familiar.' WHERE `ID` = 499932;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Golden Vulpine Familiar.' WHERE `ID` = 499933;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mighty Caravan Brutosaur.' WHERE `ID` = 499935;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mighty Caravan Brutosaur.' WHERE `ID` = 499936;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mighty Caravan Brutosaur.' WHERE `ID` = 499937;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felstalker.' WHERE `ID` = 499938;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felstalker.' WHERE `ID` = 499939;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felstalker.' WHERE `ID` = 499940;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felsaber.' WHERE `ID` = 499941;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felsaber.' WHERE `ID` = 499942;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Felsaber.' WHERE `ID` = 499943;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Valarjar Stormwing.' WHERE `ID` = 499945;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Valarjar Stormwing.' WHERE `ID` = 499946;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Valarjar Stormwing.' WHERE `ID` = 499947;
UPDATE `coa_client_spell_description` SET `Description` = 'Rides and parks an expensive Ascension Lamborghini. This is a very fast ride.' WHERE `ID` = 499948;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Warsong Wolf.' WHERE `ID` = 499982;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Warsong Wolf.' WHERE `ID` = 499983;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Warsong Wolf.' WHERE `ID` = 499984;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Silverwing Nightsaber.' WHERE `ID` = 499985;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Silverwing Nightsaber.' WHERE `ID` = 499986;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Silverwing Nightsaber.' WHERE `ID` = 499987;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vulpine Familiar.' WHERE `ID` = 499988;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vulpine Familiar.' WHERE `ID` = 499989;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vulpine Familiar.' WHERE `ID` = 499990;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mag''har Direwolf.' WHERE `ID` = 499993;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mag''har Direwolf.' WHERE `ID` = 499994;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mag''har Direwolf.' WHERE `ID` = 499995;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Scourgelord''s Deathcharger.' WHERE `ID` = 499996;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Scourgelord''s Deathcharger.' WHERE `ID` = 499997;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Scourgelord''s Deathcharger.' WHERE `ID` = 499998;
UPDATE `coa_client_spell_description` SET `Description` = '$?a802877[|cffff3232][|cffffffff]Requires Mortal Form|r

Blast an enemy for ${$m1+$sps*0.466229} Shadow damage and generates Rage$?s92112[, and 1 stack of |cffffffffThirst|r.@s:706613:0@][.]$?s92113[



Usable while moving.][]' WHERE `ID` = 500125;
UPDATE `coa_client_spell_description` SET `Description` = 'Leap behind an enemy, dealing ${$m2+$ppl2} Physical Damage, dazing them for $/1000;s3 sec, and generating $/10;804864s1 Rage.' WHERE `ID` = 500126;
UPDATE `coa_client_spell_description` SET `Description` = 'Raise your shield, increasing your block chance$?s92105[ $s1%][] and block value by $?s92105[$500613s1%][$s1%] for $d.

While active, blocking an attack restores $500493s1 Energy.' WHERE `ID` = 500168;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases movement speed by $s3%, grants immunity to movement-impairing effects, and prevents you from stopping for $d.

After a short delay, you can recast the ability to stomp the ground, dealing ${$m1+0+$AP*0.1} Physical damage to nearby enemies. If not recast, you will stomp at the end of the duration.' WHERE `ID` = 500170;
UPDATE `coa_client_spell_description` SET `Description` = 'Lock onto a target and begin channeling rapid fire gunshots, dealing $500577s1% Ranged Weapon Damage plus ${$500577m2+$500577ppl2} and generating 1 |cffc7c7c7Scrap|r every $t1 sec for $d.

Scales with modifiers to |cffffffffScrap Shot|r.

Usable while moving.' WHERE `ID` = 500213;
UPDATE `coa_client_spell_description` SET `Description` = 'The target becomes blighted, causing nearby enemies to suffer ${($d*1000/$t1)*($m1+0+$SP*0.169175)} Shadow damage over $d.

After $d, the blight expunges from the target dealing $500217s2 Nature damage.' WHERE `ID` = 500217;
UPDATE `coa_client_spell_description` SET `Description` = 'Become one with the Hivemind.' WHERE `ID` = 500221;
UPDATE `coa_client_spell_description` SET `Description` = 'Become one with the Hivemind.' WHERE `ID` = 500222;
UPDATE `coa_client_spell_description` SET `Description` = 'Become one with the Hivemind.' WHERE `ID` = 500223;
UPDATE `coa_client_spell_description` SET `Description` = 'Become one with the Hivemind.' WHERE `ID` = 500224;
UPDATE `coa_client_spell_description` SET `Description` = 'Become one with the Hivemind.' WHERE `ID` = 500225;
UPDATE `coa_client_spell_description` SET `Description` = 'Raise your shield in challenge at your target, taunting them for $d.' WHERE `ID` = 500257;
UPDATE `coa_client_spell_description` SET `Description` = 'Throw down a |cffffffffStandard of Recovery|r for $d, healing allies within $500266a yds for ${$500248m1+$500248ppl1+$STR*.25} health every $500266t1 sec, scaling with your Strength, and increasing all healing they receive by $500266s2%.

@ext:Only 1 |cffffffffStandard|r can be active at a time.:ext@' WHERE `ID` = 500260;
UPDATE `coa_client_spell_description` SET `Description` = 'Throw down a |cffffffffStandard of Rallying|r for $d, reducing damage taken by $500265s1% and the duration of stun effects on them by $500265s3% on all allies within $500265a1 yds.

@ext:Only 1 |cffffffffStandard|r can be active at a time.:ext@' WHERE `ID` = 500263;
UPDATE `coa_client_spell_description` SET `Description` = 'Teaches you how to transform into an Obsidian Nightwing, allowing you to carry an ally on your back. This is a flying mount.' WHERE `ID` = 500315;
UPDATE `coa_client_spell_description` SET `Description` = 'Teaches you how to transform into an Obsidian Nightwing, allowing you to carry an ally on your back. This is a flying mount.' WHERE `ID` = 500316;
UPDATE `coa_client_spell_description` SET `Description` = 'Teaches you how to transform into an Obsidian Nightwing, allowing you to carry an ally on your back. This is a flying mount.' WHERE `ID` = 500317;
UPDATE `coa_client_spell_description` SET `Description` = 'Teaches you how to transform into an Obsidian Nightwing, allowing you to carry an ally on your back. This is a flying mount.' WHERE `ID` = 500318;
UPDATE `coa_client_spell_description` SET `Description` = 'Teaches you how to transform into an Obsidian Nightwing, allowing you to carry an ally on your back. This is a flying mount.' WHERE `ID` = 500319;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ashen Raven.' WHERE `ID` = 500320;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ashen Raven.' WHERE `ID` = 500321;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ashen Raven.' WHERE `ID` = 500322;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ashen Raven.' WHERE `ID` = 500323;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ashen Raven.' WHERE `ID` = 500324;
UPDATE `coa_client_spell_description` SET `Description` = 'Raise an |cffffffffAbomination|r to aid you in combat, occupying 3 |cffffffffLife Force|r.

It is surrounded by a disease cloud, dealing ${$802353m1+$802353ppl1+$SP*0.25} Nature damage to enemies when they deal damage and reducing their attack speed by $578319s1% for $578319d.

|cff90ee90Command|r: Instantly unleashes an empowered disease cloud around it.' WHERE `ID` = 500335;
UPDATE `coa_client_spell_description` SET `Description` = 'Raise an |cffffffffAbomination|r to aid you in combat, occupying 3 |cffffffffLife Force|r.

It is surrounded by a disease cloud, dealing ${$802353m1+$802353ppl1+$SP*0.25} Nature damage to enemies when they deal damage and reducing their attack speed by $578319s1% for $578319d.

|cff90ee90Command|r: Instantly unleashes an empowered disease cloud around it.' WHERE `ID` = 500365;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mauve Dread Raven.' WHERE `ID` = 500380;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mauve Dread Raven.' WHERE `ID` = 500381;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mauve Dread Raven.' WHERE `ID` = 500382;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mauve Dread Raven.' WHERE `ID` = 500383;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mauve Dread Raven.' WHERE `ID` = 500384;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Rouge Dread Raven.' WHERE `ID` = 500385;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Rouge Dread Raven.' WHERE `ID` = 500386;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Rouge Dread Raven.' WHERE `ID` = 500387;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Rouge Dread Raven.' WHERE `ID` = 500388;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Rouge Dread Raven.' WHERE `ID` = 500389;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sanguine Dread Raven.' WHERE `ID` = 500390;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sanguine Dread Raven.' WHERE `ID` = 500391;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sanguine Dread Raven.' WHERE `ID` = 500392;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sanguine Dread Raven.' WHERE `ID` = 500393;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sanguine Dread Raven.' WHERE `ID` = 500394;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sable Dread Raven.' WHERE `ID` = 500395;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sable Dread Raven.' WHERE `ID` = 500396;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sable Dread Raven.' WHERE `ID` = 500397;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sable Dread Raven.' WHERE `ID` = 500398;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sable Dread Raven.' WHERE `ID` = 500399;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mystic Duskprowler.' WHERE `ID` = 500406;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious Sabertooth.' WHERE `ID` = 500407;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious Sabertooth.' WHERE `ID` = 500408;
UPDATE `coa_client_spell_description` SET `Description` = 'The target becomes blighted, causing nearby enemies to suffer ${($d*1000/$t1)*($m1+0+$SP*0.169175)} Shadow damage over $d.

After $d, the blight expunges from the target dealing $500217s2 Nature damage.' WHERE `ID` = 500456;
UPDATE `coa_client_spell_description` SET `Description` = 'The target becomes blighted, causing nearby enemies to suffer ${($d*1000/$t1)*($m1+0+$SP*0.169175)} Shadow damage over $d.

After $d, the blight expunges from the target dealing $500217s2 Nature damage.' WHERE `ID` = 500457;
UPDATE `coa_client_spell_description` SET `Description` = 'The target becomes blighted, causing nearby enemies to suffer ${($d*1000/$t1)*($m1+0+$SP*0.169175)} Shadow damage over $d.

After $d, the blight expunges from the target dealing $500217s2 Nature damage.' WHERE `ID` = 500458;
UPDATE `coa_client_spell_description` SET `Description` = 'The target becomes blighted, causing nearby enemies to suffer ${($d*1000/$t1)*($m1+0+$SP*0.169175)} Shadow damage over $d.

After $d, the blight expunges from the target dealing $500217s2 Nature damage.' WHERE `ID` = 500459;
UPDATE `coa_client_spell_description` SET `Description` = 'Throw a massive spear at an enemy, dealing ${$m1+0+$AP*0.665} Physical damage, reducing the effectiveness of any healing by $804572s1% for $804572d.' WHERE `ID` = 500463;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons 1 |cffffffffSpectral Scythe|r for each |cff5ee2ffReaped Soul|r active which attack a nearby enemy for $d.$?s301986[ For the duration, damage dealt by |cffffffffSoul Strike|r is increased by $301986s1%.][]



Striking enemies with |cffffffffSoul Strike|r causes the |cFFFFFFFFSpectral Scythe|r to attack that enemy, its sweep striking up to 2 enemies.



Consumes |cff5ee2ffReaped Souls|r and |cff5ee2ffSoul Infusion|r.



@ext:Threat generated by the |cFFFFFFFFSpectral Scythe|r is redirected to the Reaper.:ext@' WHERE `ID` = 500484;
UPDATE `coa_client_spell_description` SET `Description` = 'Throw down a |cffffffffStandard of Spellwarding|r for $d, reducing the spell haste of enemies within $500548a1 yds by $500548s1%.

@ext:Only 1 |cffffffffStandard|r can be active at a time.:ext@' WHERE `ID` = 500547;
UPDATE `coa_client_spell_description` SET `Description` = 'Deals ${($d*1000/$T1)*($m1+0+$SP*.12+$AP*0.115)} Shadow Damage over $d.' WHERE `ID` = 500566;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons 1 |cffffffffSpectral Scythe|r for each |CffffffffReaped Soul|r active, which attack a nearby enemy for $d.$?s301986[ For the duration, damage dealt by |cffffffffSoul Strike|r is increased by $301986s1%.][]

Striking enemies with |cffffffffSoul Strike|r causes the |cFFFFFFFFSpectral Scythe|r to attack that enemy and 5 nearby enemies. Damage dealt this way redirects the threat to you.

Consumes |cff5ee2ffReaped Souls|r and |cff5ee2ffSoul Infusion|r.' WHERE `ID` = 500576;
UPDATE `coa_client_spell_description` SET `Description` = 'Engrave a water rune into your palm, causing your next instance of direct Magic damage within $d to drain the target''s mana equal to $s1% of the damage dealt.

Usable while moving.' WHERE `ID` = 500639;
UPDATE `coa_client_spell_description` SET `Description` = 'Explode with holy power, dealing ${$803153m1+$803153ppl1+$AP*0.25+$sph*.25} Holy damage and triggering |cffffffffZealotry|r every $t3 sec to nearby enemies for $d.@s:801450:0@

While active, your |cffffffffTemple Guardian|r spell has its Energy cost reduced by $s1%.' WHERE `ID` = 500694;
UPDATE `coa_client_spell_description` SET `Description` = 'Whirl forward, dealing ${$m1+0+$AP*.15} Physical damage to enemies in your way.

Not usable while rooted.' WHERE `ID` = 500919;
UPDATE `coa_client_spell_description` SET `Description` = 'Command your pet to shred up to $i enemies within $504669a1 yds, causing them to bleed, dealing ${($504669d*1000/$504669t1)*($504669m1+$504669ppl1+$AP*0.05)} Physical damage over $504669d.' WHERE `ID` = 500940;
UPDATE `coa_client_spell_description` SET `Description` = 'Raise a |cffffffffGhoul|r to aid you in combat occupying 1 |cffffffffLife Force|r.

Its auto attacks restore ${$707000m1+$707000ppl1+(($INT*0.504)+($SP*0.504))*0.07} health to you.

|cff90ee90Command|r: Expels leeching plague that strikes up to $801514i nearby enemies, dealing ${(($INT*0.28+$SP*0.28)*0.2+($INT*0.504+$SP*0.504)*0.2)+$801514m1} Plague damage, and healing you for ${$801514m3+$801514ppl3+$SP*0.22+$INT*.50} for each |cffffffffGhoul|r.' WHERE `ID` = 500971;
UPDATE `coa_client_spell_description` SET `Description` = 'Charge an enemy, dealing ${$m2+0+$AP*0.09996} Physical damage and stunning them for $d.' WHERE `ID` = 501546;
UPDATE `coa_client_spell_description` SET `Description` = 'Charge an enemy, dealing ${$m2+0+$AP*0.09996} Physical damage and stunning them for $d.' WHERE `ID` = 501547;
UPDATE `coa_client_spell_description` SET `Description` = 'Charge an enemy, dealing ${$m2+0+$AP*0.09996} Physical damage and stunning them for $d.' WHERE `ID` = 501548;
UPDATE `coa_client_spell_description` SET `Description` = '$?a802877[|cffff3232][|cffffffff]Requires Mortal Form|r

Blast an enemy for ${$m1+$sps*0.466229} Shadow damage and generates Rage$?s92112[, and 1 stack of |cffffffffThirst|r.@s:706613:0@][.]$?s92113[



Usable while moving.][]' WHERE `ID` = 501607;
UPDATE `coa_client_spell_description` SET `Description` = '$?a802877[|cffff3232][|cffffffff]Requires Mortal Form|r

Blast an enemy for ${$m1+$sps*0.466229} Shadow damage and generates Rage$?s92112[, and 1 stack of |cffffffffThirst|r.@s:706613:0@][.]$?s92113[



Usable while moving.][]' WHERE `ID` = 501608;
UPDATE `coa_client_spell_description` SET `Description` = '$?a802877[|cffff3232][|cffffffff]Requires Mortal Form|r

Blast an enemy for ${$m1+$sps*0.466229} Shadow damage and generates Rage$?s92112[, and 1 stack of |cffffffffThirst|r.@s:706613:0@][.]$?s92113[



Usable while moving.][]' WHERE `ID` = 501609;
UPDATE `coa_client_spell_description` SET `Description` = '$?a802877[|cffff3232][|cffffffff]Requires Mortal Form|r

Blast an enemy for ${$m1+$sps*0.466229} Shadow damage and generates Rage$?s92112[, and 1 stack of |cffffffffThirst|r.@s:706613:0@][.]$?s92113[



Usable while moving.][]' WHERE `ID` = 501610;
UPDATE `coa_client_spell_description` SET `Description` = '$?a802877[|cffff3232][|cffffffff]Requires Mortal Form|r

Blast an enemy for ${$m1+$sps*0.466229} Shadow damage and generates Rage$?s92112[, and 1 stack of |cffffffffThirst|r.@s:706613:0@][.]$?s92113[



Usable while moving.][]' WHERE `ID` = 501611;
UPDATE `coa_client_spell_description` SET `Description` = '$?a802877[|cffff3232][|cffffffff]Requires Mortal Form|r

Blast an enemy for ${$m1+$sps*0.466229} Shadow damage and generates Rage$?s92112[, and 1 stack of |cffffffffThirst|r.@s:706613:0@][.]$?s92113[



Usable while moving.][]' WHERE `ID` = 501612;
UPDATE `coa_client_spell_description` SET `Description` = '$?a802877[|cffff3232][|cffffffff]Requires Mortal Form|r

Blast an enemy for ${$m1+$sps*0.466229} Shadow damage and generates Rage$?s92112[, and 1 stack of |cffffffffThirst|r.@s:706613:0@][.]$?s92113[



Usable while moving.][]' WHERE `ID` = 501613;
UPDATE `coa_client_spell_description` SET `Description` = '$?a802877[|cffff3232][|cffffffff]Requires Mortal Form|r

Blast an enemy for ${$m1+$sps*0.466229} Shadow damage and generates Rage$?s92112[, and 1 stack of |cffffffffThirst|r.@s:706613:0@][.]$?s92113[



Usable while moving.][]' WHERE `ID` = 501614;
UPDATE `coa_client_spell_description` SET `Description` = '$?a802877[|cffff3232][|cffffffff]Requires Mortal Form|r

Form a blood bond, healing a friendly target for ${$m1+0+$SP*0.35+$SPI*0.25} and applying |cffffffffBlood Rituals|r to them, bouncing to up to $i nearby allies.@s:706624:0@' WHERE `ID` = 501623;
UPDATE `coa_client_spell_description` SET `Description` = '$?a802877[|cffff3232][|cffffffff]Requires Mortal Form|r

Form a blood bond, healing a friendly target for ${$m1+0+$SP*0.35+$SPI*0.25} and applying |cffffffffBlood Rituals|r to them, bouncing to up to $i nearby allies.@s:706624:0@' WHERE `ID` = 501624;
UPDATE `coa_client_spell_description` SET `Description` = 'Bloodthorns sprout from an ally for $d, causing ${$m1+0+$sps*0.035} Shadow damage to attackers when hit.' WHERE `ID` = 501662;
UPDATE `coa_client_spell_description` SET `Description` = 'Bloodthorns sprout from an ally for $d, causing ${$m1+0+$sps*0.035} Shadow damage to attackers when hit.' WHERE `ID` = 501663;
UPDATE `coa_client_spell_description` SET `Description` = 'Bloodthorns sprout from an ally for $d, causing ${$m1+0+$sps*0.035} Shadow damage to attackers when hit.' WHERE `ID` = 501664;
UPDATE `coa_client_spell_description` SET `Description` = 'Bloodthorns sprout from an ally for $d, causing ${$m1+0+$sps*0.035} Shadow damage to attackers when hit.' WHERE `ID` = 501665;
UPDATE `coa_client_spell_description` SET `Description` = 'Bloodthorns sprout from an ally for $d, causing ${$m1+0+$sps*0.035} Shadow damage to attackers when hit.' WHERE `ID` = 501666;
UPDATE `coa_client_spell_description` SET `Description` = 'Bloodthorns sprout from an ally for $d, causing ${$m1+0+$sps*0.035} Shadow damage to attackers when hit.' WHERE `ID` = 501667;
UPDATE `coa_client_spell_description` SET `Description` = 'Bloodthorns sprout from an ally for $d, causing ${$m1+0+$sps*0.035} Shadow damage to attackers when hit.' WHERE `ID` = 501668;
UPDATE `coa_client_spell_description` SET `Description` = 'Bloodthorns sprout from an ally for $d, causing ${$m1+0+$sps*0.035} Shadow damage to attackers when hit.' WHERE `ID` = 501669;
UPDATE `coa_client_spell_description` SET `Description` = 'Bloodthorns sprout from an ally for $d, causing ${$m1+0+$sps*0.035} Shadow damage to attackers when hit.' WHERE `ID` = 501670;
UPDATE `coa_client_spell_description` SET `Description` = 'Blast an enemy, dealing ${$m1+0+$spfi*1.13} Fire damage$?s520884[, increased by 15% for each of your Pyromancer periodic effects on the target][].' WHERE `ID` = 502057;
UPDATE `coa_client_spell_description` SET `Description` = 'Blast an enemy, dealing ${$m1+0+$spfi*1.13} Fire damage$?s520884[, increased by 15% for each of your Pyromancer periodic effects on the target][].' WHERE `ID` = 502058;
UPDATE `coa_client_spell_description` SET `Description` = 'Blast an enemy, dealing ${$m1+0+$spfi*1.13} Fire damage$?s520884[, increased by 15% for each of your Pyromancer periodic effects on the target][].' WHERE `ID` = 502059;
UPDATE `coa_client_spell_description` SET `Description` = 'Blast an enemy, dealing ${$m1+0+$spfi*1.13} Fire damage$?s520884[, increased by 15% for each of your Pyromancer periodic effects on the target][].' WHERE `ID` = 502060;
UPDATE `coa_client_spell_description` SET `Description` = 'Blast an enemy, dealing ${$m1+0+$spfi*1.13} Fire damage$?s520884[, increased by 15% for each of your Pyromancer periodic effects on the target][].' WHERE `ID` = 502061;
UPDATE `coa_client_spell_description` SET `Description` = 'Blast an enemy, dealing ${$m1+0+$spfi*1.13} Fire damage$?s520884[, increased by 15% for each of your Pyromancer periodic effects on the target][].' WHERE `ID` = 502062;
UPDATE `coa_client_spell_description` SET `Description` = 'Blast an enemy, dealing ${$m1+0+$spfi*1.13} Fire damage$?s520884[, increased by 15% for each of your Pyromancer periodic effects on the target][].' WHERE `ID` = 502063;
UPDATE `coa_client_spell_description` SET `Description` = '|cffcfa6ffGenerates 10 Insanity|r
Wither an enemy, dealing $o1 Shadow damage over $d. Each instance of damage reduces their periodic healing taken by $706913s1%, stacking up to $?s301317[8][$706913u] times.' WHERE `ID` = 502213;
UPDATE `coa_client_spell_description` SET `Description` = '|cffcfa6ffGenerates 10 Insanity|r
Wither an enemy, dealing $o1 Shadow damage over $d. Each instance of damage reduces their periodic healing taken by $706913s1%, stacking up to $?s301317[8][$706913u] times.' WHERE `ID` = 502214;
UPDATE `coa_client_spell_description` SET `Description` = '|cffcfa6ffGenerates 10 Insanity|r
Wither an enemy, dealing $o1 Shadow damage over $d. Each instance of damage reduces their periodic healing taken by $706913s1%, stacking up to $?s301317[8][$706913u] times.' WHERE `ID` = 502215;
UPDATE `coa_client_spell_description` SET `Description` = '|cffcfa6ffGenerates 10 Insanity|r
Wither an enemy, dealing $o1 Shadow damage over $d. Each instance of damage reduces their periodic healing taken by $706913s1%, stacking up to $?s301317[8][$706913u] times.' WHERE `ID` = 502216;
UPDATE `coa_client_spell_description` SET `Description` = '|cffcfa6ffGenerates 10 Insanity|r
Wither an enemy, dealing $o1 Shadow damage over $d. Each instance of damage reduces their periodic healing taken by $706913s1%, stacking up to $?s301317[8][$706913u] times.' WHERE `ID` = 502217;
UPDATE `coa_client_spell_description` SET `Description` = '|cffcfa6ffGenerates 10 Insanity|r
Wither an enemy, dealing $o1 Shadow damage over $d. Each instance of damage reduces their periodic healing taken by $706913s1%, stacking up to $?s301317[8][$706913u] times.' WHERE `ID` = 502218;
UPDATE `coa_client_spell_description` SET `Description` = '|cffcfa6ffGenerates 10 Insanity|r
Wither an enemy, dealing $o1 Shadow damage over $d. Each instance of damage reduces their periodic healing taken by $706913s1%, stacking up to $?s301317[8][$706913u] times.' WHERE `ID` = 502219;
UPDATE `coa_client_spell_description` SET `Description` = '|cffcfa6ffGenerates 10 Insanity|r
Wither an enemy, dealing $o1 Shadow damage over $d. Each instance of damage reduces their periodic healing taken by $706913s1%, stacking up to $?s301317[8][$706913u] times.' WHERE `ID` = 502220;
UPDATE `coa_client_spell_description` SET `Description` = 'Rend an enemy dealing $s2% Weapon Damage plus ${$m1+0+$AP*.35}, causing you to apply a dark shield to them that absorbs the next ${$m3} healing done to them for $560361d, and generates Runic Power.' WHERE `ID` = 502668;
UPDATE `coa_client_spell_description` SET `Description` = 'Rend an enemy dealing $s2% Weapon Damage plus ${$m1+0+$AP*.35}, causing you to apply a dark shield to them that absorbs the next ${$m3} healing done to them for $560361d, and generates Runic Power.' WHERE `ID` = 502669;
UPDATE `coa_client_spell_description` SET `Description` = 'Rend an enemy dealing $s2% Weapon Damage plus ${$m1+0+$AP*.35}, causing you to apply a dark shield to them that absorbs the next ${$m3} healing done to them for $560361d, and generates Runic Power.' WHERE `ID` = 502670;
UPDATE `coa_client_spell_description` SET `Description` = 'Rend an enemy dealing $s2% Weapon Damage plus ${$m1+0+$AP*.35}, causing you to apply a dark shield to them that absorbs the next ${$m3} healing done to them for $560361d, and generates Runic Power.' WHERE `ID` = 502671;
UPDATE `coa_client_spell_description` SET `Description` = 'Draw blood from up to $i enemies within $a1 yds, dealing ${$m1+0+$AP*0.15} Shadow Damage, ignoring resistances.

Generates $/10;359019s1 Runic Power for each target struck.' WHERE `ID` = 502672;
UPDATE `coa_client_spell_description` SET `Description` = 'Draw blood from up to $i enemies within $a1 yds, dealing ${$m1+0+$AP*0.15} Shadow Damage, ignoring resistances.

Generates $/10;359019s1 Runic Power for each target struck.' WHERE `ID` = 502673;
UPDATE `coa_client_spell_description` SET `Description` = 'Draw blood from up to $i enemies within $a1 yds, dealing ${$m1+0+$AP*0.15} Shadow Damage, ignoring resistances.

Generates $/10;359019s1 Runic Power for each target struck.' WHERE `ID` = 502674;
UPDATE `coa_client_spell_description` SET `Description` = 'Draw blood from up to $i enemies within $a1 yds, dealing ${$m1+0+$AP*0.15} Shadow Damage, ignoring resistances.

Generates $/10;359019s1 Runic Power for each target struck.' WHERE `ID` = 502675;
UPDATE `coa_client_spell_description` SET `Description` = 'Draw blood from up to $i enemies within $a1 yds, dealing ${$m1+0+$AP*0.15} Shadow Damage, ignoring resistances.

Generates $/10;359019s1 Runic Power for each target struck.' WHERE `ID` = 502676;
UPDATE `coa_client_spell_description` SET `Description` = 'Draw blood from up to $i enemies within $a1 yds, dealing ${$m1+0+$AP*0.15} Shadow Damage, ignoring resistances.

Generates $/10;359019s1 Runic Power for each target struck.' WHERE `ID` = 502677;
UPDATE `coa_client_spell_description` SET `Description` = 'Draw blood from up to $i enemies within $a1 yds, dealing ${$m1+0+$AP*0.15} Shadow Damage, ignoring resistances.

Generates $/10;359019s1 Runic Power for each target struck.' WHERE `ID` = 502678;
UPDATE `coa_client_spell_description` SET `Description` = 'Command your pet to shred up to $i enemies within $504670a1 yds, causing them to bleed, dealing ${($504670d*1000/$504670t1)*($504670m1+$504670ppl1+$AP*0.05)} Physical damage over $504670d.' WHERE `ID` = 502725;
UPDATE `coa_client_spell_description` SET `Description` = 'Command your pet to shred up to $i enemies within $504671a1 yds, causing them to bleed, dealing ${($504671d*1000/$504671t1)*($504671m1+$504671ppl1+$AP*0.05)} Physical damage over $504671d.' WHERE `ID` = 502726;
UPDATE `coa_client_spell_description` SET `Description` = 'Command your pet to shred up to $i enemies within $504672a1 yds, causing them to bleed, dealing ${($504672d*1000/$504672t1)*($504672m1+$504672ppl1+$AP*0.05)} Physical damage over $504672d.' WHERE `ID` = 502727;
UPDATE `coa_client_spell_description` SET `Description` = 'Command your pet to shred up to $i enemies within $504673a1 yds, causing them to bleed, dealing ${($504673d*1000/$5046731)*($504673m1+$504673ppl1+$AP*0.05)} Physical damage over $504673d.' WHERE `ID` = 502728;
UPDATE `coa_client_spell_description` SET `Description` = 'Command your pet to shred up to $i enemies within $504674a1 yds, causing them to bleed, dealing ${($504674d*1000/$504674t1)*($504674m1+$504674ppl1+$AP*0.05)} Physical damage over $504674d.' WHERE `ID` = 502729;
UPDATE `coa_client_spell_description` SET `Description` = 'Command your pet to shred up to $i enemies within $504675a1 yds, causing them to bleed, dealing ${($504675d*1000/$504675t1)*($504675m1+$504675ppl1+$AP*0.05)} Physical damage over $504675d.' WHERE `ID` = 502730;
UPDATE `coa_client_spell_description` SET `Description` = 'Command your pet to shred up to $i enemies within $504676a1 yds, causing them to bleed, dealing ${($504676d*1000/$504676t1)*($504676m1+$504676ppl1+$AP*0.05)} Physical damage over $504676d.' WHERE `ID` = 502731;
UPDATE `coa_client_spell_description` SET `Description` = 'Command your pet to shred up to $i enemies within $504684a1 yds, causing them to bleed, dealing ${($504684d*1000/$504684t1)*($504684m1+$504684ppl1+$AP*0.05)} Physical damage over $504684d.' WHERE `ID` = 502732;
UPDATE `coa_client_spell_description` SET `Description` = 'Command your pet to shred up to $i enemies within $504669a1 yds, causing them to bleed, dealing ${($504669d*1000/$504669t1)*($504669m1+$504669ppl1+$AP*0.08)} Physical damage over $504669d.' WHERE `ID` = 502733;
UPDATE `coa_client_spell_description` SET `Description` = '|cff66ccffGrants Motivation|r
Slam the ground, dealing ${$m1+0+$AP*0.4} Physical Damage, scaling with defense rating to nearby enemies$?s572714[ and reducing their casting speed by $572714s1% for $572714d][].

Deals $803131s2% increased damage to enemies affected by |cffffffffLine Formation|r.' WHERE `ID` = 503127;
UPDATE `coa_client_spell_description` SET `Description` = '|cff66ccffGrants Motivation|r
Slam the ground, dealing ${$m1+0+$AP*0.4} Physical Damage, scaling with defense rating to nearby enemies$?s572714[ and reducing their casting speed by $572714s1% for $572714d][].

Deals $803131s2% increased damage to enemies affected by |cffffffffLine Formation|r.' WHERE `ID` = 503128;
UPDATE `coa_client_spell_description` SET `Description` = '|cff66ccffGrants Motivation|r
Slam the ground, dealing ${$m1+0+$AP*0.4} Physical Damage, scaling with defense rating to nearby enemies$?s572714[ and reducing their casting speed by $572714s1% for $572714d][].

Deals $803131s2% increased damage to enemies affected by |cffffffffLine Formation|r.' WHERE `ID` = 503129;
UPDATE `coa_client_spell_description` SET `Description` = '|cff66ccffGrants Motivation|r
Slam the ground, dealing ${$m1+0+$AP*0.4} Physical Damage, scaling with defense rating to nearby enemies$?s572714[ and reducing their casting speed by $572714s1% for $572714d][].

Deals $803131s2% increased damage to enemies affected by |cffffffffLine Formation|r.' WHERE `ID` = 503130;
UPDATE `coa_client_spell_description` SET `Description` = '|cff66ccffGrants Motivation|r
Slam the ground, dealing ${$m1+0+$AP*0.4} Physical Damage, scaling with defense rating to nearby enemies$?s572714[ and reducing their casting speed by $572714s1% for $572714d][].

Deals $803131s2% increased damage to enemies affected by |cffffffffLine Formation|r.' WHERE `ID` = 503131;
UPDATE `coa_client_spell_description` SET `Description` = '|cff66ccffGrants Motivation|r
Slam the ground, dealing ${$m1+0+$AP*0.4} Physical Damage, scaling with defense rating to nearby enemies$?s572714[ and reducing their casting speed by $572714s1% for $572714d][].

Deals $803131s2% increased damage to enemies affected by |cffffffffLine Formation|r.' WHERE `ID` = 503132;
UPDATE `coa_client_spell_description` SET `Description` = '|cff66ccffGrants Motivation|r
Slam the ground, dealing ${$m1+0+$AP*0.4} Physical Damage, scaling with defense rating to nearby enemies$?s572714[ and reducing their casting speed by $572714s1% for $572714d][].

Deals $803131s2% increased damage to enemies affected by |cffffffffLine Formation|r.' WHERE `ID` = 503133;
UPDATE `coa_client_spell_description` SET `Description` = '|cff66ccffGrants Motivation|r
Slam the ground, dealing ${$m1+0+$AP*0.4} Physical Damage, scaling with defense rating to nearby enemies$?s572714[ and reducing their casting speed by $572714s1% for $572714d][].

Deals $803131s2% increased damage to enemies affected by |cffffffffLine Formation|r.' WHERE `ID` = 503134;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases movement speed by $s3%, grants immunity to movement impairing effects, and prevents you from stopping for $d.

After a short delay, you can recast the ability to stomp the ground, dealing ${$m1+0+$AP*0.1} Physical damage to nearby enemies. If not recast, you will stomp at the end of the duration.' WHERE `ID` = 503344;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases movement speed by $s3%, grants immunity to movement impairing effects, and prevents you from stopping for $d.

After a short delay, you can recast the ability to stomp the ground, dealing ${$m1+0+$AP*0.1} Physical damage to nearby enemies. If not recast, you will stomp at the end of the duration.' WHERE `ID` = 503345;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases movement speed by $s3%, grants immunity to movement impairing effects, and prevents you from stopping for $d.

After a short delay, you can recast the ability to stomp the ground, dealing ${$m1+0+$AP*0.1} Physical damage to nearby enemies. If not recast, you will stomp at the end of the duration.' WHERE `ID` = 503346;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases movement speed by $s3%, grants immunity to movement impairing effects, and prevents you from stopping for $d.

After a short delay, you can recast the ability to stomp the ground, dealing ${$m1+0+$AP*0.1} Physical damage to nearby enemies. If not recast, you will stomp at the end of the duration.' WHERE `ID` = 503347;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases movement speed by $s3%, grants immunity to movement impairing effects, and prevents you from stopping for $d.

After a short delay, you can recast the ability to stomp the ground, dealing ${$m1+0+$AP*0.1} Physical damage to nearby enemies. If not recast, you will stomp at the end of the duration.' WHERE `ID` = 503348;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases movement speed by $s3%, grants immunity to movement impairing effects, and prevents you from stopping for $d.

After a short delay, you can recast the ability to stomp the ground, dealing ${$m1+0+$AP*0.1} Physical damage to nearby enemies. If not recast, you will stomp at the end of the duration.' WHERE `ID` = 503349;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases movement speed by $s3%, grants immunity to movement impairing effects, and prevents you from stopping for $d.

After a short delay, you can recast the ability to stomp the ground, dealing ${$m1+0+$AP*0.1} Physical damage to nearby enemies. If not recast, you will stomp at the end of the duration.' WHERE `ID` = 503350;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases movement speed by $s3%, grants immunity to movement impairing effects, and prevents you from stopping for $d.

After a short delay, you can recast the ability to stomp the ground, dealing ${$m1+0+$AP*0.1} Physical damage to nearby enemies. If not recast, you will stomp at the end of the duration.' WHERE `ID` = 503351;
UPDATE `coa_client_spell_description` SET `Description` = '|cFF5ee2ffGenerates 1 Reaped Soul|r

Unleash a wave of souls upon enemies in a $a1 yd cone, causing $s2% of (Weapon Damage plus $s1) Frost damage.' WHERE `ID` = 503531;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases your Agility and Intellect by $s1%.' WHERE `ID` = 503608;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases your Agility and Intellect by $s1%.' WHERE `ID` = 503609;
UPDATE `coa_client_spell_description` SET `Description` = '$?a802877[|cffff3232][|cffffffff]Requires Mortal Form|r

Form a blood bond, healing a friendly target for ${$m1+0+$SP*0.35+$SPI*0.25} and applying |cffffffffBlood Rituals|r to them, bouncing to up to $i nearby allies.@s:706624:0@' WHERE `ID` = 503611;
UPDATE `coa_client_spell_description` SET `Description` = '$?a802877[|cffff3232][|cffffffff]Requires Mortal Form|r

Form a blood bond, healing a friendly target for ${$m1+0+$SP*0.35+$SPI*0.25} and applying |cffffffffBlood Rituals|r to them, bouncing to up to $i nearby allies.@s:706624:0@' WHERE `ID` = 503612;
UPDATE `coa_client_spell_description` SET `Description` = 'Summoning an |cFFFFFFFFIdol|r now increases your Spirit by $503775s1% for $503775d.' WHERE `ID` = 503774;
UPDATE `coa_client_spell_description` SET `Description` = '' WHERE `ID` = 503775;
UPDATE `coa_client_spell_description` SET `Description` = 'Shatter the souls of nearby enemies, dealing ${$AP*0.342} Shadowfrost Damage and horrifying them in place for $d.

Generates 20 Runic Power.' WHERE `ID` = 504014;
UPDATE `coa_client_spell_description` SET `Description` = 'Command your |cffffffffGhouls|r to expel plague, leeching enemies within $801514a1 yds for ${$801514m1+$801514ppl1+$SP*0.375+$INT*.5} Plague damage, and healing you for ${$801514m3+$801514ppl3+$SP*0.22+$INT*.50} for each |cffffffffGhoul|r.

@ext:Not usable while in |cFFFFFFFFUndead: Pacify|r.:ext@' WHERE `ID` = 504021;
UPDATE `coa_client_spell_description` SET `Description` = 'Embrace your calling, restoring $s1% of your maximum health and Energy, repeating every $t1 sec for $d.' WHERE `ID` = 504151;
UPDATE `coa_client_spell_description` SET `Description` = 'Curse an enemy, causing them to bleed for $o1 Shadow damage over $d$?s680731[ and instantly regenerate $681031s1% of your maximum Rage][].



All periodic damage dealt to an enemy affected by |cffffffffVampyr''s Kiss|r is replicated on them equal to $681395s1% of the value.' WHERE `ID` = 504275;
UPDATE `coa_client_spell_description` SET `Description` = 'Curse an enemy, causing them to bleed for $o1 Shadow damage over $d$?s680731[ and instantly regenerate $681031s1% of your maximum Rage][].



All periodic damage dealt to an enemy affected by |cffffffffVampyr''s Kiss|r is replicated on them equal to $681395s1% of the value.' WHERE `ID` = 504276;
UPDATE `coa_client_spell_description` SET `Description` = 'Curse an enemy, causing them to bleed for $o1 Shadow damage over $d$?s680731[ and instantly regenerate $681031s1% of your maximum Rage][].



All periodic damage dealt to an enemy affected by |cffffffffVampyr''s Kiss|r is replicated on them equal to $681395s1% of the value.' WHERE `ID` = 504277;
UPDATE `coa_client_spell_description` SET `Description` = 'Curse an enemy, causing them to bleed for $o1 Shadow damage over $d$?s680731[ and instantly regenerate $681031s1% of your maximum Rage][].



All periodic damage dealt to an enemy affected by |cffffffffVampyr''s Kiss|r is replicated on them equal to $681395s1% of the value.' WHERE `ID` = 504278;
UPDATE `coa_client_spell_description` SET `Description` = 'Curse an enemy, causing them to bleed for $o1 Shadow damage over $d$?s680731[ and instantly regenerate $681031s1% of your maximum Rage][].



All periodic damage dealt to an enemy affected by |cffffffffVampyr''s Kiss|r is replicated on them equal to $681395s1% of the value.' WHERE `ID` = 504279;
UPDATE `coa_client_spell_description` SET `Description` = 'Curse an enemy, causing them to bleed for $o1 Shadow damage over $d$?s680731[ and instantly regenerate $681031s1% of your maximum Rage][].



All periodic damage dealt to an enemy affected by |cffffffffVampyr''s Kiss|r is replicated on them equal to $681395s1% of the value.' WHERE `ID` = 504280;
UPDATE `coa_client_spell_description` SET `Description` = 'Curse an enemy, causing them to bleed for $o1 Shadow damage over $d$?s680731[ and instantly regenerate $681031s1% of your maximum Rage][].



All periodic damage dealt to an enemy affected by |cffffffffVampyr''s Kiss|r is replicated on them equal to $681395s1% of the value.' WHERE `ID` = 504281;
UPDATE `coa_client_spell_description` SET `Description` = 'Strike all nearby enemies for $s1% Weapon Damage plus ${$m2+0}.



Damage dealt harvests a |cffffffffSoul Fragment|r, up to a maximum of 2.' WHERE `ID` = 504537;
UPDATE `coa_client_spell_description` SET `Description` = 'Removes and grants immunity to disorient and incapacitation effects for $d, and restores $s2% of your maximum health.' WHERE `ID` = 504693;
UPDATE `coa_client_spell_description` SET `Description` = 'Your Shadow damage dealt now has a $h% chance to reset the cooldown and reduce the channel time of your next |cffffffffDarkflock|r within $500566d by $500566s1%.' WHERE `ID` = 504742;
UPDATE `coa_client_spell_description` SET `Description` = 'Whirl forward, dealing ${$m1+0+$AP*.15} Physical damage to enemies in your way.

Not usable while rooted.' WHERE `ID` = 504912;
UPDATE `coa_client_spell_description` SET `Description` = 'Whirl forward, dealing ${$m1+0+$AP*.15} Physical damage to enemies in your way.

Not usable while rooted.' WHERE `ID` = 504913;
UPDATE `coa_client_spell_description` SET `Description` = 'Whirl forward, dealing ${$m1+0+$AP*.15} Physical damage to enemies in your way.

Not usable while rooted.' WHERE `ID` = 504914;
UPDATE `coa_client_spell_description` SET `Description` = 'Whirl forward, dealing ${$m1+0+$AP*.15} Physical damage to enemies in your way.

Not usable while rooted.' WHERE `ID` = 504915;
UPDATE `coa_client_spell_description` SET `Description` = 'Whirl forward, dealing ${$m1+0+$AP*.15} Physical damage to enemies in your way.

Not usable while rooted.' WHERE `ID` = 504916;
UPDATE `coa_client_spell_description` SET `Description` = '|cFFFFFFFFUnleash|r: Deals ${$520097m1*$<scalingbp>+$spfi*0.35} Fire Damage and an additional ${($520097d*1000/$520097T2)*($520097m1*$<scalingbp>+$SP*.1)} Fire Damage over $520097d.' WHERE `ID` = 520091;
UPDATE `coa_client_spell_description` SET `Description` = 'Deals ${$m1*$<scalingbp>+$SP*0.35} Fire Damage and an additional ${($d*1000/$T2)*($m2*$<scalingbp>+$SP*.1)} Fire Damage over $d.' WHERE `ID` = 520097;
UPDATE `coa_client_spell_description` SET `Description` = 'For $d, command a flock of crows to deal ${$m1+0+$AP*.25+$SP*1.0625} Shadow damage to enemies in front of you every $t1 sec.' WHERE `ID` = 520270;
UPDATE `coa_client_spell_description` SET `Description` = 'For $d, command a flock of crows to deal ${$m1+0+$AP*.25+$SP*1.0625} Shadow damage to enemies in front of you every $t1 sec.' WHERE `ID` = 520708;
UPDATE `coa_client_spell_description` SET `Description` = 'For $d, command a flock of crows to deal ${$m1+0+$AP*.25+$SP*1.0625} Shadow damage to enemies in front of you every $t1 sec.' WHERE `ID` = 520709;
UPDATE `coa_client_spell_description` SET `Description` = '|cFF66DDFFLevel 30 Passive|r
Increases your attack power by $s1% of your Intellect.' WHERE `ID` = 520851;
UPDATE `coa_client_spell_description` SET `Description` = 'Coalesce a powerful sanguine orb above you, healing up to $524906i allies within $524906a1 yds for ${($524907d*1000/$524907t1)*($524906m1+$524906ppl1+$bh*0.1125+$SPI*0.45+$STA*0.35)} over $524907d.



Generates 2 stacks of |cFFE53935Pooled Vitality|r, and $/10;s3 Rage every $t3 sec.



@ext:Healing scales with Stamina and Spirit:ext@	Healing nearby allies. Generating 2 stacks of |cFFE53935Pooled Vitality|r and $/10;s3 Rage every $t1 sec.' WHERE `ID` = 524907;
UPDATE `coa_client_spell_description` SET `Description` = '' WHERE `ID` = 525050;
UPDATE `coa_client_spell_description` SET `Description` = 'Create a warped sigil that bends hostile force away from you, deflecting all spells and abilities for $d, but making you unable to attack or cast spells.

Casters whose magic is deflected are silenced for $525066d.' WHERE `ID` = 525065;
UPDATE `coa_client_spell_description` SET `Description` = 'Leap upon a divine steed, increasing your movement speed by $527023s2% and causing you to trample nearby enemies for ${$527270m3+$527270ppl3+$AP*.2+$sph*.4} Holy Damage and slow their movement speed by $527271s1% for $527271d, every $527270t3 sec for $d.

Casting spells or abilities will end this effect early.' WHERE `ID` = 527272;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 530415;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 530416;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 530417;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 530418;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 530419;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 530420;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 530421;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 530422;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 530423;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 530424;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 530425;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 530426;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 530427;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 530428;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 530429;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 530430;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 530431;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 530432;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 530433;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 530434;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 530435;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 530436;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 530437;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 530438;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tuskarr Shoreglider.' WHERE `ID` = 530439;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tuskarr Shoreglider.' WHERE `ID` = 530440;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tuskarr Shoreglider.' WHERE `ID` = 530441;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tuskarr Shoreglider.' WHERE `ID` = 530442;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tuskarr Shoreglider.' WHERE `ID` = 530443;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Water).' WHERE `ID` = 530444;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Water).' WHERE `ID` = 530445;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Water).' WHERE `ID` = 530446;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Water).' WHERE `ID` = 530447;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Water).' WHERE `ID` = 530448;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Fire).' WHERE `ID` = 530449;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Fire).' WHERE `ID` = 530450;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Fire).' WHERE `ID` = 530451;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Fire).' WHERE `ID` = 530452;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Fire).' WHERE `ID` = 530453;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Wind).' WHERE `ID` = 530454;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Wind).' WHERE `ID` = 530455;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Wind).' WHERE `ID` = 530456;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Wind).' WHERE `ID` = 530457;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Wind).' WHERE `ID` = 530458;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felfire Steed.' WHERE `ID` = 530459;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felfire Steed.' WHERE `ID` = 530460;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felfire Steed.' WHERE `ID` = 530461;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felfire Steed.' WHERE `ID` = 530462;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felfire Emberwrym.' WHERE `ID` = 530463;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felfire Emberwrym.' WHERE `ID` = 530464;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felfire Emberwrym.' WHERE `ID` = 530465;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felfire Emberwrym.' WHERE `ID` = 530466;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Felfire).' WHERE `ID` = 530467;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Felfire).' WHERE `ID` = 530468;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Felfire).' WHERE `ID` = 530469;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Felfire).' WHERE `ID` = 530470;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Arcane).' WHERE `ID` = 530471;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Arcane).' WHERE `ID` = 530472;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Arcane).' WHERE `ID` = 530473;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Arcane).' WHERE `ID` = 530474;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Icy).' WHERE `ID` = 530475;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Icy).' WHERE `ID` = 530476;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Icy).' WHERE `ID` = 530477;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Icy).' WHERE `ID` = 530478;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Earth).' WHERE `ID` = 530479;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Earth).' WHERE `ID` = 530480;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Earth).' WHERE `ID` = 530481;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Earth).' WHERE `ID` = 530482;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lu-Wu, The Tiger of Fortune.' WHERE `ID` = 530483;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lu-Wu, The Tiger of Fortune.' WHERE `ID` = 530484;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lu-Wu, The Tiger of Fortune.' WHERE `ID` = 530485;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lu-Wu, The Tiger of Fortune.' WHERE `ID` = 530486;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bi-An, The Tiger of Discipline.' WHERE `ID` = 530487;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bi-An, The Tiger of Discipline.' WHERE `ID` = 530488;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bi-An, The Tiger of Discipline.' WHERE `ID` = 530489;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bi-An, The Tiger of Discipline.' WHERE `ID` = 530490;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Black Vulpine Familiar.' WHERE `ID` = 530491;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Black Vulpine Familiar.' WHERE `ID` = 530492;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Black Vulpine Familiar.' WHERE `ID` = 530493;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Black Vulpine Familiar.' WHERE `ID` = 530494;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Green Vulpine Familiar.' WHERE `ID` = 530495;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Green Vulpine Familiar.' WHERE `ID` = 530496;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Green Vulpine Familiar.' WHERE `ID` = 530497;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Green Vulpine Familiar.' WHERE `ID` = 530498;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Grey Vulpine Familiar.' WHERE `ID` = 530499;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Grey Vulpine Familiar.' WHERE `ID` = 530500;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Grey Vulpine Familiar.' WHERE `ID` = 530501;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Grey Vulpine Familiar.' WHERE `ID` = 530502;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Spectral Familiar.' WHERE `ID` = 530503;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Spectral Familiar.' WHERE `ID` = 530504;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Spectral Familiar.' WHERE `ID` = 530505;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Spectral Familiar.' WHERE `ID` = 530506;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Light Purple Vulpine Familiar.' WHERE `ID` = 530507;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Light Purple Vulpine Familiar.' WHERE `ID` = 530508;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Light Purple Vulpine Familiar.' WHERE `ID` = 530509;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Light Purple Vulpine Familiar.' WHERE `ID` = 530510;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dark Red Vulpine Familiar.' WHERE `ID` = 530511;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dark Red Vulpine Familiar.' WHERE `ID` = 530512;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dark Red Vulpine Familiar.' WHERE `ID` = 530513;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dark Red Vulpine Familiar.' WHERE `ID` = 530514;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Light Red Vulpine Familiar.' WHERE `ID` = 530515;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Light Red Vulpine Familiar.' WHERE `ID` = 530516;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Light Red Vulpine Familiar.' WHERE `ID` = 530517;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Light Red Vulpine Familiar.' WHERE `ID` = 530518;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your White Vulpine Familiar.' WHERE `ID` = 530519;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your White Vulpine Familiar.' WHERE `ID` = 530520;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your White Vulpine Familiar.' WHERE `ID` = 530521;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your White Vulpine Familiar.' WHERE `ID` = 530522;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bloodthirsty Armored Direbat.' WHERE `ID` = 530523;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bloodthirsty Armored Direbat.' WHERE `ID` = 530524;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bloodthirsty Armored Direbat.' WHERE `ID` = 530525;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bloodthirsty Armored Direbat.' WHERE `ID` = 530526;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Moon-Bathed Feline.' WHERE `ID` = 530527;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Moon-Bathed Feline.' WHERE `ID` = 530528;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Moon-Bathed Feline.' WHERE `ID` = 530529;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Moon-Bathed Feline.' WHERE `ID` = 530530;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tangled Dreamweaver.' WHERE `ID` = 530531;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tangled Dreamweaver.' WHERE `ID` = 530532;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tangled Dreamweaver.' WHERE `ID` = 530533;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tangled Dreamweaver.' WHERE `ID` = 530534;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wintertide Dreamweaver.' WHERE `ID` = 530535;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wintertide Dreamweaver.' WHERE `ID` = 530536;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wintertide Dreamweaver.' WHERE `ID` = 530537;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wintertide Dreamweaver.' WHERE `ID` = 530538;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Autumnal Dreamweaver.' WHERE `ID` = 530539;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Autumnal Dreamweaver.' WHERE `ID` = 530540;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Autumnal Dreamweaver.' WHERE `ID` = 530541;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Autumnal Dreamweaver.' WHERE `ID` = 530542;
UPDATE `coa_client_spell_description` SET `Description` = '' WHERE `ID` = 532623;
UPDATE `coa_client_spell_description` SET `Description` = 'Engrave a fire rune into your palm, your next direct damaging spell deals $s1% bonus damage as Fire. Lasts for $d.

Usable while moving.' WHERE `ID` = 534803;
UPDATE `coa_client_spell_description` SET `Description` = 'Engrave a fire rune into your palm, your next direct damaging spell deals $s1% bonus damage as Fire. Lasts for $d.

Usable while moving.' WHERE `ID` = 534804;
UPDATE `coa_client_spell_description` SET `Description` = 'Engrave a fire rune into your palm, your next direct damaging spell deals $s1% bonus damage as Fire. Lasts for $d.

Usable while moving.' WHERE `ID` = 534805;
UPDATE `coa_client_spell_description` SET `Description` = 'Engrave a fire rune into your palm, your next direct damaging spell deals $s1% bonus damage as Fire. Lasts for $d.

Usable while moving.' WHERE `ID` = 534806;
UPDATE `coa_client_spell_description` SET `Description` = 'Engrave a fire rune into your palm, your next direct damaging spell deals $s1% bonus damage as Fire. Lasts for $d.

Usable while moving.' WHERE `ID` = 534807;
UPDATE `coa_client_spell_description` SET `Description` = 'Unleash draconic flames, dealing ${$m1+0+$spfi*0.48} Fire damage to an enemy and up to ${$x1-1} additional nearby enemies.' WHERE `ID` = 535509;
UPDATE `coa_client_spell_description` SET `Description` = 'Unleash draconic flames, dealing ${$m1+0+$spfi*0.48} Fire damage to an enemy and up to ${$x1-1} additional nearby enemies.' WHERE `ID` = 535510;
UPDATE `coa_client_spell_description` SET `Description` = 'Unleash draconic flames, dealing ${$m1+0+$spfi*0.48} Fire damage to an enemy and up to ${$x1-1} additional nearby enemies.' WHERE `ID` = 535511;
UPDATE `coa_client_spell_description` SET `Description` = 'Unleash draconic flames, dealing ${$m1+0+$spfi*0.48} Fire damage to an enemy and up to ${$x1-1} additional nearby enemies.' WHERE `ID` = 535512;
UPDATE `coa_client_spell_description` SET `Description` = '|cFF66DDFFLevel 20 Passive|r
Teaches you |cffffffffPrimal Weapons|r which when used will grant you a bonus based on whether you use one-handed weapons or two-handed weapons.@s:801242:0@@s:704098:0@' WHERE `ID` = 537218;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Amani War Bear. This is a very fast mount.' WHERE `ID` = 543688;
UPDATE `coa_client_spell_description` SET `Description` = 'Reduces Physical Damage taken from the next attack within $556233d by ${(-$556233m1)+$556233ppl1+$AP*0.25}.' WHERE `ID` = 556233;
UPDATE `coa_client_spell_description` SET `Description` = 'Teleport to an enemy, summon a decoy beneath them, and mark them for $d. Dealing melee damage to them adds a stack to this effect, up to $u stacks.

Reactivating this ability within $557326d deals ${$557328m1+$AP*.55} Physical damage to your target, increased by $s3% for each stack on the target, and then teleports you back to your decoy.

Usable while in |cffffffffElude|r.' WHERE `ID` = 557325;
UPDATE `coa_client_spell_description` SET `Description` = 'Reactivating this ability within $557326d deals ${$557328m1+$557328ppl1+$AP*0.55} Physical damage to your target, increased by $557325s3% for each stack of |cFFFFFFFFOutmaneuver|r, and then teleports you back to your decoy.' WHERE `ID` = 557328;
UPDATE `coa_client_spell_description` SET `Description` = 'Bring forth a massive stalagmite from the ground beneath an enemy and up to $?s706173[6][4] nearby enemies, dealing ${$m1+0+$spn*1.2675+$AP*0.12675} Physical damage.

Generates $/10;681356s1 Rage for each target struck.$?s92149[

Generates 1 |cffc6a36aEarthshaping|r.][]

@ext:Shares a cooldown with other |CffffffffSeismic|r spells.:ext@' WHERE `ID` = 560171;
UPDATE `coa_client_spell_description` SET `Description` = 'Bring forth a massive stalagmite from the ground beneath an enemy and up to $?s706173[6][4] nearby enemies, dealing ${$m1+0+$spn*1.2675+$AP*0.12675} Physical damage.

Generates $/10;681356s1 Rage for each target struck.$?s92149[

Generates 1 |cffc6a36aEarthshaping|r.][]

@ext:Shares a cooldown with other |CffffffffSeismic|r spells.:ext@' WHERE `ID` = 560172;
UPDATE `coa_client_spell_description` SET `Description` = 'Bring forth a massive stalagmite from the ground beneath an enemy and up to $?s706173[6][4] nearby enemies, dealing ${$m1+0+$spn*1.2675+$AP*0.12675} Physical damage.

Generates $/10;681356s1 Rage for each target struck.$?s92149[

Generates 1 |cffc6a36aEarthshaping|r.][]

@ext:Shares a cooldown with other |CffffffffSeismic|r spells.:ext@' WHERE `ID` = 560173;
UPDATE `coa_client_spell_description` SET `Description` = 'Bring forth a massive stalagmite from the ground beneath an enemy and up to $?s706173[6][4] nearby enemies, dealing ${$m1+0+$spn*1.2675+$AP*0.12675} Physical damage.

Generates $/10;681356s1 Rage for each target struck.$?s92149[

Generates 1 |cffc6a36aEarthshaping|r.][]

@ext:Shares a cooldown with other |CffffffffSeismic|r spells.:ext@' WHERE `ID` = 560174;
UPDATE `coa_client_spell_description` SET `Description` = 'Bring forth a massive stalagmite from the ground beneath an enemy and up to $?s706173[6][4] nearby enemies, dealing ${$m1+0+$spn*1.2675+$AP*0.12675} Physical damage.

Generates $/10;681356s1 Rage for each target struck.$?s92149[

Generates 1 |cffc6a36aEarthshaping|r.][]

@ext:Shares a cooldown with other |CffffffffSeismic|r spells.:ext@' WHERE `ID` = 560175;
UPDATE `coa_client_spell_description` SET `Description` = '' WHERE `ID` = 560420;
UPDATE `coa_client_spell_description` SET `Description` = 'Force death upon an enemy, dealing ${$m1+0+$AP*.08} Shadowfrost Damage, repeating every $t1 sec for $d, and generates Runic Power.$?s707455[

If the target is below 20% health this effect will persist until they die or until $807418d passes.][]' WHERE `ID` = 560428;
UPDATE `coa_client_spell_description` SET `Description` = 'Force death upon an enemy, dealing ${$m1+0+$AP*.08} Shadowfrost Damage, repeating every $t1 sec for $d, and generates Runic Power.$?s707455[

If the target is below 20% health this effect will persist until they die or until $807418d passes.][]' WHERE `ID` = 560429;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases the critical strike chance and critical damage of |cffffffffReap|r, |cffffffffDeathchaser|R, and |cFFFFFFFFWraithblade|r by $s1% and $s2%.' WHERE `ID` = 560434;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases the all damage dealt by party and raid members by $s1%. Does not stack with similar effects.

In addition, your |cFFFFFFFFUnmake|r and |cFFFFFFFFTimerend|r gain an additional $s2% bonus spell scaling.' WHERE `ID` = 560528;
UPDATE `coa_client_spell_description` SET `Description` = 'Upon fully channeling |cFFFFFFFFCrypt Swarm|r, you summon a |cffffffffRotling|r that will run towards the enemy and explode after $807640t2 sec for ${$500585m1+$500585ppl1+$SP*0.335} Plague damage.' WHERE `ID` = 560800;
UPDATE `coa_client_spell_description` SET `Description` = '|cffffffffSoul Strike|r now steals some of the target''s Strength for $800436d, granting it to you at increased value.' WHERE `ID` = 560919;
UPDATE `coa_client_spell_description` SET `Description` = 'Begin swinging your weapon around you dealing ${$560932m1+$560932ppl1+$AP*.25} Physical Damage to up to $560932i nearby enemies.' WHERE `ID` = 560933;
UPDATE `coa_client_spell_description` SET `Description` = 'Imbues you with the spirit of Leokk increasing melee attack speed by $s1%, stacks up to $u times.' WHERE `ID` = 560974;
UPDATE `coa_client_spell_description` SET `Description` = 'Force death upon an enemy, dealing ${$m1+0+$AP*.08} Shadowfrost Damage, repeating every $t1 sec for $d, and generates Runic Power.$?s707455[

If the target is below 20% health this effect will persist until they die or until $807418d passes.][]' WHERE `ID` = 561032;
UPDATE `coa_client_spell_description` SET `Description` = 'Force death upon an enemy, dealing ${$m1+0+$AP*.08} Shadowfrost Damage, repeating every $t1 sec for $d, and generates Runic Power.$?s707455[

If the target is below 20% health this effect will persist until they die or until $807418d passes.][]' WHERE `ID` = 561033;
UPDATE `coa_client_spell_description` SET `Description` = 'Force death upon an enemy, dealing ${$m1+0+$AP*.08} Shadowfrost Damage, repeating every $t1 sec for $d, and generates Runic Power.$?s707455[

If the target is below 20% health this effect will persist until they die or until $807418d passes.][]' WHERE `ID` = 561034;
UPDATE `coa_client_spell_description` SET `Description` = 'Chant a powerful ritual that brings forth $561316s1 |cffffffffRotting Frost Giant|r near you to aid you in combat for $561316d and generate $/10;561317s1 Runic Power, repeating every $t1 sec for $d.

For the duration, your Undead minions are guaranteed to critically strike.' WHERE `ID` = 561138;
UPDATE `coa_client_spell_description` SET `Description` = 'Casting |cffffffffUnbridled Rage|r now causes you to begin swinging your weapon around you dealing ${$560932m1+$560932ppl1+$AP*.3} Physical damage to up to $560932i nearby enemies over $560933d.' WHERE `ID` = 561359;
UPDATE `coa_client_spell_description` SET `Description` = 'For $d, command a flock of crows to deal ${$m1+0+$AP*.25+$SP*1.0625} Shadow damage to enemies in front of you every $t1 sec.' WHERE `ID` = 562024;
UPDATE `coa_client_spell_description` SET `Description` = 'For $d, command a flock of crows to deal ${$m1+0+$AP*.25+$SP*1.0625} Shadow damage to enemies in front of you every $t1 sec.' WHERE `ID` = 562025;
UPDATE `coa_client_spell_description` SET `Description` = 'Rend an enemy dealing $s2% Weapon Damage plus ${$m1+0+$AP*.35}, causing you to apply a dark shield to them that absorbs the next ${$m3} healing done to them for $560361d, and generates Runic Power.' WHERE `ID` = 567531;
UPDATE `coa_client_spell_description` SET `Description` = 'Rend an enemy dealing $s2% Weapon Damage plus ${$m1+0+$AP*.35}, causing you to apply a dark shield to them that absorbs the next ${$m3} healing done to them for $560361d, and generates Runic Power.' WHERE `ID` = 567532;
UPDATE `coa_client_spell_description` SET `Description` = '|cffcc99ffDepletes 20 Static|r
Channel a storm beam upon an enemy, dealing ${($d*1000/$T1)*($m1+0+$SP*.2)} Frost Damage over $d, scaling with your spell haste.

$?s560020[|cFFFFFFFFBrine|r][|cffffffffShock|r] can be instantly cast while channeling$?s578299[ and deals $567557s3% increased damage][].' WHERE `ID` = 567555;
UPDATE `coa_client_spell_description` SET `Description` = 'Obliterate an enemy, dealing ${$m1+0+$SP*1.05} Chromatic Damage and reducing all spell and ability cooldowns by $802804s1%.' WHERE `ID` = 567589;
UPDATE `coa_client_spell_description` SET `Description` = 'Obliterate an enemy, dealing ${$m1+0+$SP*1.05} Chromatic Damage and reducing all spell and ability cooldowns by $802804s1%.' WHERE `ID` = 567590;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases your Strength by $s1%.' WHERE `ID` = 570100;
UPDATE `coa_client_spell_description` SET `Description` = '' WHERE `ID` = 570159;
UPDATE `coa_client_spell_description` SET `Description` = 'Deals Weapon Damage plus ${$m1+0+$SP*.15}.' WHERE `ID` = 570200;
UPDATE `coa_client_spell_description` SET `Description` = 'Deals Weapon Damage plus ${$m1+0+$SP*.15}.' WHERE `ID` = 570201;
UPDATE `coa_client_spell_description` SET `Description` = 'Deals Weapon Damage plus ${$m1+0+$SP*.15}.' WHERE `ID` = 570202;
UPDATE `coa_client_spell_description` SET `Description` = 'Deals Weapon Damage plus ${$m1+0+$SP*.15}.' WHERE `ID` = 570203;
UPDATE `coa_client_spell_description` SET `Description` = 'Deals Weapon Damage plus ${$m1+0+$SP*.15}.' WHERE `ID` = 570204;
UPDATE `coa_client_spell_description` SET `Description` = 'Deals Weapon Damage plus ${$m1+0+$SP*.15}.' WHERE `ID` = 570205;
UPDATE `coa_client_spell_description` SET `Description` = '|cFF66DDFFLevel 20 Passive|r

Increases your spell penetration by ${-($m1+$ppl1)}, scaling with your level.' WHERE `ID` = 570338;
UPDATE `coa_client_spell_description` SET `Description` = 'Blast an enemy, dealing ${$m1+0+$spfi*1.13} Fire damage$?s520884[, increased by 15% for each of your Pyromancer periodic effects on the target][].' WHERE `ID` = 570750;
UPDATE `coa_client_spell_description` SET `Description` = 'Bloodthorns sprout from all party and raid members for $d, causing ${$m1+0+$sps*0.035} Shadow damage to attackers when hit.' WHERE `ID` = 572116;
UPDATE `coa_client_spell_description` SET `Description` = 'Throw a massive spear at an enemy, dealing ${$m1+0+$AP*0.665} Physical damage, reducing the effectiveness of any healing by $804572s1% for $804572d.' WHERE `ID` = 572142;
UPDATE `coa_client_spell_description` SET `Description` = 'Throw a massive spear at an enemy, dealing ${$m1+0+$AP*0.665} Physical damage, reducing the effectiveness of any healing by $804572s1% for $804572d.' WHERE `ID` = 572143;
UPDATE `coa_client_spell_description` SET `Description` = 'Throw a massive spear at an enemy, dealing ${$m1+0+$AP*0.665} Physical damage, reducing the effectiveness of any healing by $804572s1% for $804572d.' WHERE `ID` = 572144;
UPDATE `coa_client_spell_description` SET `Description` = 'Throw a massive spear at an enemy, dealing ${$m1+0+$AP*0.665} Physical damage, reducing the effectiveness of any healing by $804572s1% for $804572d.' WHERE `ID` = 572145;
UPDATE `coa_client_spell_description` SET `Description` = 'Throw a massive spear at an enemy, dealing ${$m1+0+$AP*0.665} Physical damage, reducing the effectiveness of any healing by $804572s1% for $804572d.' WHERE `ID` = 572146;
UPDATE `coa_client_spell_description` SET `Description` = 'Throw a massive spear at an enemy, dealing ${$m1+0+$AP*0.665} Physical damage, reducing the effectiveness of any healing by $804572s1% for $804572d.' WHERE `ID` = 572147;
UPDATE `coa_client_spell_description` SET `Description` = '$?a802877[|cffff3232][|cffffffff]Requires Mortal Form|r

Blast an enemy for ${$m1+$sps*0.466229} Shadow damage and generates Rage$?s92112[, and 1 stack of |cffffffffThirst|r.@s:706613:0@][.]$?s92113[



Usable while moving.][]' WHERE `ID` = 572332;
UPDATE `coa_client_spell_description` SET `Description` = 'Rend an enemies soul, dealing ${$m1+0+$AP*.36+$sps*.297} Shadow damage, generating Runic Power and causing your attacks to ignore $573320s1% of their Armor for $573320d.' WHERE `ID` = 572341;
UPDATE `coa_client_spell_description` SET `Description` = 'Rend an enemies soul, dealing ${$m1+0+$AP*.36+$sps*.297} Shadow damage, generating Runic Power and causing your attacks to ignore $573320s1% of their Armor for $573320d.' WHERE `ID` = 572342;
UPDATE `coa_client_spell_description` SET `Description` = '$?a802877[|cffff3232][|cffffffff]Requires Mortal Form|r

Form a blood bond, healing a friendly target for ${$m1+0+$SP*0.35+$SPI*0.25} and applying |cffffffffBlood Rituals|r to them, bouncing to up to $i nearby allies.@s:706624:0@' WHERE `ID` = 572575;
UPDATE `coa_client_spell_description` SET `Description` = 'Unleash draconic flames, dealing ${$m1+0+$spfi*0.48} Fire damage to an enemy and up to ${$x1-1} additional nearby enemies.' WHERE `ID` = 572618;
UPDATE `coa_client_spell_description` SET `Description` = 'Unleash draconic flames, dealing ${$m1+0+$spfi*0.48} Fire damage to an enemy and up to ${$x1-1} additional nearby enemies.' WHERE `ID` = 572619;
UPDATE `coa_client_spell_description` SET `Description` = 'Unleash draconic flames, dealing ${$m1+0+$spfi*0.48} Fire damage to an enemy and up to ${$x1-1} additional nearby enemies.' WHERE `ID` = 572620;
UPDATE `coa_client_spell_description` SET `Description` = 'Unleash draconic flames, dealing ${$m1+0+$spfi*0.48} Fire damage to an enemy and up to ${$x1-1} additional nearby enemies.' WHERE `ID` = 572621;
UPDATE `coa_client_spell_description` SET `Description` = 'Unleash draconic flames, dealing ${$m1+0+$spfi*0.48} Fire damage to an enemy and up to ${$x1-1} additional nearby enemies.' WHERE `ID` = 572622;
UPDATE `coa_client_spell_description` SET `Description` = 'Unleash draconic flames, dealing ${$m1+0+$spfi*0.48} Fire damage to an enemy and up to ${$x1-1} additional nearby enemies.' WHERE `ID` = 572623;
UPDATE `coa_client_spell_description` SET `Description` = '' WHERE `ID` = 572625;
UPDATE `coa_client_spell_description` SET `Description` = 'Applies |cFFFFFFFFEclipsing Arrows|r to all party and raid members within $a1 yds.' WHERE `ID` = 572784;
UPDATE `coa_client_spell_description` SET `Description` = 'Play a harrowing melody, dealing ${$m2+0+$AP*.42} Magic damage and reducing all healing received by enemies within $a1 yds by $s1% for $d.

In addition, your next |cffffffffBallad|r within $572820d is free of cost and deals $572820s2% increased damage.' WHERE `ID` = 572821;
UPDATE `coa_client_spell_description` SET `Description` = 'Spin and strike with both weapons dealing $524857s1% Weapon Damage plus ${$524857m2+$spfi*0.2} to up to $i enemies within $a1 yds.

Your main-hand strike will deal Physical damage and your off-hand strike will deal Fire damage.' WHERE `ID` = 572848;
UPDATE `coa_client_spell_description` SET `Description` = '|cffcc99ffDepletes 20 Static|r
Channel a storm beam upon an enemy, dealing ${($d*1000/$T1)*($m1+0+$SP*.2)} Frost Damage over $d, scaling with your spell haste.

$?s560020[|cFFFFFFFFBrine|r][|cffffffffShock|r] can be instantly cast while channeling$?s578299[ and deals $567557s3% increased damage][].' WHERE `ID` = 572861;
UPDATE `coa_client_spell_description` SET `Description` = '|cffcc99ffDepletes 20 Static|r
Channel a storm beam upon an enemy, dealing ${($d*1000/$T1)*($m1+0+$SP*.2)} Frost Damage over $d, scaling with your spell haste.

$?s560020[|cFFFFFFFFBrine|r][|cffffffffShock|r] can be instantly cast while channeling$?s578299[ and deals $567557s3% increased damage][].' WHERE `ID` = 572862;
UPDATE `coa_client_spell_description` SET `Description` = '|cffcc99ffDepletes 20 Static|r
Channel a storm beam upon an enemy, dealing ${($d*1000/$T1)*($m1+0+$SP*.2)} Frost Damage over $d, scaling with your spell haste.

$?s560020[|cFFFFFFFFBrine|r][|cffffffffShock|r] can be instantly cast while channeling$?s578299[ and deals $567557s3% increased damage][].' WHERE `ID` = 572863;
UPDATE `coa_client_spell_description` SET `Description` = '|cffcc99ffDepletes 20 Static|r
Channel a storm beam upon an enemy, dealing ${($d*1000/$T1)*($m1+0+$SP*.2)} Frost Damage over $d, scaling with your spell haste.

$?s560020[|cFFFFFFFFBrine|r][|cffffffffShock|r] can be instantly cast while channeling$?s578299[ and deals $567557s3% increased damage][].' WHERE `ID` = 572864;
UPDATE `coa_client_spell_description` SET `Description` = '|cffcc99ffDepletes 20 Static|r
Channel a storm beam upon an enemy, dealing ${($d*1000/$T1)*($m1+0+$SP*.2)} Frost Damage over $d, scaling with your spell haste.

$?s560020[|cFFFFFFFFBrine|r][|cffffffffShock|r] can be instantly cast while channeling$?s578299[ and deals $567557s3% increased damage][].' WHERE `ID` = 572865;
UPDATE `coa_client_spell_description` SET `Description` = '|cffcc99ffDepletes 20 Static|r
Channel a storm beam upon an enemy, dealing ${($d*1000/$T1)*($m1+0+$SP*.2)} Frost Damage over $d, scaling with your spell haste.

$?s560020[|cFFFFFFFFBrine|r][|cffffffffShock|r] can be instantly cast while channeling$?s578299[ and deals $567557s3% increased damage][].' WHERE `ID` = 572866;
UPDATE `coa_client_spell_description` SET `Description` = '|cffcc99ffDepletes 20 Static|r
Channel a storm beam upon an enemy, dealing ${($d*1000/$T1)*($m1+0+$SP*.2)} Frost Damage over $d, scaling with your spell haste.

$?s560020[|cFFFFFFFFBrine|r][|cffffffffShock|r] can be instantly cast while channeling$?s578299[ and deals $567557s3% increased damage][].' WHERE `ID` = 572867;
UPDATE `coa_client_spell_description` SET `Description` = '$?a802877[|cffff3232][|cffffffff]Requires Mortal Form|r

Explode with boiling blood, dealing ${$m1+0+$sps*0.35} Shadow damage to enemies and generating Rage for each enemy hit.$?s92112[



Generates 1 stack of |cffffffffThirst|r.][]' WHERE `ID` = 572907;
UPDATE `coa_client_spell_description` SET `Description` = 'Blasts your target for ${$m1+$ppl1+$AP*0.05+$sps*0.1} Shadow Damage, healing for 100% of the damage dealt.' WHERE `ID` = 573050;
UPDATE `coa_client_spell_description` SET `Description` = 'Force death upon an enemy, dealing ${$m1+0+$AP*.08} Shadowfrost Damage, repeating every $t1 sec for $d, and generates Runic Power.$?s707455[

If the target is below 20% health this effect will persist until they die or until $807418d passes.][]' WHERE `ID` = 573052;
UPDATE `coa_client_spell_description` SET `Description` = 'Force death upon an enemy, dealing ${$m1+0+$AP*.08} Shadowfrost Damage, repeating every $t1 sec for $d, and generates Runic Power.$?s707455[

If the target is below 20% health this effect will persist until they die or until $807418d passes.][]' WHERE `ID` = 573053;
UPDATE `coa_client_spell_description` SET `Description` = 'Your touch rots armor and resolve, reducing the target''s armor by $s1% and increasing their Magic damage taken by $573076s1% for $d, and generates Runic Power.' WHERE `ID` = 573071;
UPDATE `coa_client_spell_description` SET `Description` = 'Animate 2 blood worms to aid you in combat. Blood Worms bleed out over time, taking more damage the longer they live. $?s681078[



|cFFE53935Empowered|r: Duration increased by $/1000;681398s2 sec and you summon 1 additional amalgam.][]$?s561196[



Duration increased by $/1000;561196s1 sec per stack of |cFFFFFFFFThirst|r.][]' WHERE `ID` = 573299;
UPDATE `coa_client_spell_description` SET `Description` = 'Rend an enemies soul, dealing ${$m1+0+$AP*.36+$sps*.297} Shadow damage and generates Runic Power.' WHERE `ID` = 573316;
UPDATE `coa_client_spell_description` SET `Description` = 'Rend an enemies soul, dealing ${$m1+0+$AP*.36+$sps*.297} Shadow damage, generating Runic Power and causing your attacks to ignore $573320s1% of their Armor for $573320d.' WHERE `ID` = 573317;
UPDATE `coa_client_spell_description` SET `Description` = 'Rend an enemies soul, dealing ${$m1+0+$AP*.36+$sps*.297} Shadow damage, generating Runic Power and causing your attacks to ignore $573320s1% of their Armor for $573320d.' WHERE `ID` = 573318;
UPDATE `coa_client_spell_description` SET `Description` = 'Rend an enemies soul, dealing ${$m1+0+$AP*.36+$sps*.297} Shadow damage, generating Runic Power and causing your attacks to ignore $573320s1% of their Armor for $573320d.' WHERE `ID` = 573319;
UPDATE `coa_client_spell_description` SET `Description` = 'Rend an enemies soul, dealing ${$m1+0+$AP*.36+$sps*.297} Shadow damage, generating Runic Power and causing your attacks to ignore $573320s1% of their Armor for $573320d.' WHERE `ID` = 573321;
UPDATE `coa_client_spell_description` SET `Description` = 'Rend an enemies soul, dealing ${$m1+0+$AP*.36+$sps*.297} Shadow damage, generating Runic Power and causing your attacks to ignore $573320s1% of their Armor for $573320d.' WHERE `ID` = 573322;
UPDATE `coa_client_spell_description` SET `Description` = 'Animate $s1 blood parasites to aid you in combat for $d. $?s681078[



|cFFE53935Empowered|r: Duration increased by $/1000;681398s2 sec and you summon 1 additional amalgam.][]$?s561196[



Duration increased by $/1000;561196s1 sec per stack of |cFFFFFFFFThirst|r.][]' WHERE `ID` = 573356;
UPDATE `coa_client_spell_description` SET `Description` = 'Animate a bloody amalgam to aid you in combat for $d.



The amalgam will periodically unleash a |cffffffffBlood Strike|r on its target, dealing ${$589023m1*$<scalingbp>+$sps*.4+$AP*.15} Shadow damage, healing you for $504711s1% of the damage dealt.$?s681078[



|cFFE53935Empowered|r: Duration increased by $/1000;681398s2 sec and you summon 1 additional amalgam.][]$?s561196[



Duration increased by $/1000;561196s1 sec per stack of |cFFFFFFFFThirst|r.][]' WHERE `ID` = 573357;
UPDATE `coa_client_spell_description` SET `Description` = '|cffffffff消耗$704518s1%的最大法力值|r
治疗盟友$?s704518[ ${$m1+$C*0.1*4+$SP*0.5}][]点生命值，数值受最大法力值影响。' WHERE `ID` = 574154;
UPDATE `coa_client_spell_description` SET `Description` = '|cffffffffDrains $574329s1% Maximum Mana|r
Quickly heal an ally with Elune''s touch$?s574329[ for ${($m1+$POWER1*0.08+$SP*0.2+$RAP*.1)*((100+$887014ppl3)/100)}][], scaling with maximum mana.$?s524781[

|cffffffffLunar Eclipse|r: This spell is instant and refunds its mana cost and 1 stack of |cffffffffLunar Phase|r.][]' WHERE `ID` = 574328;
UPDATE `coa_client_spell_description` SET `Description` = 'While active, doubles the damage dealt and mana gained from consuming |cff66ccffScattered Stars|r.@s:804716:0@

@ext:Shares a cooldown with other |cffffffffAspects|r.:ext@' WHERE `ID` = 574360;
UPDATE `coa_client_spell_description` SET `Description` = 'Obliterate an enemy, dealing ${$m1+0+$SP*1.05} Chromatic Damage and reducing all spell and ability cooldowns by $802804s1%.' WHERE `ID` = 578307;
UPDATE `coa_client_spell_description` SET `Description` = 'Obliterate an enemy, dealing ${$m1+0+$SP*1.05} Chromatic Damage and reducing all spell and ability cooldowns by $802804s1%.' WHERE `ID` = 578308;
UPDATE `coa_client_spell_description` SET `Description` = 'Obliterate an enemy, dealing ${$m1+0+$SP*1.05} Chromatic Damage and reducing all spell and ability cooldowns by $802804s1%.' WHERE `ID` = 578309;
UPDATE `coa_client_spell_description` SET `Description` = 'Bring forth a massive stalagmite from the ground beneath an enemy and up to $?s706173[6][4] nearby enemies, dealing ${$m1+0+$spn*1.2675+$AP*0.12675} Physical damage.

Generates $/10;681356s1 Rage for each target struck.$?s92149[

Generates 1 |cffc6a36aEarthshaping|r.][]

@ext:Shares a cooldown with other |CffffffffSeismic|r spells.:ext@' WHERE `ID` = 582532;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 619435;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 619436;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 619437;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 619438;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 619439;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 619440;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 619441;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 619442;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 619443;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 619444;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 619445;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 619446;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 619447;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 619448;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 619449;
UPDATE `coa_client_spell_description` SET `Description` = 'Your damaging spells have a chance to increase your spell damage by $24025s1 for $24025d. Can only occur once every 2 min.' WHERE `ID` = 637263;
UPDATE `coa_client_spell_description` SET `Description` = 'Your damaging spells have a chance to increase your spell damage by $24025s1 for $24025d. Can only occur once every 2 min.' WHERE `ID` = 637280;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases the melee haste of your Undead minions by $s1% and gives their critical melee auto attacks an $h% chance to trigger |cFFFFFFFFBone Club|r, dealing $s2% of the damage dealt as Shadow Damage.' WHERE `ID` = 638403;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Amani War Bear. This is a very fast mount.' WHERE `ID` = 643688;
UPDATE `coa_client_spell_description` SET `Description` = '' WHERE `ID` = 680197;
UPDATE `coa_client_spell_description` SET `Description` = '|cffffffffDrains $805553s1% Maximum Mana|r
|cff66ccffApplies 1 Scattered Star|r
Fire an enchanted arrow, dealing $s3% Ranged Weapon Damage plus ${$m2+$POWER1*0.0385+$spa*0.25} as Arcane damage, increased further based on your maximum mana.$?s92134[

|cffffffffLunar Eclipse|r: Applies an additional |cFFFFFFFFScattered Star|r.][]
@s:804378:0@' WHERE `ID` = 680220;
UPDATE `coa_client_spell_description` SET `Description` = 'Ranged auto attacks deal an additional ${$m3+$AP*0.15)} Shadow Damage.' WHERE `ID` = 680275;
UPDATE `coa_client_spell_description` SET `Description` = 'Shows how many War Falcons you have active.' WHERE `ID` = 680278;
UPDATE `coa_client_spell_description` SET `Description` = 'Channel for $d, gathering a surge of fiery power before unleashing it in a $680370a1 yd line, dealing ${$680371m1+$680371ppl1+$spfi*1.0} Fire damage to enemies while also healing allies for ${$680370m1+$680370ppl1+$bh*2.0}.

Ignores invulnerabilities, immunities, and resistances.

Consumes |cffffffffFlamecasting|r stacks to increase this spell''s damage and healing by $680382s1% per stack.' WHERE `ID` = 680369;
UPDATE `coa_client_spell_description` SET `Description` = 'Your healing done triggers a holy pulse around healed targets, dealing ${$680398m1*$<scalingbp>+$AP*0.05+$AGI*0.2} Holy damage to nearby enemies.

Cnly occur once every 0.5 sec.' WHERE `ID` = 680397;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases your attack power by 2 for every ${($m1*$m2)*2} armor value you have.' WHERE `ID` = 680569;
UPDATE `coa_client_spell_description` SET `Description` = 'While |cFFFFFFFFDreadnought|r is active, your |cFFFFFFFFTwilight Shieldtoss|r has a $/1000;s1 sec reduced cooldown.

In addition, your |cffffffffTwilight Shock|r now strikes 2 additional enemies near the primary target.' WHERE `ID` = 680575;
UPDATE `coa_client_spell_description` SET `Description` = '|cffffffffDrains $805553s1% Maximum Mana|r
|cff66ccffApplies 1 Scattered Star|r
Fire an enchanted arrow, dealing $s3% Ranged Weapon Damage plus ${$m2+$POWER1*0.0385+$spa*0.25} as Arcane damage, increased further based on your maximum mana.$?s92134[

|cffffffffLunar Eclipse|r: Applies an additional |cFFFFFFFFScattered Star|r.][]
@s:804378:0@' WHERE `ID` = 680586;
UPDATE `coa_client_spell_description` SET `Description` = '|cffffffffDrains $805553s1% Maximum Mana|r
|cff66ccffApplies 1 Scattered Star|r
Fire an enchanted arrow, dealing $s3% Ranged Weapon Damage plus ${$m2+$POWER1*0.0385+$spa*0.25} as Arcane damage, increased further based on your maximum mana.$?s92134[

|cffffffffLunar Eclipse|r: Applies an additional |cFFFFFFFFScattered Star|r.][]
@s:804378:0@' WHERE `ID` = 680587;
UPDATE `coa_client_spell_description` SET `Description` = '|cffffffffDrains $805553s1% Maximum Mana|r
|cff66ccffApplies 1 Scattered Star|r
Fire an enchanted arrow, dealing $s3% Ranged Weapon Damage plus ${$m2+$POWER1*0.0385+$spa*0.25} as Arcane damage, increased further based on your maximum mana.$?s92134[

|cffffffffLunar Eclipse|r: Applies an additional |cFFFFFFFFScattered Star|r.][]
@s:804378:0@' WHERE `ID` = 680588;
UPDATE `coa_client_spell_description` SET `Description` = '|cffffffffDrains $805553s1% Maximum Mana|r
|cff66ccffApplies 1 Scattered Star|r
Fire an enchanted arrow, dealing $s3% Ranged Weapon Damage plus ${$m2+$POWER1*0.0385+$spa*0.25} as Arcane damage, increased further based on your maximum mana.$?s92134[

|cffffffffLunar Eclipse|r: Applies an additional |cFFFFFFFFScattered Star|r.][]
@s:804378:0@' WHERE `ID` = 680589;
UPDATE `coa_client_spell_description` SET `Description` = 'Become a paragon of the light for $d, increasing all primary attributes by $s1% and increasing your Armor by an amount equal to 5 times your Intellect.

For the duration, |CffffffffSun Stride|r triggers a $s3% reduced cooldown.' WHERE `ID` = 680639;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases your Intellect and Stamina by $s1%.' WHERE `ID` = 680936;
UPDATE `coa_client_spell_description` SET `Description` = 'Throw a hammer at an enemy$?s680405[ and up to $x nearby enemies,][] dealing ${$m1+0+$spn*0.355+$AP*0.155} Physical damage and stunning them for $d.' WHERE `ID` = 681130;
UPDATE `coa_client_spell_description` SET `Description` = 'Throw a hammer at an enemy$?s680405[ and up to $x nearby enemies,][] dealing ${$m1+0+$spn*0.355+$AP*0.155} Physical damage and stunning them for $d.' WHERE `ID` = 681420;
UPDATE `coa_client_spell_description` SET `Description` = 'Throw a hammer at an enemy$?s680405[ and up to $x nearby enemies,][] dealing ${$m1+0+$spn*0.355+$AP*0.155} Physical damage and stunning them for $d.' WHERE `ID` = 681421;
UPDATE `coa_client_spell_description` SET `Description` = 'Throw a hammer at an enemy$?s680405[ and up to $x nearby enemies,][] dealing ${$m1+0+$spn*0.355+$AP*0.155} Physical damage and stunning them for $d.' WHERE `ID` = 681422;
UPDATE `coa_client_spell_description` SET `Description` = 'Throw a hammer at an enemy$?s680405[ and up to $x nearby enemies,][] dealing ${$m1+0+$spn*0.355+$AP*0.155} Physical damage and stunning them for $d.' WHERE `ID` = 681423;
UPDATE `coa_client_spell_description` SET `Description` = 'Throw a hammer at an enemy$?s680405[ and up to $x nearby enemies,][] dealing ${$m1+0+$spn*0.355+$AP*0.155} Physical damage and stunning them for $d.' WHERE `ID` = 681424;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases your Intellect and Stamina by $s1%.' WHERE `ID` = 681477;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases your Stamina by $s1% and causes |cffffffffEarth''s Rage|r to stack 1 additional times.' WHERE `ID` = 681479;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases the damage dealt of |cffffffffBloodbolt|r, |cffffffffBloodmoon Blast|r, and |cffffffffCrimson Tide|r by $s2%.



In addition, damage dealt by |cffffffffBloodbolt|r now reduces all resistances by ${-($803722m1+$803722ppl1)} and increases the target''s Magic damage taken by $803722s2% for $803722d.' WHERE `ID` = 681792;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 699760;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 699761;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 699762;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 699763;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 699764;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 699765;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 699766;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 699767;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 699768;
UPDATE `coa_client_spell_description` SET `Description` = 'At the end of |CffffffffAortic Assault|r''s duration, all enemies in a $806214a1 yd frontal cone suffer ${$806214m1*$<scalingbp>+$AP*0.6} Physical damage.



Damage dealt by this effect is increased by $s2% against bleeding targets.' WHERE `ID` = 704115;
UPDATE `coa_client_spell_description` SET `Description` = 'Conjure a |cffffffffRoaring Pyre|r at the target location for $d.

Allies within $704279a1 yds of the bonfire are healed for ${$704279m1+$704279ppl1+$bh*0.1+$SPI*.3}, scaling with your Spirit and healing spell power, every $704279t1 sec and their Spirit is increased by $704279s3%.' WHERE `ID` = 704278;
UPDATE `coa_client_spell_description` SET `Description` = '|cff3399ffRequires Frozen Target|r
Call down icy boulders onto a |cff3399ffFrozen|r enemy, dealing ${$m1+0+$spfr*1.405} Frost damage.$?s560852[

This spell is guaranteed to critically strike.][]

@ext:Damage scales with your critical strike rating. :ext@' WHERE `ID` = 704355;
UPDATE `coa_client_spell_description` SET `Description` = 'Heals a friendly target for ${$m1+0+$SP*0.678496}, scaling with |cffcfa6ffInsanity|r, and increases their critical strike chance by $s2%, stacking $u times, for $d.' WHERE `ID` = 704473;
UPDATE `coa_client_spell_description` SET `Description` = 'Physical damage taken now reduces the Physical damage taken from the next attack within $556233d by ${($556233m1+$AP*0.2)}.' WHERE `ID` = 704626;
UPDATE `coa_client_spell_description` SET `Description` = 'For the next $704772d, you mount a |cFFFFFFFFWarsaber|r, increasing your movement speed by $704772s2%.

While on the saber, casting does not dismount you and you cannot be slowed.' WHERE `ID` = 704772;
UPDATE `coa_client_spell_description` SET `Description` = 'Your |cffff7f7fEmber|r spenders are now instant and have a $h% chance to refund their cost and increases your chance to critically strike by $s3% for $d.' WHERE `ID` = 704823;
UPDATE `coa_client_spell_description` SET `Description` = 'Damage dealt by |cFFFFFFFFTwilight Shieldtoss|r shields you for $s1% of the damage dealt for $850002d. Additional shields add to the remaining absorb amount and refresh its duration.' WHERE `ID` = 704889;
UPDATE `coa_client_spell_description` SET `Description` = 'Effectively healing yourself now reduces your Physical damage taken by ${$705299m1+$STA*0.1} for $705299d.

Can only occur every 15 sec.' WHERE `ID` = 705298;
UPDATE `coa_client_spell_description` SET `Description` = '' WHERE `ID` = 705299;
UPDATE `coa_client_spell_description` SET `Description` = 'Using |cffffffffHoundmaster''s Call|r summons $800768s1 |cffffffffLesser Shadow Hound|r for $803886d that leaps at the target and deals ${$706332m2+($pl*2)} Shadow damage.' WHERE `ID` = 705450;
UPDATE `coa_client_spell_description` SET `Description` = 'Dealing Magic damage now has a $706473h% chance to increase your haste by $705751s1% for $705751d.' WHERE `ID` = 705750;
UPDATE `coa_client_spell_description` SET `Description` = 'Dealing damage to this target with auto attacks now restores health to you equal to $532612s1% of the damage dealt.' WHERE `ID` = 706654;
UPDATE `coa_client_spell_description` SET `Description` = 'When you gain |cff5ee2ffSoul Infusion|r, your movement speed is increased by $560420s2% for $560420d.' WHERE `ID` = 706786;
UPDATE `coa_client_spell_description` SET `Description` = 'Throw down a |cffffffffStandard of Might|r for $d, increasing the base health of allies within $500602a1 yds by $500602s1% and reducing the duration of disarm effects against them by $500602s2%.

@ext:Only 1 |cffffffffStandard|r can be active at a time.:ext@' WHERE `ID` = 706805;
UPDATE `coa_client_spell_description` SET `Description` = 'Command your |cffffffffPhoenix|r to swoop to the target ally, shielding up to $706855x1 allies in its path with fire and absorbing ${$706855m1*$<scalingbp>+$BH*0.3+$SPI*0.5} damage for $706855d, scaling with your healing spell power and Spirit.' WHERE `ID` = 706854;
UPDATE `coa_client_spell_description` SET `Description` = 'Beckon the restless dead to rise and march forward.

When they reach an enemy they explode, dealing ${$707010m1*$<scalingbp>+$SP*.75} Plague damage to nearby enemies and slowing their movement speed by $707010s2% for $707010d.' WHERE `ID` = 707007;
UPDATE `coa_client_spell_description` SET `Description` = 'Parry the next attack against you within $d. Successfully parrying an attack in this way will disarm the enemy''s melee weapons for $707722d.' WHERE `ID` = 707170;
UPDATE `coa_client_spell_description` SET `Description` = 'Critical strikes dealt by your |cffffffffAbominations|r and |cffffffffDecaying Collosi|r now |cFFFFFFFFChomp|r your target, dealing ${$707284m1+($SP*2.25)*0.5} damage to them.' WHERE `ID` = 707283;
UPDATE `coa_client_spell_description` SET `Description` = '|cff3399ffRequires Frozen Target|r
Call down icy boulders onto a |cff3399ffFrozen|r enemy, dealing ${$m1+0+$spfr*1.405} Frost damage.$?s560852[

This spell is guaranteed to critically strike.][]

@ext:Damage scales with your critical strike rating. :ext@' WHERE `ID` = 707399;
UPDATE `coa_client_spell_description` SET `Description` = '|cff3399ffRequires Frozen Target|r
Call down icy boulders onto a |cff3399ffFrozen|r enemy, dealing ${$m1+0+$spfr*1.405} Frost damage.$?s560852[

This spell is guaranteed to critically strike.][]

@ext:Damage scales with your critical strike rating. :ext@' WHERE `ID` = 707400;
UPDATE `coa_client_spell_description` SET `Description` = '|cff3399ffRequires Frozen Target|r
Call down icy boulders onto a |cff3399ffFrozen|r enemy, dealing ${$m1+0+$spfr*1.405} Frost damage.$?s560852[

This spell is guaranteed to critically strike.][]

@ext:Damage scales with your critical strike rating. :ext@' WHERE `ID` = 707401;
UPDATE `coa_client_spell_description` SET `Description` = '|cff3399ffRequires Frozen Target|r
Call down icy boulders onto a |cff3399ffFrozen|r enemy, dealing ${$m1+0+$spfr*1.405} Frost damage.$?s560852[

This spell is guaranteed to critically strike.][]

@ext:Damage scales with your critical strike rating. :ext@' WHERE `ID` = 707402;
UPDATE `coa_client_spell_description` SET `Description` = 'At $u stacks, your next |cffffffffFalconstrike|r within $712427d has $712427s2% reduced cost and reduces the enemy''s healing received by $712428s1% for $712428d.' WHERE `ID` = 707539;
UPDATE `coa_client_spell_description` SET `Description` = 'For the next $704772d, you mount a |cFFFFFFFFWarsaber|r, increasing your movement speed by $704772s2%.

While on the saber, casting does not dismount you and you cannot be slowed.' WHERE `ID` = 707752;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases the additional Frost damage dealt by |cFFFFFFFFGhostly Weapon|r by $s1 percentage points.' WHERE `ID` = 707908;
UPDATE `coa_client_spell_description` SET `Description` = '|cff3399ffRequires Frozen Target|r
Call down icy boulders onto a |cff3399ffFrozen|r enemy, dealing ${$m1+0+$spfr*1.405} Frost damage.$?s560852[

This spell is guaranteed to critically strike.][]

@ext:Damage scales with your critical strike rating. :ext@' WHERE `ID` = 707911;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases the damage of your next |cFFFFFFFFGlacial Impact|r by $s1% for $d, stacking $u times.

Reaching 10 stacks causes your next |cFFFFFFFFGlacial Impact|r to critically strike for 50% increased damage.' WHERE `ID` = 712434;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Amani War Bear. This is a very fast mount.' WHERE `ID` = 743688;
UPDATE `coa_client_spell_description` SET `Description` = 'Damage dealt by |cffffffffWild Strike|r, |cffffffffFlank|r and |cffffffffQuills|r will now tear into enemies, causing them to bleed for $801472o1 Physical damage over $801472d, stacking $801472u times.

Damage dealt by |cffffffffQuills|r now spreads your periodic effects to $560965i enemies within $560965a yds and extends their duration by $/1000;561161s1 sec.' WHERE `ID` = 800077;
UPDATE `coa_client_spell_description` SET `Description` = 'You summon a flying cloud and mount it. This is a very fast mount. This mount can only be summoned in Outland or Northrend.' WHERE `ID` = 800119;
UPDATE `coa_client_spell_description` SET `Description` = 'Rend an enemy dealing $s2% Weapon Damage plus ${$m1+0+$AP*.35}, causing you to apply a dark shield to them that absorbs the next ${$m3} healing done to them for $560361d, and generates Runic Power.' WHERE `ID` = 800172;
UPDATE `coa_client_spell_description` SET `Description` = 'Smash an enemy for $s1% Weapon Damage plus ${$m3+0}.

Deals an additional ${$m2+$AP*0.35} damage to up to $500945i enemies within $500945a1 yds.' WHERE `ID` = 800178;
UPDATE `coa_client_spell_description` SET `Description` = 'Ranged abilities fire a poisoned arrow, dealing $500104o1 Nature damage over $500104d, stacks $500104u times.

Only 1 |cffffffffQuiver|r may be active at a time.

@ext:Shares a cooldown with other |cffffffffQuivers|r.:ext@' WHERE `ID` = 800260;
UPDATE `coa_client_spell_description` SET `Description` = 'Fortify your defenses, reducing all damage taken by $s1% and gaining immunity to stun effects for $d.' WHERE `ID` = 800313;
UPDATE `coa_client_spell_description` SET `Description` = 'Throw down a |cffffffffStandard of Supremacy|r for $d, increasing the critical damage of Physical attacks by party members within $500299a1 yds by $500299s1%.

@ext:Only 1 |cffffffffStandard|r can be active at a time.:ext@' WHERE `ID` = 800346;
UPDATE `coa_client_spell_description` SET `Description` = 'Stun an enemy, dealing ${$m1+0+$sps*.55+$AP*.1} Shadow damage every $t1 sec for $802789d.

The target takes $803746s1% more spell damage from all sources while you are channeling this spell.' WHERE `ID` = 800432;
UPDATE `coa_client_spell_description` SET `Description` = '|cffcfa6ffGenerates 10 Insanity|r
Wither an enemy, dealing $o1 Shadow damage over $d. Each instance of damage reduces their periodic healing taken by $706913s1%, stacking up to $?s301317[8][$706913u] times.' WHERE `ID` = 800446;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Vexmar, the Spiteful.' WHERE `ID` = 800457;
UPDATE `coa_client_spell_description` SET `Description` = 'Melee and ranged auto attacks now have a $h% chance to apply |cff66ccffScattered Stars|r and deal ${$m2+0+0.1*$spa+0.07*$AP} Arcane damage.@s:804378:0@

@ext:Shares a cooldown with other |cffffffffAspects|r.:ext@' WHERE `ID` = 800510;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Grove Warden.' WHERE `ID` = 800540;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Grove Warden.' WHERE `ID` = 800541;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Grove Warden.' WHERE `ID` = 800542;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Grove Warden.' WHERE `ID` = 800543;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Frostbitten Elderhorn.' WHERE `ID` = 800544;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Frostbitten Elderhorn.' WHERE `ID` = 800545;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Frostbitten Elderhorn.' WHERE `ID` = 800546;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Frostbitten Elderhorn.' WHERE `ID` = 800547;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Grove Defiler.' WHERE `ID` = 800548;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Grove Defiler.' WHERE `ID` = 800549;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Grove Defiler.' WHERE `ID` = 800550;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Grove Defiler.' WHERE `ID` = 800551;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Azgorm, the Hazardous.' WHERE `ID` = 800552;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Vorakar, the Vindictive.' WHERE `ID` = 800553;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Gormul, the Wrathful.' WHERE `ID` = 800554;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Kragthor, the Voracious.' WHERE `ID` = 800556;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable |cFFFFFFFFLandstrider|r.' WHERE `ID` = 800593;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Gray Tallstrider. This is a very fast mount.' WHERE `ID` = 800595;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Ivory Raptor. This is a very fast mount.' WHERE `ID` = 800596;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Mottled Raptor. This is a very fast mount.' WHERE `ID` = 800597;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Corrupted Elderhorn.' WHERE `ID` = 800649;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Corrupted Elderhorn.' WHERE `ID` = 800650;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Corrupted Elderhorn.' WHERE `ID` = 800651;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Corrupted Elderhorn.' WHERE `ID` = 800652;
UPDATE `coa_client_spell_description` SET `Description` = '$?a802877[|cffff3232][|cffffffff]Requires Mortal Form|r

Explode with boiling blood, dealing ${$m1+0+$sps*0.35} Shadow damage to enemies and generating Rage for each enemy hit.$?s92112[



Generates 1 stack of |cffffffffThirst|r.][]' WHERE `ID` = 800774;
UPDATE `coa_client_spell_description` SET `Description` = '$?a802877[|cffff3232][|cffffffff]Requires Mortal Form|r

Form a blood bond, healing a friendly target for ${$m1+0+$SP*0.35+$SPI*0.25} and applying |cffffffffBlood Rituals|r to them, bouncing to up to $i nearby allies.@s:706624:0@' WHERE `ID` = 800781;
UPDATE `coa_client_spell_description` SET `Description` = 'Blast an enemy, dealing ${$m1+0+$spfi*1.13} Fire damage$?s520884[, increased by 15% for each of your Pyromancer periodic effects on the target][].' WHERE `ID` = 800792;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses riding mount.' WHERE `ID` = 800828;
UPDATE `coa_client_spell_description` SET `Description` = 'Draw blood from up to $i enemies within $a1 yds, dealing ${$m1+0+$AP*0.18} Shadow Damage, ignoring resistances.

Generates $/10;359019s1 Runic Power for each target struck.' WHERE `ID` = 801041;
UPDATE `coa_client_spell_description` SET `Description` = 'Enter a unique |cffa966f0Cursed Form|r for $d that does not disable the use of |cffffffffMortal Form|r abilities$?s560073[, granting spell damage equal to $560073s2% of your Spirit][].



While active, direct spell damage triggers a |cffffffffVampiric Feast|r, dealing $801076s3% additional Shadow damage to enemies, healing you equal to 50% of the damage dealt.



@ext:While in a |cffa966f0Cursed Form|r you are treated as if you were a Demon.:ext@' WHERE `ID` = 801076;
UPDATE `coa_client_spell_description` SET `Description` = 'Launch a chain of frost at an enemy, dealing ${$801728m1+$801728ppl1+$spfr*0.35} Frost Damage every $t1 sec for $d.

Each tick generates $/10;800344s2 Runic Power.' WHERE `ID` = 801724;
UPDATE `coa_client_spell_description` SET `Description` = 'Deals ${$801832m1*$<scalingbp>+$sph*0.25+$AP*0.15} Holy Damage over $d to up to $i nearby enemies.

Guaranteed to critically strike against Undead enemies.' WHERE `ID` = 801832;
UPDATE `coa_client_spell_description` SET `Description` = 'Unleash draconic flames, dealing ${$m1+0+$spfi*0.48} Fire damage to an enemy and up to ${$x1-1} additional nearby enemies.' WHERE `ID` = 801915;
UPDATE `coa_client_spell_description` SET `Description` = '|cff66ccffConsumes Scattered Stars|r
Fire an enchanted arrow, dealing $s2% Ranged Weapon Damage plus ${$801977m1+$801977ppl1+$POWER1*.09} Arcane damage, scaling further based on your maximum mana.

|cFFFFFFFFLunar Eclipse:|r |cffff4500Burns|r the target, dealing $561122o1 Spellfire damage over $561122d. Enemies affected by your |cFFFFFFFFStarfire|r cannot stealth. @s:804716:0@' WHERE `ID` = 801978;
UPDATE `coa_client_spell_description` SET `Description` = 'Obliterate an enemy, dealing ${$m1+0+$SP*1.05} Chromatic Damage and reducing all spell and ability cooldowns by $802804s1%.' WHERE `ID` = 802174;
UPDATE `coa_client_spell_description` SET `Description` = 'You automatically parry the next attack against you. Lasts for 5 attacks or $d.

When you expend a charge you deal ${$m2+0} damage to attackers and heal for ${$501535m1+$501535ppl1+$AP*1} health.' WHERE `ID` = 802188;
UPDATE `coa_client_spell_description` SET `Description` = 'Charge an enemy, dealing ${$m2+0+$AP*0.09996} Physical damage and stunning them for $d.' WHERE `ID` = 802197;
UPDATE `coa_client_spell_description` SET `Description` = 'Instantly escape the effects of any root or slow and become immune to movement slowing effects for $d.' WHERE `ID` = 802198;
UPDATE `coa_client_spell_description` SET `Description` = 'Command your |cffffffffShadow Hounds|r to leap upon an enemy target, dealing two strikes for ${$706332m2*$<scalingbp>2+$RAP*0.35} Shadow damage.' WHERE `ID` = 802273;
UPDATE `coa_client_spell_description` SET `Description` = 'Raise your shield and lead your allies within $a1 yds, reducing their damage taken by $s1% for $d.' WHERE `ID` = 802283;
UPDATE `coa_client_spell_description` SET `Description` = 'Toss a weighted net at an enemy that roots them for $d. While active, the target cannot dodge attacks.' WHERE `ID` = 802304;
UPDATE `coa_client_spell_description` SET `Description` = 'Bloodthorns sprout from an ally for $d, causing ${$m1+0+$sps*0.035} Shadow damage to attackers when hit.' WHERE `ID` = 802313;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felsteel Annihilator.' WHERE `ID` = 802361;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felsteel Annihilator.' WHERE `ID` = 802362;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felsteel Annihilator.' WHERE `ID` = 802363;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felsteel Annihilator.' WHERE `ID` = 802364;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felsteel Annihilator.' WHERE `ID` = 802365;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Frostbitten Annihilator.' WHERE `ID` = 802366;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Frostbitten Annihilator.' WHERE `ID` = 802367;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Frostbitten Annihilator.' WHERE `ID` = 802368;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Frostbitten Annihilator.' WHERE `ID` = 802369;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Frostbitten Annihilator.' WHERE `ID` = 802370;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Defiled Annihilator.' WHERE `ID` = 802371;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Defiled Annihilator.' WHERE `ID` = 802372;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Defiled Annihilator.' WHERE `ID` = 802373;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Defiled Annihilator.' WHERE `ID` = 802374;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Defiled Annihilator.' WHERE `ID` = 802375;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Corrupted Annihilator.' WHERE `ID` = 802376;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Corrupted Annihilator.' WHERE `ID` = 802377;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Corrupted Annihilator.' WHERE `ID` = 802378;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Corrupted Annihilator.' WHERE `ID` = 802379;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Corrupted Annihilator.' WHERE `ID` = 802380;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Grove Warden.' WHERE `ID` = 802381;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Frostbitten Elderhorn.' WHERE `ID` = 802382;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Grove Defiler.' WHERE `ID` = 802383;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Corrupted Elderhorn.' WHERE `ID` = 802384;
UPDATE `coa_client_spell_description` SET `Description` = '$?a802877[|cffff3232][|cffffffff]Requires Mortal Form|r

Explode with boiling blood, dealing ${$m1+0+$sps*0.35} Shadow damage to enemies and generating Rage for each enemy hit.$?s92112[



Generates 1 stack of |cffffffffThirst|r.][]' WHERE `ID` = 802456;
UPDATE `coa_client_spell_description` SET `Description` = '$?a802877[|cffff3232][|cffffffff]Requires Mortal Form|r

Explode with boiling blood, dealing ${$m1+0+$sps*0.35} Shadow damage to enemies and generating Rage for each enemy hit.$?s92112[



Generates 1 stack of |cffffffffThirst|r.][]' WHERE `ID` = 802457;
UPDATE `coa_client_spell_description` SET `Description` = '$?a802877[|cffff3232][|cffffffff]Requires Mortal Form|r

Explode with boiling blood, dealing ${$m1+0+$sps*0.35} Shadow damage to enemies and generating Rage for each enemy hit.$?s92112[



Generates 1 stack of |cffffffffThirst|r.][]' WHERE `ID` = 802458;
UPDATE `coa_client_spell_description` SET `Description` = '$?a802877[|cffff3232][|cffffffff]Requires Mortal Form|r

Explode with boiling blood, dealing ${$m1+0+$sps*0.35} Shadow damage to enemies and generating Rage for each enemy hit.$?s92112[



Generates 1 stack of |cffffffffThirst|r.][]' WHERE `ID` = 802459;
UPDATE `coa_client_spell_description` SET `Description` = '$?a802877[|cffff3232][|cffffffff]Requires Mortal Form|r

Explode with boiling blood, dealing ${$m1+0+$sps*0.35} Shadow damage to enemies and generating Rage for each enemy hit.$?s92112[



Generates 1 stack of |cffffffffThirst|r.][]' WHERE `ID` = 802460;
UPDATE `coa_client_spell_description` SET `Description` = '$?a802877[|cffff3232][|cffffffff]Requires Mortal Form|r

Explode with boiling blood, dealing ${$m1+0+$sps*0.35} Shadow damage to enemies and generating Rage for each enemy hit.$?s92112[



Generates 1 stack of |cffffffffThirst|r.][]' WHERE `ID` = 802461;
UPDATE `coa_client_spell_description` SET `Description` = 'Smash an enemy for $s1% Weapon Damage plus ${$m3+0}.

Deals an additional ${$m2+$AP*0.35} damage to up to $500945i enemies within $500945a1 yds.' WHERE `ID` = 802553;
UPDATE `coa_client_spell_description` SET `Description` = 'Smash an enemy for $s1% Weapon Damage plus ${$m3+0}.

Deals an additional ${$m2+$AP*0.35} damage to up to $500945i enemies within $500945a1 yds.' WHERE `ID` = 802554;
UPDATE `coa_client_spell_description` SET `Description` = 'Smash an enemy for $s1% Weapon Damage plus ${$m3+0}.

Deals an additional ${$m2+$AP*0.35} damage to up to $500945i enemies within $500945a1 yds.' WHERE `ID` = 802555;
UPDATE `coa_client_spell_description` SET `Description` = 'Smash an enemy for $s1% Weapon Damage plus ${$m3+0}.

Deals an additional ${$m2+$AP*0.35} damage to up to $500945i enemies within $500945a1 yds.' WHERE `ID` = 802556;
UPDATE `coa_client_spell_description` SET `Description` = 'Smash an enemy for $s1% Weapon Damage plus ${$m3+0}.

Deals an additional ${$m2+$AP*0.35} damage to up to $500945i enemies within $500945a1 yds.' WHERE `ID` = 802557;
UPDATE `coa_client_spell_description` SET `Description` = 'Burn an enemy for ${($d*1000/$T1)*($m1+0+$SP*.05)} Shadowflame Damage over $d, stacking $u times.' WHERE `ID` = 802678;
UPDATE `coa_client_spell_description` SET `Description` = 'Rend an enemies soul, dealing ${$m1+0+$AP*.36+$sps*.297} Shadow Damage, causing your attacks to ignore $573320s1% of their Armor for $573320d, and generates Runic Power.' WHERE `ID` = 802731;
UPDATE `coa_client_spell_description` SET `Description` = 'Stab an enemy, dealing $s3% Weapon Damage plus an additional effect based on your weapon.

|cFFFFFFFFSword:|r Triggers $807967s1 additional auto attacks.

|cFFFFFFFFAxe:|r Guaranteed to critically strike for $542238s2% increased damage.

|cFFFFFFFFMace:|r Ignores $542265s1% of your target''s Armor.

|cFFFFFFFFPolearm:|r Stabs the target and enemies behind them an additional time.' WHERE `ID` = 802738;
UPDATE `coa_client_spell_description` SET `Description` = 'Create a fiery tornado at a location for $d.

Enemies who enter its radius suffer ${$803704m1+$803704ppl1+$spfi*.4} Fire damage and are knocked back slightly.' WHERE `ID` = 802791;
UPDATE `coa_client_spell_description` SET `Description` = 'Deals ${$530295m1+$530295ppl1+$AP*.36} Shadow Damage to your target every 1 sec for $d. At the end of the duration, the target takes an additional ${$530296m1+$530296ppl1+$AP*.45} Shadow Damage.' WHERE `ID` = 803039;
UPDATE `coa_client_spell_description` SET `Description` = '|cff66ccffGrants Motivation|r
Slam the ground, dealing ${$m1+0+$AP*0.4} Physical Damage, scaling with defense rating to nearby enemies$?s572714[ and reducing their casting speed by $572714s1% for $572714d][].

Deals $803131s2% increased damage to enemies affected by |cffffffffLine Formation|r.' WHERE `ID` = 803132;
UPDATE `coa_client_spell_description` SET `Description` = 'Heals up to $i friendly party or raid members within $a1 yards of the target for ${$m1+0+$SP*0.14+$AP*0.08}.' WHERE `ID` = 803160;
UPDATE `coa_client_spell_description` SET `Description` = '|cffffffff2 Charges, 15 sec recharge|r
Throw a bola at an enemy, dealing ${$m2+0+$AP*.4} Holy damage and slowing movement speed by $s1% for $d.' WHERE `ID` = 803333;
UPDATE `coa_client_spell_description` SET `Description` = 'Deals ${$801832m1+$801832ppl1+$sph*0.14+$AP*0.15} Holy Damage over $d to up to $i enemies within $a1 yds.' WHERE `ID` = 803372;
UPDATE `coa_client_spell_description` SET `Description` = 'Deals ${$m1+0+$sps*.15+$AP*.1} Shadow Damage and increases the damage the target takes from subsequent applications of |cffffffffHematoma|r by $s2%, stacking $803392u times.' WHERE `ID` = 803392;
UPDATE `coa_client_spell_description` SET `Description` = 'Obliterate an enemy, dealing ${$m1+0+$SP*1.05} Chromatic Damage and reducing all spell and ability cooldowns by $802804s1%.' WHERE `ID` = 803407;
UPDATE `coa_client_spell_description` SET `Description` = 'Obliterate an enemy, dealing ${$m1+0+$SP*1.05} Chromatic Damage and reducing all spell and ability cooldowns by $802804s1%.' WHERE `ID` = 803408;
UPDATE `coa_client_spell_description` SET `Description` = 'Obliterate an enemy, dealing ${$m1+0+$SP*1.05} Chromatic Damage and reducing all spell and ability cooldowns by $802804s1%.' WHERE `ID` = 803409;
UPDATE `coa_client_spell_description` SET `Description` = 'Obliterate an enemy, dealing ${$m1+0+$SP*1.05} Chromatic Damage and reducing all spell and ability cooldowns by $802804s1%.' WHERE `ID` = 803410;
UPDATE `coa_client_spell_description` SET `Description` = 'Create $s1 |cffffffffBone Reliquaries|r that restores $803767s1% of your missing health.

Allies may only use a |cffffffffBone Reliquary|r once per minute. Shares a cooldown with similar effects.' WHERE `ID` = 803768;
UPDATE `coa_client_spell_description` SET `Description` = 'Create $s1 |cffffffffBone Reliquaries|r that restores $803767s1% of your missing health.

Allies may only use a |cffffffffBone Reliquary|r once per minute. Shares a cooldown with similar effects.' WHERE `ID` = 803769;
UPDATE `coa_client_spell_description` SET `Description` = 'Create $s1 |cffffffffBone Reliquaries|r that restores $803767s1% of your missing health.

Allies may only use a |cffffffffBone Reliquary|r once per minute. Shares a cooldown with similar effects.' WHERE `ID` = 803770;
UPDATE `coa_client_spell_description` SET `Description` = 'Create $s1 |cffffffffBone Reliquaries|r that restores $803767s1% of your missing health.

Allies may only use a |cffffffffBone Reliquary|r once per minute. Shares a cooldown with similar effects.' WHERE `ID` = 803771;
UPDATE `coa_client_spell_description` SET `Description` = 'Create $s1 |cffffffffFrozen Reliquary|r that restores $803773s1% of your missing mana.

Allies may only use a |cffffffffFrozen Reliquary|r once per minute.' WHERE `ID` = 803772;
UPDATE `coa_client_spell_description` SET `Description` = 'Create $s1 |cffffffffFrozen Reliquary|r that restores $803773s1% of your missing mana.

Allies may only use a |cffffffffFrozen Reliquary|r once per minute.' WHERE `ID` = 803774;
UPDATE `coa_client_spell_description` SET `Description` = 'Create $s1 |cffffffffFrozen Reliquary|r that restores $803773s1% of your missing mana.

Allies may only use a |cffffffffFrozen Reliquary|r once per minute.' WHERE `ID` = 803775;
UPDATE `coa_client_spell_description` SET `Description` = 'Create $s1 |cffffffffFrozen Reliquary|r that restores $803773s1% of your missing mana.

Allies may only use a |cffffffffFrozen Reliquary|r once per minute.' WHERE `ID` = 803776;
UPDATE `coa_client_spell_description` SET `Description` = 'Create $s1 |cffffffffFrozen Reliquary|r that restores $803773s1% of your missing mana.

Allies may only use a |cffffffffFrozen Reliquary|r once per minute.' WHERE `ID` = 803777;
UPDATE `coa_client_spell_description` SET `Description` = 'Create $s1 |cffffffffFrozen Reliquary|r that restores $803773s1% of your missing mana.

Allies may only use a |cffffffffFrozen Reliquary|r once per minute.' WHERE `ID` = 803778;
UPDATE `coa_client_spell_description` SET `Description` = 'Command nearby allies to hold the line, making them immune to incapacitate, disorient, knockback, and grip effects for $d.' WHERE `ID` = 803830;
UPDATE `coa_client_spell_description` SET `Description` = 'Melee and ranged auto attacks now have a $h% chance to apply |cff66ccffScattered Stars|r and deal ${$m2+0+0.1*$spa+0.07*$AP} Arcane damage.@s:804378:0@

@ext:Shares a cooldown with other |cffffffffAspects|r.:ext@' WHERE `ID` = 803887;
UPDATE `coa_client_spell_description` SET `Description` = 'Melee and ranged auto attacks now have a $h% chance to apply |cff66ccffScattered Stars|r and deal ${$m2+0+0.1*$spa+0.07*$AP} Arcane damage.@s:804378:0@

@ext:Shares a cooldown with other |cffffffffAspects|r.:ext@' WHERE `ID` = 803888;
UPDATE `coa_client_spell_description` SET `Description` = 'Rush towards an ally, intercepting the next melee attack made against them and causing you to critically block the next attack against you. Lasts $d.' WHERE `ID` = 803895;
UPDATE `coa_client_spell_description` SET `Description` = 'Smash an enemy for $s1% Weapon Damage plus ${$m3+0}.

Deals an additional ${$m2+$AP*0.35} damage to up to $500945i enemies within $500945a1 yds.' WHERE `ID` = 803914;
UPDATE `coa_client_spell_description` SET `Description` = 'Throw down a |cffffffffStandard of Valiance|r for $d, nearby enemies within the area take ${$501538m3+$501538ppl3+$AP*0.04} Physical damage every $501538T3 sec and their movement speed is slowed by $800629s1%.

@ext:Only 1 |cffffffffStandard|r can be active at a time.:ext@' WHERE `ID` = 803931;
UPDATE `coa_client_spell_description` SET `Description` = 'Throw down a |cffffffffStandard of Valiance|r for $d, nearby enemies within the area take ${$501539m3+$501539ppl3+$AP*0.04} Physical damage every $501539T3 sec and their movement speed is slowed by $800629s1%.

@ext:Only 1 |cffffffffStandard|r can be active at a time.:ext@' WHERE `ID` = 803932;
UPDATE `coa_client_spell_description` SET `Description` = 'Throw down a |cffffffffStandard of Valiance|r for $d, nearby enemies within the area take ${$501540m3+$501540ppl3+$AP*0.04} Physical damage every $501540T3 sec and their movement speed is slowed by $800629s1%.

@ext:Only 1 |cffffffffStandard|r can be active at a time.:ext@' WHERE `ID` = 803933;
UPDATE `coa_client_spell_description` SET `Description` = 'Throw down a |cffffffffStandard of Valiance|r for $d, nearby enemies within the area take ${$501541m3+$501541ppl3+$AP*0.04} Physical damage every $501541T3 sec and their movement speed is slowed by $800629s1%.

@ext:Only 1 |cffffffffStandard|r can be active at a time.:ext@' WHERE `ID` = 803934;
UPDATE `coa_client_spell_description` SET `Description` = 'Throw down a |cffffffffStandard of Valiance|r for $d, nearby enemies within the area take ${$501542m3+$501542ppl3+$AP*0.04} Physical damage every $501542T3 sec and their movement speed is slowed by $800629s1%.

@ext:Only 1 |cffffffffStandard|r can be active at a time.:ext@' WHERE `ID` = 803935;
UPDATE `coa_client_spell_description` SET `Description` = 'Throw down a |cffffffffStandard of Valiance|r for $d, nearby enemies within the area take ${$501543m3+$501543ppl3+$AP*0.04} Physical damage every $501543T3 sec and their movement speed is slowed by $800629s1%.

@ext:Only 1 |cffffffffStandard|r can be active at a time.:ext@' WHERE `ID` = 803936;
UPDATE `coa_client_spell_description` SET `Description` = 'Throw down a |cffffffffStandard of Valiance|r for $d, nearby enemies within the area take ${$501544m3+$501544ppl3+$AP*0.04} Physical damage every $501544T3 sec and their movement speed is slowed by $800629s1%.

@ext:Only 1 |cffffffffStandard|r can be active at a time.:ext@' WHERE `ID` = 803937;
UPDATE `coa_client_spell_description` SET `Description` = 'Throw down a |cffffffffStandard of Valiance|r for $d, nearby enemies within the area take ${$501545m3+$501545ppl3+$AP*0.04} Physical damage every $501545T3 sec and their movement speed is slowed by $800629s1%.

@ext:Only 1 |cffffffffStandard|r can be active at a time.:ext@' WHERE `ID` = 803938;
UPDATE `coa_client_spell_description` SET `Description` = 'Mark an enemy target and increase your speed by $807775s1% while within $807776a2 yds of them for $d. Dealing damage will break the effect.



While stalking an enemy, you are able to see all nearby stealthed enemies.



Stalking an enemy will apply |cFFFFFFFFAnxiety|r to them.@s:807776:0@' WHERE `ID` = 804054;
UPDATE `coa_client_spell_description` SET `Description` = 'Auto attacks have a $h% chance to deal an additional ${$m3*$<scalingbp>+$AP*0.15} Shadow Damage. Lasts $d.' WHERE `ID` = 804192;
UPDATE `coa_client_spell_description` SET `Description` = 'Bless yourself and an ally, restoring $s1% of their maximum health and $s2% of your maximum mana every $t1 sec for $d.

Can only affect 1 ally at a time.' WHERE `ID` = 804247;
UPDATE `coa_client_spell_description` SET `Description` = 'Your |cffffffffGaze of C''thun|r$?s805606[ or |cFFFFFFFFObliteration Beam|r][] causes $s1% increased damage, stacks up to $u times.' WHERE `ID` = 804369;
UPDATE `coa_client_spell_description` SET `Description` = 'Bring forth a massive stalagmite from the ground beneath an enemy and up to $?s706173[6][4] nearby enemies, dealing ${$m1+0+$spn*1.2675+$AP*0.12675} Physical damage.

Generates $/10;681356s1 Rage for each target struck.$?s92149[

Generates 1 |cffc6a36aEarthshaping|r.][]

@ext:Shares a cooldown with other |CffffffffSeismic|r spells.:ext@' WHERE `ID` = 804433;
UPDATE `coa_client_spell_description` SET `Description` = '|cff66ccffConsumes Scattered Stars|r
Fire an enchanted arrow, dealing $s2% Ranged Weapon Damage plus ${$801977m1+$801977ppl1+$POWER1*.09} Arcane damage, scaling further based on your maximum mana.

|cFFFFFFFFLunar Eclipse:|r |cffff4500Burns|r the target, dealing $561122o1 Spellfire damage over $561122d. Enemies affected by your |cFFFFFFFFStarfire|r cannot stealth. @s:804716:0@' WHERE `ID` = 804463;
UPDATE `coa_client_spell_description` SET `Description` = '|cff66ccffConsumes Scattered Stars|r
Fire an enchanted arrow, dealing $s2% Ranged Weapon Damage plus ${$801977m1+$801977ppl1+$POWER1*.09} Arcane damage, scaling further based on your maximum mana.

|cFFFFFFFFLunar Eclipse:|r |cffff4500Burns|r the target, dealing $561122o1 Spellfire damage over $561122d. Enemies affected by your |cFFFFFFFFStarfire|r cannot stealth. @s:804716:0@' WHERE `ID` = 804464;
UPDATE `coa_client_spell_description` SET `Description` = '|cff66ccffConsumes Scattered Stars|r
Fire an enchanted arrow, dealing $s2% Ranged Weapon Damage plus ${$801977m1+$801977ppl1+$POWER1*.09} Arcane damage, scaling further based on your maximum mana.

|cFFFFFFFFLunar Eclipse:|r |cffff4500Burns|r the target, dealing $561122o1 Spellfire damage over $561122d. Enemies affected by your |cFFFFFFFFStarfire|r cannot stealth. @s:804716:0@' WHERE `ID` = 804465;
UPDATE `coa_client_spell_description` SET `Description` = '|cff66ccffConsumes Scattered Stars|r
Fire an enchanted arrow, dealing $s2% Ranged Weapon Damage plus ${$801977m1+$801977ppl1+$POWER1*.09} Arcane damage, scaling further based on your maximum mana.

|cFFFFFFFFLunar Eclipse:|r |cffff4500Burns|r the target, dealing $561122o1 Spellfire damage over $561122d. Enemies affected by your |cFFFFFFFFStarfire|r cannot stealth. @s:804716:0@' WHERE `ID` = 804466;
UPDATE `coa_client_spell_description` SET `Description` = '|cff66ccffConsumes Scattered Stars|r
Fire an enchanted arrow, dealing $s2% Ranged Weapon Damage plus ${$801977m1+$801977ppl1+$POWER1*.09} Arcane damage, scaling further based on your maximum mana.

|cFFFFFFFFLunar Eclipse:|r |cffff4500Burns|r the target, dealing $561122o1 Spellfire damage over $561122d. Enemies affected by your |cFFFFFFFFStarfire|r cannot stealth. @s:804716:0@' WHERE `ID` = 804467;
UPDATE `coa_client_spell_description` SET `Description` = '|cff66ccffConsumes Scattered Stars|r
Fire an enchanted arrow, dealing $s2% Ranged Weapon Damage plus ${$801977m1+$801977ppl1+$POWER1*.09} Arcane damage, scaling further based on your maximum mana.

|cFFFFFFFFLunar Eclipse:|r |cffff4500Burns|r the target, dealing $561122o1 Spellfire damage over $561122d. Enemies affected by your |cFFFFFFFFStarfire|r cannot stealth. @s:804716:0@' WHERE `ID` = 804468;
UPDATE `coa_client_spell_description` SET `Description` = '|cff66ccffConsumes Scattered Stars|r
Fire an enchanted arrow, dealing $s2% Ranged Weapon Damage plus ${$801977m1+$801977ppl1+$POWER1*.09} Arcane damage, scaling further based on your maximum mana.

|cFFFFFFFFLunar Eclipse:|r |cffff4500Burns|r the target, dealing $561122o1 Spellfire damage over $561122d. Enemies affected by your |cFFFFFFFFStarfire|r cannot stealth. @s:804716:0@' WHERE `ID` = 804469;
UPDATE `coa_client_spell_description` SET `Description` = 'Every $t1 seconds you remain in a |cffa966f0Cursed Form|r now reduces the cooldown of your |cffffffffBloodsurge|r by $/1000;804603s1 sec.' WHERE `ID` = 804602;
UPDATE `coa_client_spell_description` SET `Description` = 'Restores $o1 of your health and $o2 mana over $d. Must remain seated while drinking.' WHERE `ID` = 804762;
UPDATE `coa_client_spell_description` SET `Description` = '|cFF66DDFFLevel 40 Passive|r
Increases your Shadow spell damage by $s3% of your Strength and your spell hit chance by $s1% of your Strength.' WHERE `ID` = 805121;
UPDATE `coa_client_spell_description` SET `Description` = 'Force death upon an enemy, dealing ${$m1+0+$AP*.08} Shadowfrost Damage, repeating every $t1 sec for $d, and generates Runic Power.$?s707455[

If the target is below 20% health this effect will persist until they die or until $807418d passes.][]' WHERE `ID` = 805190;
UPDATE `coa_client_spell_description` SET `Description` = 'Fire Damage taken by you is increased and healing received reduced by $803787s1% for $d. Stacks $u times.' WHERE `ID` = 805315;
UPDATE `coa_client_spell_description` SET `Description` = 'Engrave an arcane rune into your palm, causing your next instance of direct Magic damage within $d to deal an additional $s1% of the damage dealt as Arcane damage every $807819t1 sec for $807819d and silences the target for $808020d.

Usable while moving.' WHERE `ID` = 805380;
UPDATE `coa_client_spell_description` SET `Description` = 'Engrave a frost rune into your palm, causing your next instance of direct Magic damage within $d to deal $s1% of the damage dealt as Frost damage and slow the enemy''s movement speed by $808022s1% for $808022d.

Usable while moving.' WHERE `ID` = 805381;
UPDATE `coa_client_spell_description` SET `Description` = 'Engrave an earth rune into your palm, causing your next instance of direct Magic damage within $d to stun a target enemy for $807824d.

Usable while moving.' WHERE `ID` = 805382;
UPDATE `coa_client_spell_description` SET `Description` = 'Unleash a whirling |cffffffffOath Breaker|r, dealing $805410s2% Weapon Damage plus ${$805410m1+$SP*0.3} damage to nearby enemies, scaling with spell power, every $t1 sec$?s300512[ and reducing damage taken by $300512s2%][] for $d.

Consumes your |cffffffffOaths|r, dealing additional damage for each consumed.' WHERE `ID` = 805409;
UPDATE `coa_client_spell_description` SET `Description` = 'Deals Weapon Damage plus ${$m1+0+$SP*.15}.' WHERE `ID` = 805410;
UPDATE `coa_client_spell_description` SET `Description` = '在敌人周围生成一片回春星域，持续 $d，每 $t1 秒为 $a1 码内最多 $i 名友方恢复 ${$m1*$<scalingbp>+$BH*0.08} 点生命。' WHERE `ID` = 805644;
UPDATE `coa_client_spell_description` SET `Description` = 'Your |cff90ee90Command|r spells now have a $h% chance to refund a portion of their Runic Power cost.' WHERE `ID` = 805649;
UPDATE `coa_client_spell_description` SET `Description` = 'Swing at enemies around you in a fury of souls, dealing ${$m1+0+$AP*0.4} Shadowfrost Damage, reducing their melee and ranged attack speed by $572179s1% for $572179d, and generating Runic Power.' WHERE `ID` = 805717;
UPDATE `coa_client_spell_description` SET `Description` = 'Erupt with ghastly force whenever you harvest a |cff5ee2ffReaped Soul|r, dealing ${($805720d*1000/$805720T1+1)*($805720m1+$805720ppl1+$STA*0.035+$AP*0.05)} Spellshadow Damage to nearby enemies over $805720d.' WHERE `ID` = 805719;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases movement speed by ${$m1}% and haste by ${$m2}% for $d, stacking $u times.' WHERE `ID` = 806068;
UPDATE `coa_client_spell_description` SET `Description` = 'Periodic damage dealt now has an $h% chance to summon $806087s1 |cffffffffRotlings|r that will run towards the enemy and explode after $807640t2 sec for ${$500585m1+$500585ppl1+$SP*0.335} Plague damage.' WHERE `ID` = 806086;
UPDATE `coa_client_spell_description` SET `Description` = 'Bring down the light of An''she down at the target location for $d.

While inside, allies receive $s3% increased healing from all sources and enemies take $s1% increased damage from you and are struck by a |cffffffffSolar Flare|R every $t2 sec.@s:807175:0@' WHERE `ID` = 806118;
UPDATE `coa_client_spell_description` SET `Description` = 'Smash an enemy with great force, destroying any damage absorption or damage immunity effects and reducing their armor by $s1% for $d.' WHERE `ID` = 806220;
UPDATE `coa_client_spell_description` SET `Description` = '|cff8fff7aGenerates 2 Advantage|r
Call a cast of falcons to strike an enemy, dealing $s3% Ranged Weapon Damage plus ${$m1+0} Nature damage and calling 1 |cffffffffWar Falcon|r to your aid for $520588d.

@ext:Redirects all active summons to attack your target.:ext@' WHERE `ID` = 806345;
UPDATE `coa_client_spell_description` SET `Description` = 'Channeling |cffffffffSatiate|r now heals all allies within $807219a1 yds for ${$807219m1+$807219ppl1+$bh*.2} every $807124T2 sec for $807219d.' WHERE `ID` = 806382;
UPDATE `coa_client_spell_description` SET `Description` = 'Call a cast of falcons to strike an enemy, dealing $s3% Ranged Weapon Damage plus ${$m1+0} Nature damage, calling 1 |cffffffffWar Falcon|r to your aid for $520588d.

Generates 1 stack of |cff8fff7aAdvantage|r.

@ext:Redirects all active summons to attack your target.:ext@' WHERE `ID` = 806437;
UPDATE `coa_client_spell_description` SET `Description` = 'Call a cast of falcons to strike an enemy, dealing $s3% Ranged Weapon Damage plus ${$m1+0} Nature damage, calling 1 |cffffffffWar Falcon|r to your aid for $520588d.

Generates 1 stack of |cff8fff7aAdvantage|r.

@ext:Redirects all active summons to attack your target.:ext@' WHERE `ID` = 806438;
UPDATE `coa_client_spell_description` SET `Description` = 'Call a cast of falcons to strike an enemy, dealing $s3% Ranged Weapon Damage plus ${$m1+0} Nature damage, calling 1 |cffffffffWar Falcon|r to your aid for $520588d.

Generates 1 stack of |cff8fff7aAdvantage|r.

@ext:Redirects all active summons to attack your target.:ext@' WHERE `ID` = 806439;
UPDATE `coa_client_spell_description` SET `Description` = 'Call a cast of falcons to strike an enemy, dealing $s3% Ranged Weapon Damage plus ${$m1+0} Nature damage, calling 1 |cffffffffWar Falcon|r to your aid for $520588d.

Generates 1 stack of |cff8fff7aAdvantage|r.

@ext:Redirects all active summons to attack your target.:ext@' WHERE `ID` = 806440;
UPDATE `coa_client_spell_description` SET `Description` = 'Call a cast of falcons to strike an enemy, dealing $s3% Ranged Weapon Damage plus ${$m1+0} Nature damage, calling 1 |cffffffffWar Falcon|r to your aid for $520588d.

Generates 1 stack of |cff8fff7aAdvantage|r.

@ext:Redirects all active summons to attack your target.:ext@' WHERE `ID` = 806441;
UPDATE `coa_client_spell_description` SET `Description` = 'Call a cast of falcons to strike an enemy, dealing $s3% Ranged Weapon Damage plus ${$m1+0} Nature damage, calling 1 |cffffffffWar Falcon|r to your aid for $520588d.

Generates 1 stack of |cff8fff7aAdvantage|r.

@ext:Redirects all active summons to attack your target.:ext@' WHERE `ID` = 806442;
UPDATE `coa_client_spell_description` SET `Description` = 'Call a cast of falcons to strike an enemy, dealing $s3% Ranged Weapon Damage plus ${$m1+0} Nature damage, calling 1 |cffffffffWar Falcon|r to your aid for $520588d.

Generates 1 stack of |cff8fff7aAdvantage|r.

@ext:Redirects all active summons to attack your target.:ext@' WHERE `ID` = 806443;
UPDATE `coa_client_spell_description` SET `Description` = 'Unleash a devastating haymaker that deals ${$m1+0+$RAP*.15} Fire Damage.' WHERE `ID` = 806781;
UPDATE `coa_client_spell_description` SET `Description` = 'Smash the ground with overwhelming power, dealing ${$m1+0} Arcane Damage to $i enemies in a $a1 yd radius.' WHERE `ID` = 806782;
UPDATE `coa_client_spell_description` SET `Description` = 'Swing at enemies around you in a fury of souls, dealing ${$m1+0+$AP*0.4} Shadowfrost Damage, reducing their melee and ranged attack speed by $572179s1% for $572179d, and generating Runic Power.' WHERE `ID` = 806840;
UPDATE `coa_client_spell_description` SET `Description` = 'Swing at enemies around you in a fury of souls, dealing ${$m1+0+$AP*0.4} Shadowfrost Damage, reducing their melee and ranged attack speed by $572179s1% for $572179d, and generating Runic Power.' WHERE `ID` = 806841;
UPDATE `coa_client_spell_description` SET `Description` = 'Swing at enemies around you in a fury of souls, dealing ${$m1+0+$AP*0.4} Shadowfrost Damage, reducing their melee and ranged attack speed by $572179s1% for $572179d, and generating Runic Power.' WHERE `ID` = 806842;
UPDATE `coa_client_spell_description` SET `Description` = 'Swing at enemies around you in a fury of souls, dealing ${$m1+0+$AP*0.4} Shadowfrost Damage, reducing their melee and ranged attack speed by $572179s1% for $572179d, and generating Runic Power.' WHERE `ID` = 806843;
UPDATE `coa_client_spell_description` SET `Description` = 'Swing at enemies around you in a fury of souls, dealing ${$m1+0+$AP*0.4} Shadowfrost Damage, reducing their melee and ranged attack speed by $572179s1% for $572179d, and generating Runic Power.' WHERE `ID` = 806844;
UPDATE `coa_client_spell_description` SET `Description` = 'Swing at enemies around you in a fury of souls, dealing ${$m1+0+$AP*0.4} Shadowfrost Damage, reducing their melee and ranged attack speed by $572179s1% for $572179d, and generating Runic Power.' WHERE `ID` = 806845;
UPDATE `coa_client_spell_description` SET `Description` = 'Engrave a wind rune into your palm, causing your next instance of direct Magic damage within $d to make you immune to movement impairing effects and increase your movement speed by $807826s3% for $807826d.

Usable while moving.' WHERE `ID` = 807013;
UPDATE `coa_client_spell_description` SET `Description` = 'Unleash a whirling |cffffffffOath Breaker|r, dealing $570200s2% Weapon Damage plus ${$570200m1+$SP*0.3} damage to nearby enemies, scaling with spell power, every $t1 sec$?s300512[ and reducing damage taken by $300512s2%][] for $d.

Consumes your |cffffffffOaths|r, dealing additional damage for each consumed.' WHERE `ID` = 807269;
UPDATE `coa_client_spell_description` SET `Description` = 'Unleash a whirling |cffffffffOath Breaker|r, dealing $570201s2% Weapon Damage plus ${$570201m1+$SP*0.3} damage to nearby enemies, scaling with spell power, every $t1 sec$?s300512[ and reducing damage taken by $300512s2%][] for $d.

Consumes your |cffffffffOaths|r, dealing additional damage for each consumed.' WHERE `ID` = 807270;
UPDATE `coa_client_spell_description` SET `Description` = 'Unleash a whirling |cffffffffOath Breaker|r, dealing $570202s2% Weapon Damage plus ${$570202m1+$SP*0.3} damage to nearby enemies, scaling with spell power, every $t1 sec$?s300512[ and reducing damage taken by $300512s2%][] for $d.

Consumes your |cffffffffOaths|r, dealing additional damage for each consumed.' WHERE `ID` = 807271;
UPDATE `coa_client_spell_description` SET `Description` = 'Unleash a whirling |cffffffffOath Breaker|r, dealing $570203s2% Weapon Damage plus ${$570203m1+$SP*0.3} damage to nearby enemies, scaling with spell power, every $t1 sec$?s300512[ and reducing damage taken by $300512s2%][] for $d.

Consumes your |cffffffffOaths|r, dealing additional damage for each consumed.' WHERE `ID` = 807272;
UPDATE `coa_client_spell_description` SET `Description` = 'Unleash a whirling |cffffffffOath Breaker|r, dealing $570204s2% Weapon Damage plus ${$570204m1+$SP*0.3} damage to nearby enemies, scaling with spell power, every $t1 sec$?s300512[ and reducing damage taken by $300512s2%][] for $d.

Consumes your |cffffffffOaths|r, dealing additional damage for each consumed.' WHERE `ID` = 807273;
UPDATE `coa_client_spell_description` SET `Description` = 'Unleash a whirling |cffffffffOath Breaker|r, dealing $570205s2% Weapon Damage plus ${$570205m1+$SP*0.3} damage to nearby enemies, scaling with spell power, every $t1 sec$?s300512[ and reducing damage taken by $300512s2%][] for $d.

Consumes your |cffffffffOaths|r, dealing additional damage for each consumed.' WHERE `ID` = 807274;
UPDATE `coa_client_spell_description` SET `Description` = 'Charge up a powerful bolt that deals $s2% Ranged Weapon Damage plus ${$m1+0+$RAP*0.4+$sps*0.3} to an enemy and reduces their healing received by $807316s1% for $807316d.

Generates Rage based on the damage dealt.' WHERE `ID` = 807280;
UPDATE `coa_client_spell_description` SET `Description` = 'Charge up a powerful bolt that deals $s2% Ranged Weapon Damage plus ${$m1+0+$RAP*0.4+$sps*0.3} to an enemy and reduces their healing received by $807316s1% for $807316d.

Generates Rage based on the damage dealt.' WHERE `ID` = 807281;
UPDATE `coa_client_spell_description` SET `Description` = 'Charge up a powerful bolt that deals $s2% Ranged Weapon Damage plus ${$m1+0+$RAP*0.4+$sps*0.3} to an enemy and reduces their healing received by $807316s1% for $807316d.

Generates Rage based on the damage dealt.' WHERE `ID` = 807282;
UPDATE `coa_client_spell_description` SET `Description` = 'Charge up a powerful bolt that deals $s2% Ranged Weapon Damage plus ${$m1+0+$RAP*0.4+$sps*0.3} to an enemy and reduces their healing received by $807316s1% for $807316d.

Generates Rage based on the damage dealt.' WHERE `ID` = 807283;
UPDATE `coa_client_spell_description` SET `Description` = 'Charge up a powerful bolt that deals $s2% Ranged Weapon Damage plus ${$m1+0+$RAP*0.4+$sps*0.3} to an enemy and reduces their healing received by $807316s1% for $807316d.

Generates Rage based on the damage dealt.' WHERE `ID` = 807284;
UPDATE `coa_client_spell_description` SET `Description` = 'Engrave an arcane rune into your palm, causing your next instance of direct Magic damage within $d to deal an additional $s1% of the damage dealt as Arcane damage every $807819t1 sec for $807819d and silences the target for $808020d.

Usable while moving.' WHERE `ID` = 807322;
UPDATE `coa_client_spell_description` SET `Description` = 'Engrave an arcane rune into your palm, causing your next instance of direct Magic damage within $d to deal an additional $s1% of the damage dealt as Arcane damage every $807819t1 sec for $807819d and silences the target for $808020d.

Usable while moving.' WHERE `ID` = 807323;
UPDATE `coa_client_spell_description` SET `Description` = 'Unleash 6 quick shots across $d, each dealing $807527s1% Ranged Weapon Damage plus ${$807527m2+$807527ppl2} Physical damage and generating $/10;521228s1 Rage. and $521228s2% maximum mana.

Usable while moving.' WHERE `ID` = 807364;
UPDATE `coa_client_spell_description` SET `Description` = 'Your Physical damage dealt to enemies now grants |cffffffffCrimson Thirst|r for $807416d, stacking $807416u times.@s:807416:0@' WHERE `ID` = 807415;
UPDATE `coa_client_spell_description` SET `Description` = 'Direct damage taken or direct healing taken by you generates 1 |cFFFF9800Solar Power|r and heals the nearest nearby ally equal to $807750s1% of the amount.

|cffffffffFulfillment|r: Doubles the amount of healing done.

@ext:Only 1 |cffffffffVow|r can be active at a time.:ext@' WHERE `ID` = 807547;
UPDATE `coa_client_spell_description` SET `Description` = 'Creates an area of rejuvenating stars around the enemy for $d, healing up to $i allies within $a1 yds for ${$m1*$<scalingbp>+$BH*0.08} every $t1 sec.' WHERE `ID` = 807992;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dark Phoenix.' WHERE `ID` = 809917;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Winter Wilderling.' WHERE `ID` = 809929;
UPDATE `coa_client_spell_description` SET `Description` = 'Creates a |cffffffffDreamway|r to |cFFFFFFFFBough Shadow|r in Duskwood, allowing party and raid members to teleport there. Lasts $d.' WHERE `ID` = 809937;
UPDATE `coa_client_spell_description` SET `Description` = 'Creates a |cffffffffDreamway|r to |cFFFFFFFFBough Shadow|r in The Hinterlands, allowing party and raid members to teleport there. Lasts $d.' WHERE `ID` = 809938;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Headless Horseman''s steed. This mount changes depending on your Riding skill and location.' WHERE `ID` = 848025;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cinder Drake. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900014;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel-Touched Cinder Drake. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900015;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Reins of the Ruby Scorpion. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900016;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Horrific Serpent of N''Zoth. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900017;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lightsworn Wyvern. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900018;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Noxious Underlight Shorestalker. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900020;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Depraved Underlight Shorestalker. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900021;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Corrupted Underlight Shorestalker. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900022;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Menacing Underlight Shorestalker. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900023;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Charming Courier. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900024;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Prized Turkey. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900025;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Champion Turkey. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900026;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Quirky Turkey. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900027;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Murky Turkey. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900029;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gorestrider Gronnling. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900036;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sunhide Gronnling. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900037;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Coalfist Gronnling. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900038;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Chargrip Gronnling. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900039;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Armored Skyscreamer. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900040;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Winged Guardian. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900041;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Heart of the Aspects. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900042;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Kalu''ak Crest-Horn. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900043;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Floestrider Crest-Horn. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900045;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cragstepper Crest-Horn. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900046;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ashen Pandaren Phoenix. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900047;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Emerald Pandaren Phoenix. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900048;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Violet Pandaren Phoenix. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900049;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Crimson Pandaren Phoenix. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900050;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your August Pandaren Phoenix. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900051;
UPDATE `coa_client_spell_description` SET `Description` = 'Transforms you into a Maldraxxian Corpsefly. Your speed changes depending on your Riding skill and location.' WHERE `ID` = 900052;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Algari Warden''s Charger. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900053;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Redeemed Timereaver. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900054;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Risen Nightmarish Steed. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900055;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felsworn Gnasher. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900056;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Necrolord''s Meat Wagon. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900057;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Runemaster''s Manasaber. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900058;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lovable Sky Fox. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900063;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Soaring Sky Fox. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900064;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Twilight Sky Fox. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900065;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Crimson Sky Fox. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900066;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Nightstone Ramolith. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900067;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Love Witch''s Sweeper. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900068;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sky Witch''s Airy Sweeper. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900069;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Twilight Witch''s Gothic Sweeper. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900070;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Silvermoon Sweeper. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900071;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Duskbrute Harrower. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900080;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Verdant Harrower. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900081;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Stormarion Harrower. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900082;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sanguine Harrower. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900083;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Pale Harrower. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900084;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scorching Valor. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900085;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arboreal Chloroceros. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900086;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Accented Chloroceros. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900087;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vivid Chloroceros. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900088;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vivacious Chloroceros. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900089;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lavender Chloroceros. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900090;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Loyal Grove Crawler. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900091;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Untainted Grove Crawler. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900092;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ancient Grove Crawler. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900093;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Elder Grove Crawler. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900094;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Rootbound Grove Crawler. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900095;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Primal Grove Crawler. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900096;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Frostfall Groveglider. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900097;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cindertuft Groveglider. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900098;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Blossombranch Groveglider. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900099;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gloombough Groveglider. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900106;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Brilliant Petalwing. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900107;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vibrant Petalwing. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900108;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Radiant Petalwing. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900110;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Clever Petalwing. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900111;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vivid Petalwing. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900112;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Untamed Petalwing. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900113;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felscorned Grandmaster''s Companion. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900114;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felscorned Wolfhawk. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900115;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Highlord''s Felscorned Charger. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900116;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felscorned Seeker. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900117;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felscorned Portent. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900118;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Netherlord''s Dreadsteed. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900119;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felscorned War Wyrm. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900120;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Archmage''s Felscorned Disc. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900121;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s Felscorned Tempest. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900122;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felfire Spirehawk. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900123;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Amberback Arboon. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900124;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Blossomback Arboon. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900125;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Abyssal Behemoth. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900126;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Deepspawn Abyssal Behemoth. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900127;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mutated Abyssal Behemoth. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900128;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Onyxstone Ramolith. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900129;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Onyxstone Ramolith. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900130;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Onyxstone Ramolith. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900131;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Onyxstone Ramolith. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900132;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azurestone Ramolith. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900133;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sandstone Ramolith. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900135;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Chalkstone Ramolith. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900136;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Emberstone Ramolith. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900137;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Darkmoon Harlequin''s Charger. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900138;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Capering Harlequin''s Charger. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900139;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Deranged Harlequin''s Charger. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900140;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cursed Harlequin''s Charger. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900141;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Brawler''s Burly Mushan Beast. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 900143;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Nightborne Manasaber.' WHERE `ID` = 900917;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Dark Iron Core Hound.' WHERE `ID` = 900923;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Palomino.' WHERE `ID` = 900932;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Snapback Scuttler.' WHERE `ID` = 900947;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Skeletal Raptor.' WHERE `ID` = 900948;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Primal Flamesaber.' WHERE `ID` = 900949;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Iron Reins of the Bloodthirsty War Wyrm.' WHERE `ID` = 900950;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Iron Reins of the Bloodthirsty War Wyrm.' WHERE `ID` = 900951;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Iron Reins of the Bloodthirsty War Wyrm.' WHERE `ID` = 900952;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Iron Reins of the Bloodthirsty War Wyrm.' WHERE `ID` = 900953;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Iron Reins of the Bloodthirsty War Wyrm.' WHERE `ID` = 900954;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Armored Obsidian Drake.' WHERE `ID` = 900955;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Armored Obsidian Drake.' WHERE `ID` = 900956;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Armored Obsidian Drake.' WHERE `ID` = 900957;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Armored Obsidian Drake.' WHERE `ID` = 900958;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Armored Obsidian Drake.' WHERE `ID` = 900959;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Corrupted Grinning Reaver.' WHERE `ID` = 900960;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Corrupted Grinning Reaver.' WHERE `ID` = 900961;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Corrupted Grinning Reaver.' WHERE `ID` = 900962;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Corrupted Grinning Reaver.' WHERE `ID` = 900963;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Corrupted Grinning Reaver.' WHERE `ID` = 900964;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Ancient Qiraji Corpsefly.' WHERE `ID` = 900965;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Ancient Qiraji Corpsefly.' WHERE `ID` = 900966;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Ancient Qiraji Corpsefly.' WHERE `ID` = 900967;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Ancient Qiraji Corpsefly.' WHERE `ID` = 900968;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Ancient Qiraji Corpsefly.' WHERE `ID` = 900969;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Meat Wagon.' WHERE `ID` = 900970;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your PUR-PL3 D.R.I.V.E Kart.' WHERE `ID` = 908072;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your 0CN-DRFT D.R.I.V.E Kart.' WHERE `ID` = 908073;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your GR-33N D.R.I.V.E Kart.' WHERE `ID` = 908074;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your SC-4RL3T D.R.I.V.E Kart.' WHERE `ID` = 908075;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your G-0LD D.R.I.V.E Kart.' WHERE `ID` = 908076;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Majestic Azure Peafowl.' WHERE `ID` = 911369;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Majestic Azure Peafowl.' WHERE `ID` = 911370;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Majestic Azure Peafowl.' WHERE `ID` = 911371;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Majestic Azure Peafowl.' WHERE `ID` = 911372;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Majestic Azure Peafowl.' WHERE `ID` = 911373;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Brilliant Sunburst Peafowl.' WHERE `ID` = 911374;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Brilliant Sunburst Peafowl.' WHERE `ID` = 911375;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Brilliant Sunburst Peafowl.' WHERE `ID` = 911376;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Brilliant Sunburst Peafowl.' WHERE `ID` = 911377;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Brilliant Sunburst Peafowl.' WHERE `ID` = 911378;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Starry Twilight Peafowl.' WHERE `ID` = 911379;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Starry Twilight Peafowl.' WHERE `ID` = 911380;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Starry Twilight Peafowl.' WHERE `ID` = 911381;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Starry Twilight Peafowl.' WHERE `ID` = 911382;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Starry Twilight Peafowl.' WHERE `ID` = 911383;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dazzling Moonshadow Peafowl.' WHERE `ID` = 911384;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dazzling Moonshadow Peafowl.' WHERE `ID` = 911385;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dazzling Moonshadow Peafowl.' WHERE `ID` = 911386;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dazzling Moonshadow Peafowl.' WHERE `ID` = 911387;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dazzling Moonshadow Peafowl.' WHERE `ID` = 911388;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Archmage''s Prismatic Disc: Fire.' WHERE `ID` = 911389;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Archmage''s Prismatic Disc: Fire.' WHERE `ID` = 911390;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Archmage''s Prismatic Disc: Fire.' WHERE `ID` = 911391;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Archmage''s Prismatic Disc: Fire.' WHERE `ID` = 911392;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Archmage''s Prismatic Disc: Fire.' WHERE `ID` = 911393;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Archmage''s Prismatic Disc: Frost.' WHERE `ID` = 911394;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Archmage''s Prismatic Disc: Frost.' WHERE `ID` = 911395;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Archmage''s Prismatic Disc: Frost.' WHERE `ID` = 911396;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Archmage''s Prismatic Disc: Frost.' WHERE `ID` = 911397;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Archmage''s Prismatic Disc: Frost.' WHERE `ID` = 911398;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Archmage''s Prismatic Disc: Arcane.' WHERE `ID` = 911399;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Archmage''s Prismatic Disc: Arcane.' WHERE `ID` = 911400;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Archmage''s Prismatic Disc: Arcane.' WHERE `ID` = 911401;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Archmage''s Prismatic Disc: Arcane.' WHERE `ID` = 911402;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Archmage''s Prismatic Disc: Arcane.' WHERE `ID` = 911403;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Anu''relos.' WHERE `ID` = 911405;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Anu''relos.' WHERE `ID` = 911406;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Anu''relos.' WHERE `ID` = 911407;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Anu''relos.' WHERE `ID` = 911408;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Anu''relos.' WHERE `ID` = 911409;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Nyxaroth.' WHERE `ID` = 911410;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Nyxaroth.' WHERE `ID` = 911411;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Nyxaroth.' WHERE `ID` = 911412;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Nyxaroth.' WHERE `ID` = 911413;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Nyxaroth.' WHERE `ID` = 911414;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Verdara.' WHERE `ID` = 911415;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Verdara.' WHERE `ID` = 911416;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Verdara.' WHERE `ID` = 911417;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Verdara.' WHERE `ID` = 911418;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Verdara.' WHERE `ID` = 911419;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Lumi''ara.' WHERE `ID` = 911420;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Lumi''ara.' WHERE `ID` = 911421;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Lumi''ara.' WHERE `ID` = 911422;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Lumi''ara.' WHERE `ID` = 911423;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Lumi''ara.' WHERE `ID` = 911424;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Betrayer''s Savage Spire Terror.' WHERE `ID` = 911425;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Betrayer''s Savage Spire Terror..' WHERE `ID` = 911426;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Betrayer''s Savage Spire Terror.' WHERE `ID` = 911427;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Betrayer''s Savage Spire Terror..' WHERE `ID` = 911428;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Betrayer''s Savage Spire Terror.' WHERE `ID` = 911429;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Betrayer''s Felsworn Spire Terror.' WHERE `ID` = 911430;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Betrayer''s Felsworn Spire Terror.' WHERE `ID` = 911431;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Betrayer''s Felsworn Spire Terror.' WHERE `ID` = 911432;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Betrayer''s Felsworn Spire Terror.' WHERE `ID` = 911433;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Betrayer''s Felsworn Spire Terror.' WHERE `ID` = 911434;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Betrayer''s Supreme Spire Terror.' WHERE `ID` = 911435;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Betrayer''s Supreme Spire Terror.' WHERE `ID` = 911436;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Betrayer''s Supreme Spire Terror.' WHERE `ID` = 911437;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Betrayer''s Supreme Spire Terror.' WHERE `ID` = 911438;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Betrayer''s Supreme Spire Terror.' WHERE `ID` = 911439;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Betrayer''s Unscarred Spire Terror.' WHERE `ID` = 911440;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Betrayer''s Unscarred Spire Terror.' WHERE `ID` = 911441;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Betrayer''s Unscarred Spire Terror.' WHERE `ID` = 911442;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Betrayer''s Unscarred Spire Terror.' WHERE `ID` = 911443;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Betrayer''s Unscarred Spire Terror.' WHERE `ID` = 911444;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Meeksi Rufflefur.' WHERE `ID` = 912607;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Meeksi Softpaw.' WHERE `ID` = 912608;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Meeksi Rollingpaw.' WHERE `ID` = 912609;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Meeksi Teatuft.' WHERE `ID` = 912610;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Meeksi Brewthief.' WHERE `ID` = 912611;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sunblade Warstrider.' WHERE `ID` = 914191;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sunblade Dragonhawk.' WHERE `ID` = 914192;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sunblade Dragonhawk.' WHERE `ID` = 914193;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sunblade Dragonhawk.' WHERE `ID` = 914194;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sunblade Dragonhawk.' WHERE `ID` = 914195;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sunblade Dragonhawk.' WHERE `ID` = 914196;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Kaleidoscale Slitherdrake.' WHERE `ID` = 914893;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Kaleidoscale Slitherdrake.' WHERE `ID` = 914894;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Kaleidoscale Slitherdrake.' WHERE `ID` = 914895;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Kaleidoscale Slitherdrake.' WHERE `ID` = 914896;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Kaleidoscale Slitherdrake.' WHERE `ID` = 914897;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scarlet Fathom Ray.' WHERE `ID` = 915432;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scarlet Fathom Ray.' WHERE `ID` = 915433;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scarlet Fathom Ray.' WHERE `ID` = 915434;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scarlet Fathom Ray.' WHERE `ID` = 915435;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scarlet Fathom Ray.' WHERE `ID` = 915436;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Arena Champion''s Tiger. This mount changes depending on your Riding skill and location.' WHERE `ID` = 916057;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Arena Champion''s Tiger.' WHERE `ID` = 916058;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Arena Champion''s Tiger.' WHERE `ID` = 916059;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Arena Champion''s Tiger.' WHERE `ID` = 916060;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Explorer''s Jungle Hopper.' WHERE `ID` = 916267;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Explorer''s Jungle Hopper.' WHERE `ID` = 916268;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Explorer''s Jungle Hopper.' WHERE `ID` = 916269;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Explorer''s Jungle Hopper.' WHERE `ID` = 916270;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Explorer''s Jungle Hopper.' WHERE `ID` = 916271;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Darkspore Mana Ray.' WHERE `ID` = 916307;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Darkspore Mana Ray.' WHERE `ID` = 916308;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Darkspore Mana Ray.' WHERE `ID` = 916309;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Darkspore Mana Ray.' WHERE `ID` = 916310;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Darkspore Mana Ray.' WHERE `ID` = 916311;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lambent Mana Ray.' WHERE `ID` = 916312;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lambent Mana Ray.' WHERE `ID` = 916313;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lambent Mana Ray.' WHERE `ID` = 916314;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lambent Mana Ray.' WHERE `ID` = 916315;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lambent Mana Ray.' WHERE `ID` = 916316;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vibrant Mana Ray.' WHERE `ID` = 916317;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vibrant Mana Ray.' WHERE `ID` = 916318;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vibrant Mana Ray.' WHERE `ID` = 916319;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vibrant Mana Ray.' WHERE `ID` = 916320;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vibrant Mana Ray.' WHERE `ID` = 916321;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scintillating Mana Ray.' WHERE `ID` = 916322;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scintillating Mana Ray.' WHERE `ID` = 916323;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scintillating Mana Ray.' WHERE `ID` = 916324;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scintillating Mana Ray.' WHERE `ID` = 916325;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scintillating Mana Ray.' WHERE `ID` = 916326;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felglow Mana Ray.' WHERE `ID` = 916327;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felglow Mana Ray.' WHERE `ID` = 916328;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felglow Mana Ray.' WHERE `ID` = 916329;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felglow Mana Ray.' WHERE `ID` = 916330;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felglow Mana Ray.' WHERE `ID` = 916331;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Huntmaster''s Fierce Wolfhawk.' WHERE `ID` = 916540;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Huntmaster''s Loyal Wolfhawk.' WHERE `ID` = 916541;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Huntmaster''s Dire Wolfhawk.' WHERE `ID` = 916542;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Ash''adar, Harbinger of Dusk.' WHERE `ID` = 917000;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Malevolent Drone.' WHERE `ID` = 921765;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ethereal Might. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 924444;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Prophet''s Great Raven.' WHERE `ID` = 926024;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Archmage''s Great Raven.' WHERE `ID` = 926025;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Guardian''s Great Raven.' WHERE `ID` = 926026;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Jade, Bright Foreseer.' WHERE `ID` = 928885;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Nephrite, Embercurrent Strider.' WHERE `ID` = 928886;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Jin, Verdant Wavechaser.' WHERE `ID` = 928887;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Seraph''s Charger. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 928889;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mildly Munched Gingerboard.' WHERE `ID` = 929761;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mildly Munched Blueberry Gingerboard.' WHERE `ID` = 929762;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mildly Munched Strawberry Gingerboard.' WHERE `ID` = 929763;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mildly Munched Frosted Gingerboard.' WHERE `ID` = 929764;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mildly Munched Moldy Gingerboard.' WHERE `ID` = 929765;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 930913;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 933216;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 933217;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 933218;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 933219;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 933220;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vindictive Gladiator''s Storm Dragon.' WHERE `ID` = 933608;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vindictive Gladiator''s Storm Dragon.' WHERE `ID` = 933609;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vindictive Gladiator''s Storm Dragon.' WHERE `ID` = 933610;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vindictive Gladiator''s Storm Dragon.' WHERE `ID` = 933611;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vindictive Gladiator''s Storm Dragon.' WHERE `ID` = 933612;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fearless Gladiator''s Storm Dragon.' WHERE `ID` = 933613;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fearless Gladiator''s Storm Dragon.' WHERE `ID` = 933614;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fearless Gladiator''s Storm Dragon.' WHERE `ID` = 933615;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fearless Gladiator''s Storm Dragon.' WHERE `ID` = 933616;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fearless Gladiator''s Storm Dragon.' WHERE `ID` = 933617;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cruel Gladiator''s Storm Dragon.' WHERE `ID` = 933618;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cruel Gladiator''s Storm Dragon.' WHERE `ID` = 933619;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cruel Gladiator''s Storm Dragon.' WHERE `ID` = 933620;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cruel Gladiator''s Storm Dragon.' WHERE `ID` = 933621;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cruel Gladiator''s Storm Dragon.' WHERE `ID` = 933622;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ferocious Gladiator''s Storm Dragon.' WHERE `ID` = 933623;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ferocious Gladiator''s Storm Dragon.' WHERE `ID` = 933624;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ferocious Gladiator''s Storm Dragon.' WHERE `ID` = 933625;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ferocious Gladiator''s Storm Dragon.' WHERE `ID` = 933626;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ferocious Gladiator''s Storm Dragon.' WHERE `ID` = 933627;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fierce Gladiator''s Storm Dragon.' WHERE `ID` = 933628;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fierce Gladiator''s Storm Dragon.' WHERE `ID` = 933629;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fierce Gladiator''s Storm Dragon.' WHERE `ID` = 933630;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fierce Gladiator''s Storm Dragon.' WHERE `ID` = 933631;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fierce Gladiator''s Storm Dragon.' WHERE `ID` = 933632;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dominant Gladiator''s Storm Dragon.' WHERE `ID` = 933633;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dominant Gladiator''s Storm Dragon.' WHERE `ID` = 933634;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dominant Gladiator''s Storm Dragon.' WHERE `ID` = 933635;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dominant Gladiator''s Storm Dragon.' WHERE `ID` = 933636;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dominant Gladiator''s Storm Dragon.' WHERE `ID` = 933637;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Alabaster Stormtalon.' WHERE `ID` = 933639;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Alabaster Stormtalon.' WHERE `ID` = 933640;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Alabaster Stormtalon.' WHERE `ID` = 933641;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Alabaster Stormtalon.' WHERE `ID` = 933642;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Alabaster Stormtalon.' WHERE `ID` = 933643;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Alabaster Thunderwing.' WHERE `ID` = 933644;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Alabaster Thunderwing.' WHERE `ID` = 933645;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Alabaster Thunderwing.' WHERE `ID` = 933646;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Alabaster Thunderwing.' WHERE `ID` = 933647;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Alabaster Thunderwing.' WHERE `ID` = 933648;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Pearlescent Butterfly.' WHERE `ID` = 935554;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Spring Butterfly.' WHERE `ID` = 935555;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ruby Butterfly.' WHERE `ID` = 935556;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Midnight Butterfly.' WHERE `ID` = 935557;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Autumn Harvesthog.' WHERE `ID` = 944449;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Spring Harvesthog' WHERE `ID` = 944450;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Summer Harvesthog' WHERE `ID` = 944451;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Winter Harvesthog' WHERE `ID` = 944452;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wonderous Wavewhisker.' WHERE `ID` = 947201;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wonderous Wavewhisker.' WHERE `ID` = 947202;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wonderous Wavewhisker.' WHERE `ID` = 947203;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wonderous Wavewhisker.' WHERE `ID` = 947204;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wonderous Wavewhisker.' WHERE `ID` = 947205;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fabulous Foamfin.' WHERE `ID` = 947206;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fabulous Foamfin.' WHERE `ID` = 947207;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fabulous Foamfin.' WHERE `ID` = 947208;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fabulous Foamfin.' WHERE `ID` = 947209;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fabulous Foamfin.' WHERE `ID` = 947210;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Glamorous Geysergill.' WHERE `ID` = 947211;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Glamorous Geysergill.' WHERE `ID` = 947212;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Glamorous Geysergill.' WHERE `ID` = 947213;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Glamorous Geysergill.' WHERE `ID` = 947214;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Glamorous Geysergill.' WHERE `ID` = 947215;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Nexus Arcanist''s Hover Disc.' WHERE `ID` = 952804;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Nexus Spellbinder''s Hover Disc.' WHERE `ID` = 952805;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Nexus Flamecaster''s Hover Disc.' WHERE `ID` = 952806;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Nexus Luminar''s Hover Disc.' WHERE `ID` = 952807;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 953377;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 953378;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 953379;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Rudolthorn, the red-nosed Elderhorn.' WHERE `ID` = 953674;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Rudolthorn, the red-nosed Elderhorn.' WHERE `ID` = 953675;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Rudolthorn, the red-nosed Elderhorn.' WHERE `ID` = 953676;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Rudolthorn, the red-nosed Elderhorn.' WHERE `ID` = 953677;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Rudolthorn, the red-nosed Elderhorn.' WHERE `ID` = 953678;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Arena Champion''s Tiger. This is a very fast mount.' WHERE `ID` = 954280;
UPDATE `coa_client_spell_description` SET `Description` = 'Take on the form of the Essence of the Blue Flight.' WHERE `ID` = 955203;
UPDATE `coa_client_spell_description` SET `Description` = 'Shape in and out of the form of the Essence of the Blue Flight.' WHERE `ID` = 955204;
UPDATE `coa_client_spell_description` SET `Description` = 'Shape in and out of the form of the Essence of the Blue Flight.' WHERE `ID` = 955205;
UPDATE `coa_client_spell_description` SET `Description` = 'Shape in and out of the form of the Essence of the Blue Flight.' WHERE `ID` = 955206;
UPDATE `coa_client_spell_description` SET `Description` = 'Shape in and out of the form of the Essence of the Blue Flight.' WHERE `ID` = 955207;
UPDATE `coa_client_spell_description` SET `Description` = 'Take on the form of the Essence of Madrigosa.' WHERE `ID` = 955208;
UPDATE `coa_client_spell_description` SET `Description` = 'Shape in and out of the form of the Essence of Madrigosa.' WHERE `ID` = 955209;
UPDATE `coa_client_spell_description` SET `Description` = 'Shape in and out of the form of the Essence of Madrigosa.' WHERE `ID` = 955210;
UPDATE `coa_client_spell_description` SET `Description` = 'Shape in and out of the form of the Essence of Madrigosa.' WHERE `ID` = 955211;
UPDATE `coa_client_spell_description` SET `Description` = 'Shape in and out of the form of the Essence of Madrigosa.' WHERE `ID` = 955212;
UPDATE `coa_client_spell_description` SET `Description` = 'Take on the form of the Essence of Kalecgos.' WHERE `ID` = 955213;
UPDATE `coa_client_spell_description` SET `Description` = 'Shape in and out of the form of the Essence of Kalecgos.' WHERE `ID` = 955214;
UPDATE `coa_client_spell_description` SET `Description` = 'Shape in and out of the form of the Essence of Kalecgos.' WHERE `ID` = 955215;
UPDATE `coa_client_spell_description` SET `Description` = 'Shape in and out of the form of the Essence of Kalecgos.' WHERE `ID` = 955216;
UPDATE `coa_client_spell_description` SET `Description` = 'Shape in and out of the form of the Essence of Kalecgos.' WHERE `ID` = 955217;
UPDATE `coa_client_spell_description` SET `Description` = 'Take on the form of the Essence of Anveena.' WHERE `ID` = 955218;
UPDATE `coa_client_spell_description` SET `Description` = 'Shape in and out of the form of the Essence of Anveena.' WHERE `ID` = 955219;
UPDATE `coa_client_spell_description` SET `Description` = 'Shape in and out of the form of the Essence of Anveena.' WHERE `ID` = 955220;
UPDATE `coa_client_spell_description` SET `Description` = 'Shape in and out of the form of the Essence of Anveena.' WHERE `ID` = 955221;
UPDATE `coa_client_spell_description` SET `Description` = 'Shape in and out of the form of the Essence of Anveena.' WHERE `ID` = 955222;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Nexus Mage''s Hover Disc.' WHERE `ID` = 955229;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cataclysmic Gladiator''s Storm Dragon.' WHERE `ID` = 958020;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 962475;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 962476;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lavaborn Steed of Xoroth. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 965045;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the horse called Seabiscuit. This mount changes depending on your Riding skill and location.' WHERE `ID` = 966002;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Seabiscuit.' WHERE `ID` = 966003;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Seabiscuit.' WHERE `ID` = 966004;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Soulhound mount. This mount changes depending on your Riding skill and location.' WHERE `ID` = 966203;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Soulhound.' WHERE `ID` = 966204;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Soulhound.' WHERE `ID` = 966205;
UPDATE `coa_client_spell_description` SET `Description` = 'Teaches you how to transform into the Prophet''s Great Raven.' WHERE `ID` = 970040;
UPDATE `coa_client_spell_description` SET `Description` = 'Teaches you how to transform into the Archmage''s Great Raven.' WHERE `ID` = 970041;
UPDATE `coa_client_spell_description` SET `Description` = 'Teaches you how to transform into the Guardian''s Great Raven.' WHERE `ID` = 970042;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Chaos-Forged Dreadwing.' WHERE `ID` = 974101;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dark Ranger General''s Dreadwing.' WHERE `ID` = 974102;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Violet Sky Stalker.' WHERE `ID` = 976012;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Violet Sky Stalker.' WHERE `ID` = 976013;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Violet Sky Stalker.' WHERE `ID` = 976014;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Violet Sky Stalker.' WHERE `ID` = 976015;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Violet Sky Stalker.' WHERE `ID` = 976016;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Stygian Sky Stalker.' WHERE `ID` = 976017;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Stygian Sky Stalker.' WHERE `ID` = 976018;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Stygian Sky Stalker.' WHERE `ID` = 976019;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Stygian Sky Stalker.' WHERE `ID` = 976020;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Stygian Sky Stalker.' WHERE `ID` = 976021;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses yourFeral Armored Growler' WHERE `ID` = 977203;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses yourSavage Armored Growler' WHERE `ID` = 977204;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses yourVerdant Armored Growler' WHERE `ID` = 977205;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses yourRabid Armored Growler' WHERE `ID` = 977206;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses yourCrimson Armored Growler' WHERE `ID` = 977207;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses yourFerocious Armored Growler' WHERE `ID` = 977208;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 978312;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scribe''s Trusted Trailbear.' WHERE `ID` = 978410;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the horse called Ghostly Moose. This mount changes depending on your Riding skill and location.' WHERE `ID` = 979855;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Ghostly Moose.' WHERE `ID` = 979856;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Ghostly Moose.' WHERE `ID` = 979857;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Misty Fox mount. This mount changes depending on your Riding skill and location.' WHERE `ID` = 979858;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Misty Fox.' WHERE `ID` = 979859;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses riding mount called Savage Raptor. This mount changes depending on your Riding skill and location.' WHERE `ID` = 979860;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses riding mount called Swift Shore Strider. This mount changes depending on your Riding skill and location.' WHERE `ID` = 979861;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses riding mount called Darkmoon Bear. This mount changes depending on your Riding skill and location.' WHERE `ID` = 979862;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses riding mount called Ghostly Charger. This mount changes depending on your Riding skill and location.' WHERE `ID` = 979863;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the mount called Tear of Elune. This mount changes depending on your Riding skill and location.' WHERE `ID` = 979870;
UPDATE `coa_client_spell_description` SET `Description` = 'Allows you to transform to Tear of Elune.' WHERE `ID` = 979871;
UPDATE `coa_client_spell_description` SET `Description` = 'Allows you to transform to Tear of Elune.' WHERE `ID` = 979872;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Ratstallion. This mount changes depending on your Riding skill and location.' WHERE `ID` = 979873;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Ratstallion.' WHERE `ID` = 979874;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Ratstallion.' WHERE `ID` = 979875;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Ashhide Mushan Beast. This mount changes depending on your Riding skill and location.' WHERE `ID` = 979876;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Ashhide Mushan Beast. This mount changes depending on your Riding skill and location.' WHERE `ID` = 979877;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Ashhide Mushan Beast. This mount changes depending on your Riding skill and location.' WHERE `ID` = 979878;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wandering Ancient' WHERE `ID` = 979879;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Misty Fox.' WHERE `ID` = 979900;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Royalfang Widow mount. This mount changes depending on your Riding skill and location.' WHERE `ID` = 979901;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Royalfang Widow.' WHERE `ID` = 979902;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Royalfang Widow.' WHERE `ID` = 979903;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 982633;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 982634;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wonderous Wavewhisker.' WHERE `ID` = 983225;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fabulous Foamfin.' WHERE `ID` = 983226;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Glamorous Geysergill.' WHERE `ID` = 983227;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Astral Cloud Serpent.' WHERE `ID` = 983803;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Astral Cloud Serpent.' WHERE `ID` = 983804;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Astral Cloud Serpent.' WHERE `ID` = 983805;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Astral Cloud Serpent.' WHERE `ID` = 983806;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Astral Cloud Serpent.' WHERE `ID` = 983807;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 984780;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Savage Raptor.' WHERE `ID` = 984850;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Savage Raptor.' WHERE `ID` = 984851;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Big Battle Bear.' WHERE `ID` = 984852;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Big Battle Bear.' WHERE `ID` = 984853;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Darkmoon Bear.' WHERE `ID` = 984854;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Darkmoon Bear.' WHERE `ID` = 984855;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Ghostly Charger.' WHERE `ID` = 984856;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Ghostly Charger.' WHERE `ID` = 984857;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Swift Shore Strider.' WHERE `ID` = 984858;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Swift Shore Strider.' WHERE `ID` = 984859;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Swift Zhevra.' WHERE `ID` = 984860;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Swift Zhevra.' WHERE `ID` = 984861;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Magic Rooster.' WHERE `ID` = 984862;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Magic Rooster.' WHERE `ID` = 984863;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses riding mount called Spectral Steed. This ground mount changes depending on your Riding skill.' WHERE `ID` = 985005;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Spectral Steed.' WHERE `ID` = 985006;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Spectral Steed.' WHERE `ID` = 985007;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Felflame Talbuk mount. This mount changes depending on your Riding skill and location.' WHERE `ID` = 985350;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Felflame Talbuk.' WHERE `ID` = 985351;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Felflame Talbuk.' WHERE `ID` = 985352;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the horse called Doomed Infernal. This mount changes depending on your Riding skill and location.' WHERE `ID` = 985353;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Doomed Infernal.' WHERE `ID` = 985354;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Doomed Infernal.' WHERE `ID` = 985355;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Core Hound mount. This mount changes depending on your Riding skill and location.' WHERE `ID` = 988100;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Core Hound mount. This mount changes depending on your Riding skill and location.' WHERE `ID` = 988101;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Core Hound.' WHERE `ID` = 988102;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Core Hound.' WHERE `ID` = 988103;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the horse called Shadow Fel Hound. This mount changes depending on your Riding skill and location.' WHERE `ID` = 988104;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Shadow Fel Hound.' WHERE `ID` = 988105;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Shadow Fel Hound.' WHERE `ID` = 988106;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Highmountain Elderhorn mount. This mount changes depending on your Riding skill and location.' WHERE `ID` = 988107;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Highmountain Elderhorn.' WHERE `ID` = 988108;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Highmountain Elderhorn.' WHERE `ID` = 988109;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Snowy Hyena mount. This mount changes depending on your Riding skill and location.' WHERE `ID` = 988110;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Snowy Hyena.' WHERE `ID` = 988111;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Snowy Hyena.' WHERE `ID` = 988112;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Grinning Reaver mount. This mount changes depending on your Riding skill and location.' WHERE `ID` = 988113;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Grinning Reaver.' WHERE `ID` = 988114;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Grinning Reaver.' WHERE `ID` = 988115;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Mystic Runesaber mount. This mount changes depending on your Riding skill and location.' WHERE `ID` = 988116;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Mystic Runesaber.' WHERE `ID` = 988117;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Mystic Runesaber.' WHERE `ID` = 988118;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Westfall Donkey mount This mount changes depending on your Riding skill and location.' WHERE `ID` = 988119;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Westfall Donkey.' WHERE `ID` = 988120;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a Westfall Donkey.' WHERE `ID` = 988121;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the horse called Valorous Charger. This mount changes depending on your Riding skill and location.' WHERE `ID` = 988122;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Valorous Charger.' WHERE `ID` = 988123;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Valorous Charger.' WHERE `ID` = 988124;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the horse called Accursed Wrathsteed. This mount changes depending on your Riding skill and location.' WHERE `ID` = 988125;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Accursed Wrathsteed.' WHERE `ID` = 988126;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Accursed Wrathsteed.' WHERE `ID` = 988127;
UPDATE `coa_client_spell_description` SET `Description` = 'Increases your movement speed by $s2%.' WHERE `ID` = 991020;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tinkertrot.' WHERE `ID` = 991571;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Junkheap Drifter.' WHERE `ID` = 992089;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scrapyard Ride.' WHERE `ID` = 992092;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scrapmetal Roamer.' WHERE `ID` = 992093;
UPDATE `coa_client_spell_description` SET `Description` = 'Kaladin Base RE Placehold' WHERE `ID` = 997141;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Luminous Banshee''s Charger. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 997802;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sickly Banshee''s Charger. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 997803;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Grotesque Banshee''s Charger. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 997804;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wailing Banshee''s Charger. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 997805;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Startouched Furline.' WHERE `ID` = 998757;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the horse called Chaotic Runesaber. This mount changes depending on your Riding skill and location.' WHERE `ID` = 999116;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Chaotic Runesaber.' WHERE `ID` = 999117;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Chaotic Runesaber.' WHERE `ID` = 999118;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dustcoat Direwolf.' WHERE `ID` = 1000000;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Goldenback Cloudstrider.' WHERE `ID` = 1000004;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Silverplume Cloudstrider.' WHERE `ID` = 1000005;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Duskdown Cloudstrider.' WHERE `ID` = 1000011;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Verdanttuft Cloudstrider.' WHERE `ID` = 1000012;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Rosequill Cloudstrider.' WHERE `ID` = 1000013;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Demonic Gladiator''s Storm Dragon.' WHERE `ID` = 1000017;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Demonic Gladiator''s Storm Dragon.' WHERE `ID` = 1000018;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Demonic Gladiator''s Storm Dragon.' WHERE `ID` = 1000019;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Demonic Gladiator''s Storm Dragon.' WHERE `ID` = 1000020;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Demonic Gladiator''s Storm Dragon.' WHERE `ID` = 1000021;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses riding mount.' WHERE `ID` = 1000027;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses riding mount.' WHERE `ID` = 1000028;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses riding mount.' WHERE `ID` = 1000029;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses riding mount.' WHERE `ID` = 1000030;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 1002146;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 1002147;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 1002148;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 1002149;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gladiator''s Void Crocolisk. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1006007;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gladiator''s Abyssal Crocolisk. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1006008;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gladiator''s Jade Crocolisk. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1006010;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gladiator''s Crag Crocolisk. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1006111;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Violet Spellwing.' WHERE `ID` = 1010002;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Violet Spellwing.' WHERE `ID` = 1010003;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Violet Spellwing.' WHERE `ID` = 1010004;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Violet Spellwing.' WHERE `ID` = 1010005;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Violet Spellwing.' WHERE `ID` = 1010006;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel-Corrupted Ruinstrider.' WHERE `ID` = 1011390;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Candy Copter. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1011559;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Beast' WHERE `ID` = 1014569;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arcane Bound Core Hound.' WHERE `ID` = 1014570;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Solar Spirehawk.' WHERE `ID` = 1023210;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Solar Spirehawk.' WHERE `ID` = 1023211;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Solar Spirehawk.' WHERE `ID` = 1023212;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Solar Spirehawk.' WHERE `ID` = 1023213;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Solar Spirehawk.' WHERE `ID` = 1023214;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Silverwind Larion. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1025307;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Adorned Northeron Gryphon. . This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1025808;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your High Shaman''s Aerie Gryphon. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1025809;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cinder-Plumed Highland Gryphon. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1025810;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Emberwing Sky Guide. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1025811;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your The Headless Horseman''s Chilling Charger. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1039012;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your The Headless Horseman''s Ghoulish Charger. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1039013;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your The Headless Horseman''s Burning Charger. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1039014;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your The Headless Horseman''s Hallowed Charger. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1039015;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Golden Regal Scarab.' WHERE `ID` = 1057930;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Golden Regal Scarab.' WHERE `ID` = 1057931;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Golden Regal Scarab.' WHERE `ID` = 1057932;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Golden Regal Scarab.' WHERE `ID` = 1057933;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Golden Regal Scarab.' WHERE `ID` = 1057934;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Jeweled Copper Scarab.

Granted to heroes who spot trouble before it starts. Your swift report kept Azeroth''s adventures fair and fun for all. Stay vigilant—your watchful eyes earn special rewards!' WHERE `ID` = 1057935;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Jeweled Copper Scarab.' WHERE `ID` = 1057936;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Jeweled Copper Scarab.' WHERE `ID` = 1057937;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vigilant Guardian.

Granted to heroes who spot trouble before it starts. Your swift report kept Azeroth''s adventures fair and fun for all. Stay vigilant—your watchful eyes earn special rewards!' WHERE `ID` = 1057938;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Jeweled Copper Scarab.' WHERE `ID` = 1057939;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Jeweled Sapphire Scarab.' WHERE `ID` = 1057940;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Jeweled Sapphire Scarab.' WHERE `ID` = 1057941;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Jeweled Sapphire Scarab.' WHERE `ID` = 1057942;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Jeweled Sapphire Scarab.' WHERE `ID` = 1057943;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Jeweled Sapphire Scarab.' WHERE `ID` = 1057944;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Jeweled Jade Scarab.' WHERE `ID` = 1057945;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Jeweled Jade Scarab.' WHERE `ID` = 1057946;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Jeweled Jade Scarab.' WHERE `ID` = 1057947;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Jeweled Jade Scarab.' WHERE `ID` = 1057948;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Jeweled Jade Scarab.' WHERE `ID` = 1057949;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Void Borne Core Hound' WHERE `ID` = 1096325;
UPDATE `coa_client_spell_description` SET `Description` = 'Emits a high frequency sound, forcing a silithid tank to burrow out from its home beneath the Temple of Ahn''Qiraj. The silithid is obedient to the summoner. Any hostile action towards the rider forces the tank underground.' WHERE `ID` = 1102146;
UPDATE `coa_client_spell_description` SET `Description` = 'Emits a high frequency sound, forcing a silithid tank to burrow out from its home beneath the Temple of Ahn''Qiraj. The silithid is obedient to the summoner. Any hostile action towards the rider forces the tank underground.' WHERE `ID` = 1102147;
UPDATE `coa_client_spell_description` SET `Description` = 'Emits a high frequency sound, forcing a silithid tank to burrow out from its home beneath the Temple of Ahn''Qiraj. The silithid is obedient to the summoner. Any hostile action towards the rider forces the tank underground.' WHERE `ID` = 1102148;
UPDATE `coa_client_spell_description` SET `Description` = 'Emits a high frequency sound, forcing a silithid tank to burrow out from its home beneath the Temple of Ahn''Qiraj. The silithid is obedient to the summoner. Any hostile action towards the rider forces the tank underground.' WHERE `ID` = 1102149;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Celestial Glitterplume.' WHERE `ID` = 1110330;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Celestial Glitterplume.' WHERE `ID` = 1110331;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Celestial Glitterplume.' WHERE `ID` = 1110332;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Celestial Glitterplume.' WHERE `ID` = 1110333;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Celestial Glitterplume.' WHERE `ID` = 1110334;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons a Warhorse, which serves as a mount.' WHERE `ID` = 1113819;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Progenitor Wombat Mount' WHERE `ID` = 1114058;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Progenitor Wombat Mount' WHERE `ID` = 1114059;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Progenitor Wombat Mount' WHERE `ID` = 1114060;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Progenitor Wombat Mount' WHERE `ID` = 1114061;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sulfur Hound' WHERE `ID` = 1114570;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Obsidian Proto Drake.' WHERE `ID` = 1114571;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Obsidian Proto Drake.' WHERE `ID` = 1114572;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Obsidian Proto Drake.' WHERE `ID` = 1114573;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Obsidian Proto Drake.' WHERE `ID` = 1114574;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Obsidian Proto Drake.' WHERE `ID` = 1114575;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Sapphire Proto Drake.' WHERE `ID` = 1114576;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Sapphire Proto Drake.' WHERE `ID` = 1114577;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Sapphire Proto Drake.' WHERE `ID` = 1114578;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Sapphire Proto Drake.' WHERE `ID` = 1114579;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Sapphire Proto Drake.' WHERE `ID` = 1114580;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Amber Proto Drake.' WHERE `ID` = 1114581;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Amber Proto Drake.' WHERE `ID` = 1114582;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Amber Proto Drake.' WHERE `ID` = 1114583;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Amber Proto Drake.' WHERE `ID` = 1114584;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Amber Proto Drake.' WHERE `ID` = 1114585;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Emerald Proto Drake.' WHERE `ID` = 1114586;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Emerald Proto Drake.' WHERE `ID` = 1114587;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Emerald Proto Drake.' WHERE `ID` = 1114588;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Emerald Proto Drake.' WHERE `ID` = 1114589;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Emerald Proto Drake.' WHERE `ID` = 1114590;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Quartz Proto Drake.' WHERE `ID` = 1114591;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Quartz Proto Drake.' WHERE `ID` = 1114592;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Quartz Proto Drake.' WHERE `ID` = 1114593;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Quartz Proto Drake.' WHERE `ID` = 1114594;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Quartz Proto Drake.' WHERE `ID` = 1114595;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Ruby Proto Drake.' WHERE `ID` = 1114596;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Ruby Proto Drake.' WHERE `ID` = 1114597;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Ruby Proto Drake.' WHERE `ID` = 1114598;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Ruby Proto Drake.' WHERE `ID` = 1114599;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Ruby Proto Drake.' WHERE `ID` = 1114600;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Amethyst Proto Drake.' WHERE `ID` = 1114601;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Amethyst Proto Drake.' WHERE `ID` = 1114602;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Amethyst Proto Drake.' WHERE `ID` = 1114603;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Amethyst Proto Drake.' WHERE `ID` = 1114604;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arena Masters Amethyst Proto Drake.' WHERE `ID` = 1114605;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azure Whiskers.' WHERE `ID` = 1120802;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lumina WhiskerBlade.' WHERE `ID` = 1120803;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Silvershine Sentinel.' WHERE `ID` = 1120804;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons a Charger, which serves as a mount. This is a very fast mount.' WHERE `ID` = 1123214;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Flarendo the Furious.' WHERE `ID` = 1128881;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Crusader''s Direhorn.' WHERE `ID` = 1130113;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons a Charger, which serves as a mount. This is a very fast mount.' WHERE `ID` = 1134767;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons a warhorse, which serves as a mount.' WHERE `ID` = 1134769;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Amethyst Ruinstrider.' WHERE `ID` = 1138418;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wild Pink Elekk.' WHERE `ID` = 1138419;
UPDATE `coa_client_spell_description` SET `Description` = 'Shapeshift into a bear, increasing melee attack power by $1101178s3, armor contribution from items by $1101178s1%, and Stamina by $1101178s2%. Also protects the caster from Polymorph effects and allows the use of various bear abilities.

The act of shapeshifting frees the caster of Polymorph and Movement Impairing effects.' WHERE `ID` = 1142363;
UPDATE `coa_client_spell_description` SET `Description` = 'Shapeshift into a bear, increasing melee attack power by $1101178s3, armor contribution from items by $1101178s1%, and Stamina by $1101178s2%. Also protects the caster from Polymorph effects and allows the use of various bear abilities.

The act of shapeshifting frees the caster of Polymorph and Movement Impairing effects.' WHERE `ID` = 1142387;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azure Worldbreaker.' WHERE `ID` = 1147207;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your rideable Acherus Deathcharger. This is a very fast mount.' WHERE `ID` = 1148778;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Unbound Star-Eater. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1156655;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses The Bronze Key of the Everlasting Treasure' WHERE `ID` = 1159337;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses The Mossy Key of the Everlasting Treasure' WHERE `ID` = 1159338;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses The Arcane Key of the Everlasting Treasure' WHERE `ID` = 1159339;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses The Shadow Key of the Everlasting Treasure' WHERE `ID` = 1159340;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses The Brass Key of the Everlasting Treasure' WHERE `ID` = 1159341;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gnomish "Eco-Friendly" Plane.' WHERE `ID` = 1159342;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gnomish "Eco-Friendly" Plane.' WHERE `ID` = 1159343;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gnomish "Eco-Friendly" Plane.' WHERE `ID` = 1159344;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gnomish "Eco-Friendly" Plane.' WHERE `ID` = 1159345;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gnomish "Eco-Friendly" Plane.' WHERE `ID` = 1159346;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gnomish "Eco-Friendly" Plane.' WHERE `ID` = 1159347;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gnomish "Eco-Friendly" Plane.' WHERE `ID` = 1159348;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gnomish "Eco-Friendly" Plane.' WHERE `ID` = 1159349;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gnomish "Eco-Friendly" Plane.' WHERE `ID` = 1159350;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gnomish "Eco-Friendly" Plane.' WHERE `ID` = 1159351;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 1163412;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 1163413;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 1163414;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons an Argent Charger, which serves as a mount. This is a very fast mount.' WHERE `ID` = 1166906;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons an Argent Warhorse, which serves as a mount.' WHERE `ID` = 1166907;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your rideable Crimson Deathcharger. This is a very fast mount.' WHERE `ID` = 1173313;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gladiator''s Jungle Crocolisk. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1175594;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gladiator''s Magma Crocolisk. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1175595;
UPDATE `coa_client_spell_description` SET `Description` = 'Emits a high frequency sound, forcing a silithid tank to burrow out from its home beneath the Temple of Ahn''Qiraj. The silithid is obedient to the summoner. Any hostile action towards the rider forces the tank underground.' WHERE `ID` = 1202146;
UPDATE `coa_client_spell_description` SET `Description` = 'Emits a high frequency sound, forcing a silithid tank to burrow out from its home beneath the Temple of Ahn''Qiraj. The silithid is obedient to the summoner. Any hostile action towards the rider forces the tank underground.' WHERE `ID` = 1202147;
UPDATE `coa_client_spell_description` SET `Description` = 'Emits a high frequency sound, forcing a silithid tank to burrow out from its home beneath the Temple of Ahn''Qiraj. The silithid is obedient to the summoner. Any hostile action towards the rider forces the tank underground.' WHERE `ID` = 1202148;
UPDATE `coa_client_spell_description` SET `Description` = 'Emits a high frequency sound, forcing a silithid tank to burrow out from its home beneath the Temple of Ahn''Qiraj. The silithid is obedient to the summoner. Any hostile action towards the rider forces the tank underground.' WHERE `ID` = 1202149;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Crimson Pandaren Phoenix.' WHERE `ID` = 1210595;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Blackbeak Pete.' WHERE `ID` = 1210596;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Blackbeak Pete.' WHERE `ID` = 1210597;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Blackbeak Pete.' WHERE `ID` = 1210598;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Blackbeak Pete.' WHERE `ID` = 1210599;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Blackbeak Pete.' WHERE `ID` = 1210600;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Polly Roger.' WHERE `ID` = 1210601;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Polly Roger.' WHERE `ID` = 1210602;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Polly Roger.' WHERE `ID` = 1210603;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Polly Roger.' WHERE `ID` = 1210604;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Polly Roger.' WHERE `ID` = 1210605;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Squawk Sparrow.' WHERE `ID` = 1210606;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Squawk Sparrow.' WHERE `ID` = 1210607;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Squawk Sparrow.' WHERE `ID` = 1210608;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Squawk Sparrow.' WHERE `ID` = 1210609;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Squawk Sparrow.' WHERE `ID` = 1210610;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scurvy Feathers.' WHERE `ID` = 1210611;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scurvy Feathers.' WHERE `ID` = 1210612;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scurvy Feathers.' WHERE `ID` = 1210613;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scurvy Feathers.' WHERE `ID` = 1210614;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scurvy Feathers.' WHERE `ID` = 1210615;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azure Sky Stalker.' WHERE `ID` = 1216310;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azure Sky Stalker.' WHERE `ID` = 1216311;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azure Sky Stalker.' WHERE `ID` = 1216312;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azure Sky Stalker.' WHERE `ID` = 1216313;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azure Sky Stalker.' WHERE `ID` = 1216314;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cadmium Sky Stalker.' WHERE `ID` = 1216315;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cadmium Sky Stalker.' WHERE `ID` = 1216316;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cadmium Sky Stalker.' WHERE `ID` = 1216317;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cadmium Sky Stalker.' WHERE `ID` = 1216318;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cadmium Sky Stalker.' WHERE `ID` = 1216319;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Coldflame Cormaera. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1231384;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felborn Cormaera. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1231385;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Molten Cormaera. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1231386;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lavaborn Cormaera. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1231387;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 1234456;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 1234457;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 1234458;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mechagon Peacekeeper.' WHERE `ID` = 1245284;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mechagon Peacekeeper.' WHERE `ID` = 1245285;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mechagon Peacekeeper.' WHERE `ID` = 1245286;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mechagon Peacekeeper.' WHERE `ID` = 1245287;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mechagon Peacekeeper.' WHERE `ID` = 1245288;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mechagon Assault Tank.' WHERE `ID` = 1245289;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mechagon Assault Tank.' WHERE `ID` = 1245290;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mechagon Assault Tank.' WHERE `ID` = 1245291;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mechagon Assault Tank.' WHERE `ID` = 1245292;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mechagon Assault Tank.' WHERE `ID` = 1245293;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mechagon Enforcer Unit.' WHERE `ID` = 1245294;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mechagon Enforcer Unit.' WHERE `ID` = 1245295;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mechagon Enforcer Unit.' WHERE `ID` = 1245296;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mechagon Enforcer Unit.' WHERE `ID` = 1245297;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mechagon Enforcer Unit.' WHERE `ID` = 1245298;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Emerald Hippogryph.' WHERE `ID` = 1287665;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Alliance Electro Eel.' WHERE `ID` = 1288502;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Horde Electro Eel.' WHERE `ID` = 1288503;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Brown Loyal Snapdragon.' WHERE `ID` = 1299998;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Serene Loyal Snapdragon' WHERE `ID` = 1299999;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eldritch Loyal Snapdragon' WHERE `ID` = 1300000;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mosswither Loyal Snapdragon' WHERE `ID` = 1300001;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sunspine Loyal Snapdragon' WHERE `ID` = 1300002;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Starshade Loyal Snapdragon' WHERE `ID` = 1300003;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Blazing Loyal Snapdragon' WHERE `ID` = 1300004;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Radiant Loyal Snapdragon' WHERE `ID` = 1300005;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Golden Armored Storm Gryphon.' WHERE `ID` = 1320257;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Bronze Armored Storm Gryphon.' WHERE `ID` = 1320258;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Dark Armored Storm Gryphon.' WHERE `ID` = 1320259;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Silver Armored Storm Gryphon.' WHERE `ID` = 1320260;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Obsidian Shredder Tank.' WHERE `ID` = 1347232;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azure Shredder Tank.' WHERE `ID` = 1347233;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Verdant Shredder Tank.' WHERE `ID` = 1347234;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Amethyst Shredder Tank.' WHERE `ID` = 1347235;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Crimson Shredder Tank.' WHERE `ID` = 1347236;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Amber Shredder Tank.' WHERE `ID` = 1347237;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Black K''arroc. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1355341;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sapphire K''arroc. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1355342;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sunny K''arroc. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1355343;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Orange K''arroc. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1355344;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Violet K''arroc. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1355345;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Snowy K''arroc. This mount''s speed changes depending on your Riding skill and location.' WHERE `ID` = 1355346;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bleached Ruinstrider.' WHERE `ID` = 1521477;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bleakhoof Ruinstrider.' WHERE `ID` = 1521479;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cerulean Ruinstrider.' WHERE `ID` = 1521480;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Darkened Ruinstrider.' WHERE `ID` = 1521499;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Crimson Ruinstrider.' WHERE `ID` = 1529960;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sun-Kissed Ruinstrider.' WHERE `ID` = 1554789;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Umber Ruinstrider.' WHERE `ID` = 1555555;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Beryl Ruinstrider.' WHERE `ID` = 1555999;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wicked Soul Distorter.' WHERE `ID` = 1591687;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wicked Soul Distorter.' WHERE `ID` = 1591688;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wicked Soul Distorter.' WHERE `ID` = 1591689;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wicked Soul Distorter.' WHERE `ID` = 1591690;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wicked Soul Distorter.' WHERE `ID` = 1591691;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Elementium Dragon.' WHERE `ID` = 1591692;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Elementium Dragon.' WHERE `ID` = 1591693;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Elementium Dragon.' WHERE `ID` = 1591694;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Elementium Dragon.' WHERE `ID` = 1591695;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Elementium Dragon.' WHERE `ID` = 1591696;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Darkmaul.' WHERE `ID` = 1625499;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Amber Shardhide.' WHERE `ID` = 1625500;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Beryl Shardhide.' WHERE `ID` = 1625501;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Crimson Shardhide.' WHERE `ID` = 1625502;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cerulean Shardhide.' WHERE `ID` = 1625503;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses High Tinker Mekkatorque''s Suit' WHERE `ID` = 1625506;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Bound Blizzard' WHERE `ID` = 1625507;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Red Ghastly Rider.' WHERE `ID` = 1701524;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Red Ghastly Rider.' WHERE `ID` = 1701525;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Red Ghastly Rider.' WHERE `ID` = 1701526;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Red Ghastly Rider.' WHERE `ID` = 1701527;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Red Ghastly Rider.' WHERE `ID` = 1701528;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Blue Ghastly Rider.' WHERE `ID` = 1701529;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Blue Ghastly Rider.' WHERE `ID` = 1701530;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Blue Ghastly Rider.' WHERE `ID` = 1701531;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Blue Ghastly Rider.' WHERE `ID` = 1701532;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Blue Ghastly Rider.' WHERE `ID` = 1701533;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Cyan Ghastly Rider.' WHERE `ID` = 1701534;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Cyan Ghastly Rider.' WHERE `ID` = 1701535;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Cyan Ghastly Rider.' WHERE `ID` = 1701536;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Cyan Ghastly Rider.' WHERE `ID` = 1701537;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Cyan Ghastly Rider.' WHERE `ID` = 1701538;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Purple Ghastly Rider.' WHERE `ID` = 1701539;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Purple Ghastly Rider.' WHERE `ID` = 1701540;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Purple Ghastly Rider.' WHERE `ID` = 1701541;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Purple Ghastly Rider.' WHERE `ID` = 1701542;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Purple Ghastly Rider.' WHERE `ID` = 1701543;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Yellow Ghastly Rider.' WHERE `ID` = 1701544;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Yellow Ghastly Rider.' WHERE `ID` = 1701545;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Yellow Ghastly Rider.' WHERE `ID` = 1701546;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Yellow Ghastly Rider.' WHERE `ID` = 1701547;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Yellow Ghastly Rider.' WHERE `ID` = 1701548;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Green Ghastly Rider.' WHERE `ID` = 1701549;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Green Ghastly Rider.' WHERE `ID` = 1701550;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Green Ghastly Rider.' WHERE `ID` = 1701551;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Green Ghastly Rider.' WHERE `ID` = 1701552;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Eves Green Ghastly Rider.' WHERE `ID` = 1701553;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tzar, Lord of Steeds.' WHERE `ID` = 1701554;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tzar, Lord of Steeds.' WHERE `ID` = 1701555;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tzar, Lord of Steeds.' WHERE `ID` = 1701556;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tzar, Lord of Steeds.' WHERE `ID` = 1701557;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tzar, Lord of Steeds.' WHERE `ID` = 1701558;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Corrupted Voidwing.' WHERE `ID` = 1701560;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Corrupted Voidwing.' WHERE `ID` = 1701561;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Corrupted Voidwing.' WHERE `ID` = 1701562;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Corrupted Voidwing.' WHERE `ID` = 1701563;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Corrupted Voidwing.' WHERE `ID` = 1701564;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Voidwing.' WHERE `ID` = 1701565;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Voidwing.' WHERE `ID` = 1701566;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Voidwing.' WHERE `ID` = 1701567;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Voidwing.' WHERE `ID` = 1701568;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fel Voidwing.' WHERE `ID` = 1701569;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mystic Dreamrunner.' WHERE `ID` = 2540145;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mystic Dreamrunner.' WHERE `ID` = 2540146;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mystic Dreamrunner.' WHERE `ID` = 2540147;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mystic Dreamrunner.' WHERE `ID` = 2540148;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mystic Dreamrunner.' WHERE `ID` = 2540149;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mystic Dreamrunner.' WHERE `ID` = 2540150;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Red Wind Rider mount. This is a very fast mount.' WHERE `ID` = 6725477;
UPDATE `coa_client_spell_description` SET `Description` = 'Your Warrior abilities that do not cost mana can be used in Cat Form without leaving it.' WHERE `ID` = 9726361;
UPDATE `coa_client_spell_description` SET `Description` = 'Your Druid abilities that do not cost mana can be used in Cat Form without leaving it.' WHERE `ID` = 9726362;
UPDATE `coa_client_spell_description` SET `Description` = 'Your Rogue abilities that do not cost mana can be used in Cat Form without leaving it.' WHERE `ID` = 9726363;
UPDATE `coa_client_spell_description` SET `Description` = 'Your Death Knight abilities that do not cost mana can be used in Cat Form without leaving it.' WHERE `ID` = 9726364;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 9930979;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 9930980;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 9930981;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Nether Drake mount.' WHERE `ID` = 9931108;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Nether Drake mount.' WHERE `ID` = 9931109;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Nether Drake mount. This is an extremely fast mount.' WHERE `ID` = 9931110;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Nether Drake mount.' WHERE `ID` = 9931111;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Swift Nether Drake mount.' WHERE `ID` = 9931112;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Hand of Salaranga.' WHERE `ID` = 9931308;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Hand of Hrestimorak.' WHERE `ID` = 9931315;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Hand of Nilganihmaht.' WHERE `ID` = 9931316;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Hand of Ascension.' WHERE `ID` = 9931317;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Hand of Ascension.' WHERE `ID` = 9931318;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sunwarmed Furline.' WHERE `ID` = 9931327;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mawsworn Charger.' WHERE `ID` = 9931329;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Fallen Charger.' WHERE `ID` = 9931330;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Soulbound Gloomcharger.' WHERE `ID` = 9931331;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sanctum Gloomcharger.' WHERE `ID` = 9931332;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Reins of the Undercity Plaguebat.' WHERE `ID` = 9931367;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Blacksteel Battleboar.' WHERE `ID` = 9931520;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Armored Razorback.' WHERE `ID` = 9931521;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Giant Coldsnout.' WHERE `ID` = 9931522;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Rocktusk Battleboar.' WHERE `ID` = 9931523;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Domesticated Razorback.' WHERE `ID` = 9931524;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Deathtusk Felboar.' WHERE `ID` = 9931525;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bristling Hellboar.' WHERE `ID` = 9931526;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Frostplains Battleboar.' WHERE `ID` = 9931527;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cobalt Primordial Direhorn.' WHERE `ID` = 9931528;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Slate Primordial Direhorn.' WHERE `ID` = 9931529;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Jade Primordial Direhorn.' WHERE `ID` = 9931530;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Spawn of Horridon.' WHERE `ID` = 9931531;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Crimson Primal Direhorn.' WHERE `ID` = 9931532;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Golden Primal Direhorn.' WHERE `ID` = 9931533;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Palehide Direhorn.' WHERE `ID` = 9931534;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Zandalari Direhorn.' WHERE `ID` = 9931535;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Amber Scorpion.' WHERE `ID` = 9931536;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ashhide Mushan Beast.' WHERE `ID` = 9931537;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Son of Galleon.' WHERE `ID` = 9931538;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Kalu''ak Whalebone Glider.' WHERE `ID` = 9931539;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Great Brown Dragon Turtle.' WHERE `ID` = 9931540;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Great Green Dragon Turtle.' WHERE `ID` = 9931541;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Great Purple Dragon Turtle.' WHERE `ID` = 9931542;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Great Red Dragon Turtle.' WHERE `ID` = 9931543;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Great Blue Dragon Turtle.' WHERE `ID` = 9931544;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bloodhoof Bull.' WHERE `ID` = 9931545;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Witherhide Cliffstomper.' WHERE `ID` = 9931546;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tundra Icehoof.' WHERE `ID` = 9931547;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Trained Icehoof.' WHERE `ID` = 9931548;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ironhoof Destroyer.' WHERE `ID` = 9931549;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your White Riding Goat.' WHERE `ID` = 9931556;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Brown Riding Goat.' WHERE `ID` = 9931557;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Black Riding Goat.' WHERE `ID` = 9931558;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Champion''s Treadblade.' WHERE `ID` = 9931559;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Warlord''s Deathwheel.' WHERE `ID` = 9931560;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sapphire Riverbeast.' WHERE `ID` = 9931562;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mosshide Riverwallow.' WHERE `ID` = 9931563;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mudback Riverbeast.' WHERE `ID` = 9931564;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Trained Riverwallow.' WHERE `ID` = 9931565;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dark Phoenix.' WHERE `ID` = 9931567;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mottled Meadowstomper.' WHERE `ID` = 9931568;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Trained Meadowstomper.' WHERE `ID` = 9931569;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Shadowhide Pearltusk.' WHERE `ID` = 9931570;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dusty Rockhide.' WHERE `ID` = 9931571;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Armored Irontusk.' WHERE `ID` = 9931572;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dustmane Direwolf.' WHERE `ID` = 9931573;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Infernal Direwolf.' WHERE `ID` = 9931574;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Garn Nighthowl.' WHERE `ID` = 9931575;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Garn Steelmaw.' WHERE `ID` = 9931576;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Warsong Direfang.' WHERE `ID` = 9931577;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Armored Frostwolf.' WHERE `ID` = 9931578;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ironside Warwolf.' WHERE `ID` = 9931579;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Smoky Direwolf.' WHERE `ID` = 9931580;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Swift Frostwolf.' WHERE `ID` = 9931581;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Trained Snarler.' WHERE `ID` = 9931582;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Glacial Tidestorm.' WHERE `ID` = 9931591;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Soultwisted Deathwalker.' WHERE `ID` = 9931592;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Soultwisted Deathwalker.' WHERE `ID` = 9931593;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Soultwisted Deathwalker.' WHERE `ID` = 9931594;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Soultwisted Deathwalker.' WHERE `ID` = 9931595;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Soultwisted Deathwalker.' WHERE `ID` = 9931596;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wastewarped Deathwalker.' WHERE `ID` = 9931597;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wastewarped Deathwalker.' WHERE `ID` = 9931598;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wastewarped Deathwalker.' WHERE `ID` = 9931599;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wastewarped Deathwalker.' WHERE `ID` = 9931600;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wastewarped Deathwalker.' WHERE `ID` = 9931601;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Restoration Deathwalker.' WHERE `ID` = 9931602;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Restoration Deathwalker.' WHERE `ID` = 9931603;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Restoration Deathwalker.' WHERE `ID` = 9931604;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Restoration Deathwalker.' WHERE `ID` = 9931605;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Restoration Deathwalker.' WHERE `ID` = 9931606;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sintouched Deathwalker.' WHERE `ID` = 9931607;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sintouched Deathwalker.' WHERE `ID` = 9931608;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sintouched Deathwalker.' WHERE `ID` = 9931609;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sintouched Deathwalker.' WHERE `ID` = 9931610;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sintouched Deathwalker.' WHERE `ID` = 9931611;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Sharkbait.' WHERE `ID` = 9931612;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Glacial Tidestorm.' WHERE `ID` = 9931613;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Glacial Tidestorm.' WHERE `ID` = 9931614;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Glacial Tidestorm.' WHERE `ID` = 9931615;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Glacial Tidestorm.' WHERE `ID` = 9931616;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Blue Proto-Drake.' WHERE `ID` = 9931620;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Blue Proto-Drake.' WHERE `ID` = 9931621;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Blue Proto-Drake.' WHERE `ID` = 9931622;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Blue Proto-Drake.' WHERE `ID` = 9931623;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Missy Mousekewitz Mount.' WHERE `ID` = 9934005;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Sarge.' WHERE `ID` = 9934006;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Broom.' WHERE `ID` = 9934007;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Broom.' WHERE `ID` = 9934008;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Dread Raven.' WHERE `ID` = 9934009;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Dread Raven.' WHERE `ID` = 9934010;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Dread Raven.' WHERE `ID` = 9934011;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Dread Raven.' WHERE `ID` = 9934012;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Dread Raven.' WHERE `ID` = 9934013;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Diseased Sewer Rat.' WHERE `ID` = 9934014;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Felsaber.' WHERE `ID` = 9934015;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Felsaber.' WHERE `ID` = 9934016;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Felsaber.' WHERE `ID` = 9934017;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Lava Mammoth.' WHERE `ID` = 9934027;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felfire Steed.' WHERE `ID` = 9934028;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Felsaber.' WHERE `ID` = 9934029;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Felfire Emberwrym.' WHERE `ID` = 9934030;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Felfire Hound.' WHERE `ID` = 9934031;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Basilisk.' WHERE `ID` = 9934037;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Argent Courser.' WHERE `ID` = 9934038;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Argent Courser.' WHERE `ID` = 9934039;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Argent Courser.' WHERE `ID` = 9934040;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Black Vulpine Familiar.' WHERE `ID` = 9934043;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Green Vulpine Familiar.' WHERE `ID` = 9934044;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Grey Vulpine Familiar.' WHERE `ID` = 9934045;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Spectral Familiar.' WHERE `ID` = 9934046;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Light Purple Vulpine Familiar.' WHERE `ID` = 9934047;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dark Red Vulpine Familiar.' WHERE `ID` = 9934048;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Light Red Vulpine Familiar.' WHERE `ID` = 9934049;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your White Vulpine Familiar.' WHERE `ID` = 9934050;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Felfire).' WHERE `ID` = 9934051;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Arcane).' WHERE `ID` = 9934052;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Icy).' WHERE `ID` = 9934053;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Farseer''s - Raging Tempest (Earth).' WHERE `ID` = 9934054;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bloodthirsty Armored Direbat.' WHERE `ID` = 9934055;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Moon-Bathed Feline.' WHERE `ID` = 9934057;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Hyena.' WHERE `ID` = 9934058;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Hyena.' WHERE `ID` = 9934059;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Hyena.' WHERE `ID` = 9934060;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Hyena.' WHERE `ID` = 9934061;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Hyena.' WHERE `ID` = 9934062;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Rooster.' WHERE `ID` = 9934067;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Rooster.' WHERE `ID` = 9934068;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Darkhound.' WHERE `ID` = 9934069;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Darkhound.' WHERE `ID` = 9934070;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Darkhound.' WHERE `ID` = 9934071;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Darkhound.' WHERE `ID` = 9934072;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Darkhound.' WHERE `ID` = 9934073;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Darkhound.' WHERE `ID` = 9934074;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Darkhound.' WHERE `ID` = 9934075;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Darkhound.' WHERE `ID` = 9934076;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Darkhound.' WHERE `ID` = 9934077;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tangled Dreamweaver.' WHERE `ID` = 9934080;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Wintertide Dreamweaver.' WHERE `ID` = 9934081;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sapphire Gulper.' WHERE `ID` = 9934082;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Ochre Gulper.' WHERE `ID` = 9934083;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Amethyst Gulper.' WHERE `ID` = 9934084;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cardinal Gulper.' WHERE `ID` = 9934085;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Russet Gulper.' WHERE `ID` = 9934086;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Autumnal Dreamweaver.' WHERE `ID` = 9934087;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sepia Wind Eagle.' WHERE `ID` = 9934088;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your White Wind Eagle.' WHERE `ID` = 9934089;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Vorquin.' WHERE `ID` = 9934090;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Vorquin.' WHERE `ID` = 9934091;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Vorquin.' WHERE `ID` = 9934092;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Vorquin.' WHERE `ID` = 9934093;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Magmammoth.' WHERE `ID` = 9934094;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Magmammoth.' WHERE `ID` = 9934095;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Magmammoth.' WHERE `ID` = 9934096;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Magmammoth.' WHERE `ID` = 9934097;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Plainswalker Bearer.' WHERE `ID` = 9934098;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Plainswalker Bearer.' WHERE `ID` = 9934099;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Plainswalker Bearer.' WHERE `ID` = 9934100;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Plainswalker Bearer.' WHERE `ID` = 9934101;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Plainswalker Bearer.' WHERE `ID` = 9934102;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tamed Skitterfly.' WHERE `ID` = 9934103;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azure Skitterfly.' WHERE `ID` = 9934104;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Verdant Skitterfly.' WHERE `ID` = 9934105;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Orange Skitterfly.' WHERE `ID` = 9934106;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Yellow Skitterfly.' WHERE `ID` = 9934107;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Scouting Ottuk.' WHERE `ID` = 9934108;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Scouting Ottuk.' WHERE `ID` = 9934109;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Scouting Ottuk.' WHERE `ID` = 9934110;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Scouting Ottuk.' WHERE `ID` = 9934111;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Scouting Ottuk.' WHERE `ID` = 9934112;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable War Ottuk.' WHERE `ID` = 9934113;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable War Ottuk.' WHERE `ID` = 9934114;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable War Ottuk.' WHERE `ID` = 9934115;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable War Ottuk.' WHERE `ID` = 9934116;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable War Ottuk.' WHERE `ID` = 9934117;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Salamanther.' WHERE `ID` = 9934118;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Salamanther.' WHERE `ID` = 9934119;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Salamanther.' WHERE `ID` = 9934120;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Salamanther.' WHERE `ID` = 9934121;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Salamanther.' WHERE `ID` = 9934122;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Magma Slug.' WHERE `ID` = 9934123;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Magma Slug.' WHERE `ID` = 9934124;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Magma Slug.' WHERE `ID` = 9934125;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Magma Slug.' WHERE `ID` = 9934126;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Magmashell.' WHERE `ID` = 9934127;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Magmashell.' WHERE `ID` = 9934128;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Magmashell.' WHERE `ID` = 9934129;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Magmashell.' WHERE `ID` = 9934130;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Hornstrider.' WHERE `ID` = 9934131;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Hornstrider.' WHERE `ID` = 9934132;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Hornstrider.' WHERE `ID` = 9934133;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Hornstrider.' WHERE `ID` = 9934134;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Hornstrider.' WHERE `ID` = 9934135;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Longhorn Thunderspine.' WHERE `ID` = 9934136;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Longhorn Thunderspine.' WHERE `ID` = 9934137;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Longhorn Thunderspine.' WHERE `ID` = 9934138;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Longhorn Thunderspine.' WHERE `ID` = 9934139;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Longhorn Thunderspine.' WHERE `ID` = 9934140;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Red Slyvern.' WHERE `ID` = 9934141;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Red Slyvern.' WHERE `ID` = 9934142;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Red Slyvern.' WHERE `ID` = 9934143;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Red Slyvern.' WHERE `ID` = 9934144;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Liberated Slyvern.' WHERE `ID` = 9934145;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Liberated Slyvern.' WHERE `ID` = 9934146;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Liberated Slyvern.' WHERE `ID` = 9934147;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Liberated Slyvern.' WHERE `ID` = 9934148;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Pale Slyvern.' WHERE `ID` = 9934149;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Pale Slyvern.' WHERE `ID` = 9934150;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Pale Slyvern.' WHERE `ID` = 9934151;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Pale Slyvern.' WHERE `ID` = 9934152;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gold Slyvern.' WHERE `ID` = 9934153;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gold Slyvern.' WHERE `ID` = 9934154;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gold Slyvern.' WHERE `ID` = 9934155;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gold Slyvern.' WHERE `ID` = 9934156;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dark Wind Eagle.' WHERE `ID` = 9934157;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dark Wind Eagle.' WHERE `ID` = 9934158;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dark Wind Eagle.' WHERE `ID` = 9934159;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dark Wind Eagle.' WHERE `ID` = 9934160;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Red Wind Eagle.' WHERE `ID` = 9934161;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Red Wind Eagle.' WHERE `ID` = 9934162;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Red Wind Eagle.' WHERE `ID` = 9934163;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Red Wind Eagle.' WHERE `ID` = 9934164;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sepia Wind Eagle.' WHERE `ID` = 9934165;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sepia Wind Eagle.' WHERE `ID` = 9934166;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sepia Wind Eagle.' WHERE `ID` = 9934167;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sepia Wind Eagle.' WHERE `ID` = 9934168;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your White Wind Eagle.' WHERE `ID` = 9934169;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your White Wind Eagle.' WHERE `ID` = 9934170;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your White Wind Eagle.' WHERE `ID` = 9934171;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your White Wind Eagle.' WHERE `ID` = 9934172;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tamed Skitterfly.' WHERE `ID` = 9934173;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tamed Skitterfly.' WHERE `ID` = 9934174;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tamed Skitterfly.' WHERE `ID` = 9934175;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Tamed Skitterfly.' WHERE `ID` = 9934176;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azure Skitterfly.' WHERE `ID` = 9934177;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azure Skitterfly.' WHERE `ID` = 9934178;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azure Skitterfly.' WHERE `ID` = 9934179;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Azure Skitterfly.' WHERE `ID` = 9934180;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Verdant Skitterfly.' WHERE `ID` = 9934181;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Verdant Skitterfly.' WHERE `ID` = 9934182;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Verdant Skitterfly.' WHERE `ID` = 9934183;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Verdant Skitterfly.' WHERE `ID` = 9934184;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Orange Skitterfly.' WHERE `ID` = 9934185;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Orange Skitterfly.' WHERE `ID` = 9934186;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Orange Skitterfly.' WHERE `ID` = 9934187;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Orange Skitterfly.' WHERE `ID` = 9934188;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Yellow Skitterfly.' WHERE `ID` = 9934189;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Yellow Skitterfly.' WHERE `ID` = 9934190;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Yellow Skitterfly.' WHERE `ID` = 9934191;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Yellow Skitterfly.' WHERE `ID` = 9934192;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Arctic Bear.' WHERE `ID` = 9934194;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Plagued Bear.' WHERE `ID` = 9934195;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Violet Dreamer.' WHERE `ID` = 9934196;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Russet Dreamer.' WHERE `ID` = 9934197;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Aquamarine Dreamer.' WHERE `ID` = 9934198;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sundown Dreamer.' WHERE `ID` = 9934199;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sylverian Dreamer.' WHERE `ID` = 9934200;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Bucky, The Nut-Stasher.' WHERE `ID` = 9934212;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Hammy, The Nut-Hoarder.' WHERE `ID` = 9934213;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Bucky, The Nut-Stasher.' WHERE `ID` = 9934214;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Bucky, The Nut-Stasher.' WHERE `ID` = 9934215;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Bucky, The Nut-Stasher.' WHERE `ID` = 9934216;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Bucky, The Nut-Stasher.' WHERE `ID` = 9934217;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Hammy, The Nut-Hoarder.' WHERE `ID` = 9934218;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Hammy, The Nut-Hoarder.' WHERE `ID` = 9934219;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Hammy, The Nut-Hoarder.' WHERE `ID` = 9934220;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Hammy, The Nut-Hoarder.' WHERE `ID` = 9934221;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Violet Dreamer.' WHERE `ID` = 9934222;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Violet Dreamer.' WHERE `ID` = 9934223;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Violet Dreamer.' WHERE `ID` = 9934224;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Violet Dreamer.' WHERE `ID` = 9934225;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Russet Dreamer.' WHERE `ID` = 9934226;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Russet Dreamer.' WHERE `ID` = 9934227;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Russet Dreamer.' WHERE `ID` = 9934228;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Russet Dreamer.' WHERE `ID` = 9934229;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Aquamarine Dreamer.' WHERE `ID` = 9934230;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Aquamarine Dreamer.' WHERE `ID` = 9934231;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Aquamarine Dreamer.' WHERE `ID` = 9934232;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Aquamarine Dreamer.' WHERE `ID` = 9934233;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sundown Dreamer.' WHERE `ID` = 9934234;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sundown Dreamer.' WHERE `ID` = 9934235;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sundown Dreamer.' WHERE `ID` = 9934236;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sundown Dreamer.' WHERE `ID` = 9934237;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sylverian Dreamer.' WHERE `ID` = 9934238;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sylverian Dreamer.' WHERE `ID` = 9934239;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sylverian Dreamer.' WHERE `ID` = 9934240;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Sylverian Dreamer.' WHERE `ID` = 9934241;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arcane Infused Great-Wyrm.' WHERE `ID` = 9934242;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arcane Infused Great-Wyrm.' WHERE `ID` = 9934243;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arcane Infused Great-Wyrm.' WHERE `ID` = 9934244;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arcane Infused Great-Wyrm.' WHERE `ID` = 9934245;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Arcane Infused Great-Wyrm.' WHERE `ID` = 9934246;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Nether Gorged Great-Wyrm.' WHERE `ID` = 9934247;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Nether Gorged Great-Wyrm.' WHERE `ID` = 9934248;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Nether Gorged Great-Wyrm.' WHERE `ID` = 9934249;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Nether Gorged Great-Wyrm.' WHERE `ID` = 9934250;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Nether Gorged Great-Wyrm.' WHERE `ID` = 9934251;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Shadow Touched Great-Wyrm.' WHERE `ID` = 9934252;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Shadow Touched Great-Wyrm.' WHERE `ID` = 9934253;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Shadow Touched Great-Wyrm.' WHERE `ID` = 9934254;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Shadow Touched Great-Wyrm.' WHERE `ID` = 9934255;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Shadow Touched Great-Wyrm.' WHERE `ID` = 9934256;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mana Crazed Great-Wyrm.' WHERE `ID` = 9934257;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mana Crazed Great-Wyrm.' WHERE `ID` = 9934258;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mana Crazed Great-Wyrm.' WHERE `ID` = 9934259;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mana Crazed Great-Wyrm.' WHERE `ID` = 9934260;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Mana Crazed Great-Wyrm.' WHERE `ID` = 9934261;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Zippy.' WHERE `ID` = 9934264;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gargantuan Grrloc.' WHERE `ID` = 9934269;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gargantuan Bloodfin Grrloc.' WHERE `ID` = 9934270;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gargantuan Rockpool Grrloc.' WHERE `ID` = 9934271;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gargantuan Bluegill Grrloc.' WHERE `ID` = 9934272;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gargantuan Mirefin Grrloc.' WHERE `ID` = 9934273;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Jigglesworth Sr.' WHERE `ID` = 9934279;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Prismatic Slimesaber.' WHERE `ID` = 9934280;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Indigo Slimesaber.' WHERE `ID` = 9934281;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Violet Slimesaber.' WHERE `ID` = 9934282;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Scarlet Slimesaber.' WHERE `ID` = 9934283;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Saffron Slimesaber.' WHERE `ID` = 9934284;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cutlass, The Unforgiving.' WHERE `ID` = 9934285;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cutlass, The Unforgiving.' WHERE `ID` = 9934286;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cutlass, The Unforgiving.' WHERE `ID` = 9934287;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cutlass, The Unforgiving.' WHERE `ID` = 9934288;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Cutlass, The Unforgiving.' WHERE `ID` = 9934289;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Amber Fox.' WHERE `ID` = 9934291;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Twilight Fox.' WHERE `ID` = 9934292;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Woodland Fox.' WHERE `ID` = 9934294;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Personal Skyship.' WHERE `ID` = 9934305;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Personal Skyship.' WHERE `ID` = 9934306;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Personal Skyship.' WHERE `ID` = 9934307;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Personal Skyship.' WHERE `ID` = 9934308;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Personal Skyship.' WHERE `ID` = 9934309;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Subdued Bat Loa.' WHERE `ID` = 9934310;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Subdued Bat Loa.' WHERE `ID` = 9934311;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Subdued Bat Loa.' WHERE `ID` = 9934312;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Subdued Bat Loa.' WHERE `ID` = 9934313;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Subdued Bat Loa.' WHERE `ID` = 9934314;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses the Icebone Reaver.' WHERE `ID` = 9934325;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Celeste.' WHERE `ID` = 9934326;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Celeste.' WHERE `ID` = 9934327;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Celeste.' WHERE `ID` = 9934328;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Celeste.' WHERE `ID` = 9934329;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Magesty.' WHERE `ID` = 9934330;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Magesty.' WHERE `ID` = 9934331;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Magesty.' WHERE `ID` = 9934332;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Magesty.' WHERE `ID` = 9934333;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses Magesty.' WHERE `ID` = 9934334;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Saprophyte Amalgam' WHERE `ID` = 9934335;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses this mount.' WHERE `ID` = 9934336;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Soaring Spelltome.' WHERE `ID` = 9934337;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Soaring Spelltome.' WHERE `ID` = 9934338;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Soaring Spelltome.' WHERE `ID` = 9934339;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Soaring Spelltome.' WHERE `ID` = 9934340;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Red Slyvern.' WHERE `ID` = 13977835;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Liberated Slyvern.' WHERE `ID` = 13977836;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Spider.' WHERE `ID` = 13977837;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Spider.' WHERE `ID` = 13977838;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Vicious War Spider.' WHERE `ID` = 13977839;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Bloodfang Widow.' WHERE `ID` = 13977840;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Dark Moose Bull.' WHERE `ID` = 13977841;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Brown Moose Bull.' WHERE `ID` = 13977842;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Black Moose Bull.' WHERE `ID` = 13977843;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Pale Slyvern.' WHERE `ID` = 13977844;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Gold Slyvern.' WHERE `ID` = 13977845;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Red Wind Eagle.' WHERE `ID` = 13977846;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Dark Wind Eagle.' WHERE `ID` = 13977847;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Soaring Spelltome.' WHERE `ID` = 13977848;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Lu-Wu, The Tiger of Fortune.' WHERE `ID` = 13977854;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses your Bi-An, The Tiger of Discipline.' WHERE `ID` = 13977855;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Pinto.' WHERE `ID` = 13977868;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Unpainted Mechanostrider.' WHERE `ID` = 13977869;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable White Ram.' WHERE `ID` = 13977870;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Striped Frostsaber.' WHERE `ID` = 13977871;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Gray Elekk.' WHERE `ID` = 13977872;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Emerald Raptor.' WHERE `ID` = 13977873;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Timber Wolf.' WHERE `ID` = 13977874;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Blue Hawkstrider.' WHERE `ID` = 13977875;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Brown Kodo.' WHERE `ID` = 13977876;
UPDATE `coa_client_spell_description` SET `Description` = 'Summons and dismisses a rideable Blue Skeletal Horse.' WHERE `ID` = 13977877;
-- End By leewheel
