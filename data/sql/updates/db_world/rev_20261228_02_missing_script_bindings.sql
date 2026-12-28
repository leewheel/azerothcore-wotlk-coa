-- By leewheel 20261228
-- 补漏：12.27 基础大包遗漏的 8 个正式法术脚本绑定修复 SQL 合并补入（均为幂等 DELETE+INSERT 语义），
-- 并修正大包 artifact_forge_seed 把 900001.ScriptName 覆盖为空串导致 AscArtifactObjectScript 失去数据库绑定的问题。
-- End By leewheel

-- ==== Source: rev_20261214_01_worldforged_dead_procs.sql ====
-- Worldforged items whose procs never fired. Their proc auras carry Spell.dbc ProcFlags 0 and had no spell_proc row,
-- so the core never registered them. Every rank (base and tiers 1-3) gets a row; the flags follow each tooltip.

-- Ancient Dark Iron Mace (Sulfuron Fortitude): Fire damage to melee attackers.
DELETE FROM `spell_proc` WHERE `SpellId` IN (304045, 313054, 317054, 321054);
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`,
    `SpellFamilyMask2`, `ProcFlags`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`,
    `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(304045, 0, 0, 0, 0, 0, 40, 1, 0, 0, 0, 0, 0, 100, 0, 0),
(313054, 0, 0, 0, 0, 0, 40, 1, 0, 0, 0, 0, 0, 100, 0, 0),
(317054, 0, 0, 0, 0, 0, 40, 1, 0, 0, 0, 0, 0, 100, 0, 0),
(321054, 0, 0, 0, 0, 0, 40, 1, 0, 0, 0, 0, 0, 100, 0, 0);

-- Emberheart Talisman (Draconic Surge): direct damage abilities and spells add Fire damage.
DELETE FROM `spell_proc` WHERE `SpellId` IN (304072, 313105, 317105, 321105);
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`,
    `SpellFamilyMask2`, `ProcFlags`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`,
    `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(304072, 0, 0, 0, 0, 0, 69904, 1, 2, 0, 0, 0, 0, 100, 0, 0),
(313105, 0, 0, 0, 0, 0, 69904, 1, 2, 0, 0, 0, 0, 100, 0, 0),
(317105, 0, 0, 0, 0, 0, 69904, 1, 2, 0, 0, 0, 0, 100, 0, 0),
(321105, 0, 0, 0, 0, 0, 69904, 1, 2, 0, 0, 0, 0, 100, 0, 0);

-- Poison Unguent Extract: abilities add Nature damage while the coating lasts (both item lines).
DELETE FROM `spell_proc` WHERE `SpellId` IN (303082, 312626, 316626, 320626, 312911, 316911, 320911);
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`,
    `SpellFamilyMask2`, `ProcFlags`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`,
    `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(303082, 0, 0, 0, 0, 0, 69904, 1, 2, 0, 0, 0, 0, 100, 0, 0),
(312626, 0, 0, 0, 0, 0, 69904, 1, 2, 0, 0, 0, 0, 100, 0, 0),
(316626, 0, 0, 0, 0, 0, 69904, 1, 2, 0, 0, 0, 0, 100, 0, 0),
(320626, 0, 0, 0, 0, 0, 69904, 1, 2, 0, 0, 0, 0, 100, 0, 0),
(312911, 0, 0, 0, 0, 0, 69904, 1, 2, 0, 0, 0, 0, 100, 0, 0),
(316911, 0, 0, 0, 0, 0, 69904, 1, 2, 0, 0, 0, 0, 100, 0, 0),
(320911, 0, 0, 0, 0, 0, 69904, 1, 2, 0, 0, 0, 0, 100, 0, 0);

-- Oozling Thoughtcore (Conductive Slime): the next direct spells add Nature damage; charges come from Spell.dbc.
DELETE FROM `spell_proc` WHERE `SpellId` IN (304089, 313138, 317138, 321138);
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`,
    `SpellFamilyMask2`, `ProcFlags`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`,
    `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(304089, 0, 0, 0, 0, 0, 69632, 1, 2, 0, 0, 0, 0, 100, 0, 0),
(313138, 0, 0, 0, 0, 0, 69632, 1, 2, 0, 0, 0, 0, 100, 0, 0),
(317138, 0, 0, 0, 0, 0, 69632, 1, 2, 0, 0, 0, 0, 100, 0, 0),
(321138, 0, 0, 0, 0, 0, 69632, 1, 2, 0, 0, 0, 0, 100, 0, 0);

-- Idol of the Broodmother: while empowered, melee attacks poison the target.
DELETE FROM `spell_proc` WHERE `SpellId` IN (304097, 313157, 317157, 321157);
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`,
    `SpellFamilyMask2`, `ProcFlags`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`,
    `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(304097, 0, 0, 0, 0, 0, 20, 1, 2, 0, 0, 0, 0, 100, 0, 0),
(313157, 0, 0, 0, 0, 0, 20, 1, 2, 0, 0, 0, 0, 100, 0, 0),
(317157, 0, 0, 0, 0, 0, 20, 1, 2, 0, 0, 0, 0, 100, 0, 0),
(321157, 0, 0, 0, 0, 0, 20, 1, 2, 0, 0, 0, 0, 100, 0, 0);

-- Zamael's Corrupted Twilight (Zamael's Corruption): auto attacks deal extra Fire damage while it lasts.
DELETE FROM `spell_proc` WHERE `SpellId` IN (201076, 312325, 316325, 320325);
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`,
    `SpellFamilyMask2`, `ProcFlags`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`,
    `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(201076, 0, 0, 0, 0, 0, 68, 0, 2, 0, 0, 0, 0, 100, 0, 0),
(312325, 0, 0, 0, 0, 0, 68, 0, 2, 0, 0, 0, 0, 100, 0, 0),
(316325, 0, 0, 0, 0, 0, 68, 0, 2, 0, 0, 0, 0, 100, 0, 0),
(320325, 0, 0, 0, 0, 0, 68, 0, 2, 0, 0, 0, 0, 100, 0, 0);

-- Stonewalker's Totem (Stonerender): the next melee swings add Nature damage; charges come from Spell.dbc.
DELETE FROM `spell_proc` WHERE `SpellId` IN (202035, 312539, 316539, 320539);
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`,
    `SpellFamilyMask2`, `ProcFlags`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`,
    `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(202035, 0, 0, 0, 0, 0, 20, 1, 2, 0, 0, 0, 0, 100, 0, 0),
(312539, 0, 0, 0, 0, 0, 20, 1, 2, 0, 0, 0, 0, 100, 0, 0),
(316539, 0, 0, 0, 0, 0, 20, 1, 2, 0, 0, 0, 0, 100, 0, 0),
(320539, 0, 0, 0, 0, 0, 20, 1, 2, 0, 0, 0, 0, 100, 0, 0);

-- Steam Pressure Totem: Flame Shock (family flag 0x10000000) or Lava Burst (0x1000) consumes a Water Shield orb.
DELETE FROM `spell_proc` WHERE `SpellId` IN (955231, 313786, 317786, 321786);
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`,
    `SpellFamilyMask2`, `ProcFlags`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`,
    `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(955231, 0, 11, 268435456, 4096, 0, 65536, 1, 2, 0, 0, 0, 0, 100, 0, 0),
(313786, 0, 11, 268435456, 4096, 0, 65536, 1, 2, 0, 0, 0, 0, 100, 0, 0),
(317786, 0, 11, 268435456, 4096, 0, 65536, 1, 2, 0, 0, 0, 0, 100, 0, 0),
(321786, 0, 11, 268435456, 4096, 0, 65536, 1, 2, 0, 0, 0, 0, 100, 0, 0);
DELETE FROM `spell_script_names` WHERE `ScriptName` = 'aura_worldforged_steam_pressure'
    AND `spell_id` IN (955231, 313786, 317786, 321786);
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(955231, 'aura_worldforged_steam_pressure'),
(313786, 'aura_worldforged_steam_pressure'),
(317786, 'aura_worldforged_steam_pressure'),
(321786, 'aura_worldforged_steam_pressure');

-- Infernal Fang: the code turns its Ascension aura 354 into a proc aura. Melee and ranged auto attacks, 0.5 PPM and a
-- 25 s cooldown from the tier tooltips; the base tooltip gives no rate, so it takes the tiers'.
DELETE FROM `spell_proc` WHERE `SpellId` IN (201106, 312368, 316368, 320368);
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`,
    `SpellFamilyMask2`, `ProcFlags`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`,
    `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(201106, 0, 0, 0, 0, 0, 68, 0, 2, 0, 0, 0, 0.5, 0, 25000, 0),
(312368, 0, 0, 0, 0, 0, 68, 0, 2, 0, 0, 0, 0.5, 0, 25000, 0),
(316368, 0, 0, 0, 0, 0, 68, 0, 2, 0, 0, 0, 0.5, 0, 25000, 0),
(320368, 0, 0, 0, 0, 0, 68, 0, 2, 0, 0, 0, 0.5, 0, 25000, 0);

-- Molten Fang: "every 10th attack" needs a counter, so Fiery Attack becomes an equip aura (the code makes it
-- permanent) that counts landed melee and ranged auto attacks and fires on every 10th.
UPDATE `item_template` SET `spelltrigger_1` = 1
    WHERE `spellid_1` IN (313810, 317810, 321810, 985810) AND `spelltrigger_1` = 2;
UPDATE `item_template` SET `spelltrigger_2` = 1
    WHERE `spellid_2` IN (313810, 317810, 321810, 985810) AND `spelltrigger_2` = 2;
UPDATE `item_template` SET `spelltrigger_3` = 1
    WHERE `spellid_3` IN (313810, 317810, 321810, 985810) AND `spelltrigger_3` = 2;
UPDATE `item_template` SET `spelltrigger_4` = 1
    WHERE `spellid_4` IN (313810, 317810, 321810, 985810) AND `spelltrigger_4` = 2;
UPDATE `item_template` SET `spelltrigger_5` = 1
    WHERE `spellid_5` IN (313810, 317810, 321810, 985810) AND `spelltrigger_5` = 2;
DELETE FROM `spell_proc` WHERE `SpellId` IN (313810, 317810, 321810, 985810);
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`,
    `SpellFamilyMask2`, `ProcFlags`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`,
    `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(313810, 0, 0, 0, 0, 0, 68, 0, 2, 0, 0, 0, 0, 100, 0, 0),
(317810, 0, 0, 0, 0, 0, 68, 0, 2, 0, 0, 0, 0, 100, 0, 0),
(321810, 0, 0, 0, 0, 0, 68, 0, 2, 0, 0, 0, 0, 100, 0, 0),
(985810, 0, 0, 0, 0, 0, 68, 0, 2, 0, 0, 0, 0, 100, 0, 0);
DELETE FROM `spell_script_names` WHERE `ScriptName` = 'aura_worldforged_molten_fang_counter'
    AND `spell_id` IN (313810, 317810, 321810, 985810);
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(313810, 'aura_worldforged_molten_fang_counter'),
(317810, 'aura_worldforged_molten_fang_counter'),
(321810, 'aura_worldforged_molten_fang_counter'),
(985810, 'aura_worldforged_molten_fang_counter');

-- Spirited Shard: the 1 PPM hit applied a proc aura without a trigger; it now grants the Spirit buff directly.
DELETE FROM `spell_script_names` WHERE `ScriptName` = 'spell_worldforged_grant_next_spell'
    AND `spell_id` IN (901954, 313878, 317878, 321878);
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(901954, 'spell_worldforged_grant_next_spell'),
(313878, 'spell_worldforged_grant_next_spell'),
(317878, 'spell_worldforged_grant_next_spell'),
(321878, 'spell_worldforged_grant_next_spell');

-- Heart of the Warpwood: the use applies a dummy aura to nearby enemies; it now casts Warpwood Spores on each.
DELETE FROM `spell_script_names` WHERE `ScriptName` = 'spell_worldforged_grant_next_spell'
    AND `spell_id` IN (355092, 313572, 317572, 321572);
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(355092, 'spell_worldforged_grant_next_spell'),
(313572, 'spell_worldforged_grant_next_spell'),
(317572, 'spell_worldforged_grant_next_spell'),
(321572, 'spell_worldforged_grant_next_spell');

-- Niby's Training Collar: the dummy now keeps the collar's spell power buff on the wearer's demon.
DELETE FROM `spell_script_names` WHERE `ScriptName` = 'aura_worldforged_niby_training_collar'
    AND `spell_id` IN (202070, 312599, 316599, 320599);
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(202070, 'aura_worldforged_niby_training_collar'),
(312599, 'aura_worldforged_niby_training_collar'),
(316599, 'aura_worldforged_niby_training_collar'),
(320599, 'aura_worldforged_niby_training_collar');

-- Blaze Runners: fall damage grants Blaze Running (985806); its ticks deal the worn rank's Fire damage.
DELETE FROM `spell_script_names` WHERE `ScriptName` = 'aura_worldforged_blaze_running' AND `spell_id` = 985806;
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(985806, 'aura_worldforged_blaze_running');

-- ==== Source: rev_20261214_13440_owlbeast_talon_random_buff.sql ====
-- Owlbeast Talon procced but gave no buff: its randomizers (202151 and tiers 312762, 316762, 320762) use Ascension
-- effect 184, which the core leaves as EffectNULL. The script casts one of the five tooltip buffs at random.
DELETE FROM `spell_script_names` WHERE `ScriptName` = 'spell_worldforged_owlbeast_talon_random'
  AND `spell_id` IN (202151, 312762, 316762, 320762);
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(202151, 'spell_worldforged_owlbeast_talon_random'),
(312762, 'spell_worldforged_owlbeast_talon_random'),
(316762, 'spell_worldforged_owlbeast_talon_random'),
(320762, 'spell_worldforged_owlbeast_talon_random');

-- The tooltip reads a 10% chance; the base dummy's Spell.dbc ProcChance is 12.
DELETE FROM `spell_proc` WHERE `SpellId` = 202152;
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`,
  `SpellFamilyMask2`, `ProcFlags`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`,
  `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(202152, 0, 0, 0, 0, 0, 69904, 1, 2, 0, 0, 0, 0, 10, 0, 0);

-- ==== Source: rev_20261215_553_coa_barbarian_ancestral_whirl_weapon_damage.sql ====
-- Ancestral Whirl 804756 (tooltip: "dealing Physical Damage") hit for its flat 15 points and ignored the Honored
-- Ancestor's weapon; live combat logs of August 2026 show about one weapon swing more than that per target (#15082).
DELETE FROM `spell_script_names` WHERE `spell_id` = 804756 AND `ScriptName` = 'spell_ascension_barbarian_ancestral_whirl';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES (804756, 'spell_ascension_barbarian_ancestral_whirl');

-- ==== Source: rev_20261215_01_ranger_waterskin_ap_and_script.sql ====
START TRANSACTION;
DELETE FROM `spell_bonus_data` WHERE `entry` IN (
    800269, 501748, 501749, 501750, 501751, 501752, 501753, 501754, 501755, 501756
);
INSERT INTO `spell_bonus_data` (`entry`, `direct_bonus`, `dot_bonus`, `ap_bonus`, `ap_dot_bonus`, `comments`) VALUES
(800269, 0, 0, 1, 0, 'Ranger: Crude Waterskin - heal, "$AP*1" (#2100, #14729)'),
(501748, 0, 0, 1, 0, 'Ranger: Rough Waterskin - heal, "$AP*1" (#2100, #14729)'),
(501749, 0, 0, 1, 0, 'Ranger: Doublestitched Waterskin - heal, "$AP*1" (#2100, #14729)'),
(501750, 0, 0, 1, 0, 'Ranger: Hardened Waterskin - heal, "$AP*1" (#2100, #14729)'),
(501751, 0, 0, 1, 0, 'Ranger: Refined Waterskin - heal, "$AP*1" (#2100, #14729)'),
(501752, 0, 0, 1, 0, 'Ranger: Expert Waterskin - heal, "$AP*1" (#2100, #14729)'),
(501753, 0, 0, 1, 0, 'Ranger: Superior Waterskin - heal, "$AP*1" (#2100, #14729)'),
(501754, 0, 0, 1, 0, 'Ranger: Masterwork Waterskin - heal, "$AP*1" (#2100, #14729)'),
(501755, 0, 0, 1, 0, 'Ranger: Waterskin rank 9 - heal, "$AP*1" (#2100, #14729)'),
(501756, 0, 0, 1, 0, 'Ranger: Waterskin rank 10 - heal, "$AP*1" (#2100, #14729)');

DELETE FROM `spell_script_names` WHERE `spell_id` IN (
    800269, 501748, 501749, 501750, 501751, 501752, 501753, 501754, 501755, 501756
) AND `ScriptName` = 'spell_ascension_ranger_waterskin';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(800269, 'spell_ascension_ranger_waterskin'),
(501748, 'spell_ascension_ranger_waterskin'),
(501749, 'spell_ascension_ranger_waterskin'),
(501750, 'spell_ascension_ranger_waterskin'),
(501751, 'spell_ascension_ranger_waterskin'),
(501752, 'spell_ascension_ranger_waterskin'),
(501753, 'spell_ascension_ranger_waterskin'),
(501754, 'spell_ascension_ranger_waterskin'),
(501755, 'spell_ascension_ranger_waterskin'),
(501756, 'spell_ascension_ranger_waterskin');
COMMIT;

-- ==== Source: rev_20261215_02_runemaster_phase_out_dungeon_combat.sql ====
-- Phase Out 500671 also drops the Runemaster out of combat inside a dungeon (#15818)
DELETE FROM `spell_script_names`
WHERE `spell_id` = 500671 AND `ScriptName` = 'spell_ascension_runemaster_phase_out_dungeon_combat';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(500671, 'spell_ascension_runemaster_phase_out_dungeon_combat');

-- ==== Source: z_rev_20261221_00_runemaster_etching_cast_amount.sql ====
-- Etching of the Leylines/Magi (and Greater) keep their cast-time amount through save and load
DELETE FROM `spell_script_names` WHERE `spell_id` IN (561236, 561242, 560295, 561243) AND `ScriptName` = 'spell_ascension_runemaster_etching_cast_amount';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(561236, 'spell_ascension_runemaster_etching_cast_amount'),
(561242, 'spell_ascension_runemaster_etching_cast_amount'),
(560295, 'spell_ascension_runemaster_etching_cast_amount'),
(561243, 'spell_ascension_runemaster_etching_cast_amount');

-- ==== Source: rev_20261215_03_runemaster_engravings_as_weapon_enchants.sql ====
-- Every weapon engraving proc rolls only on its own weapon's hits; a spell from no hand draws one of two engravings
-- (#15349). Water's proc aura 653216 now follows the engraved weapon like Air 653225 and Earth 653221.
DELETE FROM `spell_linked_spell` WHERE `spell_trigger` = 653214 AND `spell_effect` = 653216 AND `type` = 2;

DELETE FROM `spell_script_names` WHERE `spell_id` = 653214
    AND `ScriptName` = 'aura_ascension_runemaster_engraving_per_weapon';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(653214, 'aura_ascension_runemaster_engraving_per_weapon');

DELETE FROM `spell_script_names` WHERE `spell_id` = 653266 AND `ScriptName` = 'aura_ascension_runemaster_ice_engraving';
DELETE FROM `spell_script_names` WHERE `spell_id` IN (653216, 653221, 653266, 653267)
    AND `ScriptName` = 'aura_ascension_runemaster_engraving_hand';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(653216, 'aura_ascension_runemaster_engraving_hand'),
(653221, 'aura_ascension_runemaster_engraving_hand'),
(653266, 'aura_ascension_runemaster_engraving_hand'),
(653267, 'aura_ascension_runemaster_engraving_hand');

-- ==== Source: rev_1797721975612362386.sql ====
DELETE FROM `spell_script_names` WHERE `spell_id` = 804849 AND `ScriptName` = 'aura_ascension_bloodmage_blood_shards';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(804849, 'aura_ascension_bloodmage_blood_shards');

DELETE FROM `spell_proc` WHERE `SpellId` = 804849;
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`, `ProcFlags`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`, `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(804849, 32, 0, 0, 0, 0, 262144, 1, 2, 3, 0, 0, 0, 100, 0, 0);

-- ==== Fix 900001 ScriptName overwritten to empty string by base artifact_forge_seed.sql ====
INSERT INTO `gameobject_template` (`entry`, `type`, `displayId`, `name`, `size`, `AIName`, `ScriptName`, `VerifiedBuild`)
SELECT 900001, 2, 9301, '神器之魂', 1, '', 'AscArtifactObjectScript', 12340
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gameobject_template` WHERE `entry` = 900001);
UPDATE `gameobject_template` SET `ScriptName` = 'AscArtifactObjectScript' WHERE `entry` = 900001 AND (`ScriptName` IS NULL OR `ScriptName` <> 'AscArtifactObjectScript');
