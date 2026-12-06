-- mod-coa-mythic-plus: 分期开放新增的四条玩家可见字符串（上游 #15022）
-- 枚举 id 89-92。英文进 module_string、译文进 module_string_locale，8 语言齐全，id 只增不改。
-- 89 不带占位符、90 带一个 {}（由 MaxKeystoneLevel 填充），两者拼接成完整句子，
-- 因此每条语言的 90 都必须含且只含一个 {}。
-- By leewheel 2026年12月6日

DELETE FROM `module_string` WHERE `module` = 'mod-coa-mythic-plus' AND `id` IN (89, 90, 91, 92);
DELETE FROM `module_string_locale` WHERE `module` = 'mod-coa-mythic-plus' AND `id` IN (89, 90, 91, 92);

INSERT INTO `module_string` (`module`, `id`, `string`) VALUES
('mod-coa-mythic-plus', 89, 'Keystones only go up to level'),
('mod-coa-mythic-plus', 90, '{} for now. Edrim Skysong can lower your keystone.'),
('mod-coa-mythic-plus', 91, 'Mythic+: your keystone stays at level {}, the highest level for now.'),
('mod-coa-mythic-plus', 92, 'Mythic+: you finished in time, but the current release stage lowers your keystone to level {}.');

INSERT INTO `module_string_locale` (`module`, `id`, `locale`, `string`) VALUES
('mod-coa-mythic-plus', 89, 'koKR', '신화+ 키스톤은 현재 최대'),
('mod-coa-mythic-plus', 90, 'koKR', '{}단계까지만 열려 있습니다. 에드림 스카이송이 키스톤 단계를 낮춰 줄 수 있습니다.'),
('mod-coa-mythic-plus', 91, 'koKR', '신화+: 키스톤이 {}단계로 유지됩니다. 현재 열린 최고 단계입니다.'),
('mod-coa-mythic-plus', 92, 'koKR', '신화+: 제한 시간 안에 완료했지만 현재 공개 단계에 따라 키스톤이 {}단계로 낮아집니다.'),
('mod-coa-mythic-plus', 89, 'frFR', 'Les pierres de voûte ne montent que jusqu''au niveau'),
('mod-coa-mythic-plus', 90, 'frFR', '{} pour le moment. Edrim Skysong peut abaisser votre pierre de voûte.'),
('mod-coa-mythic-plus', 91, 'frFR', 'Mythique + : votre pierre de voûte reste au niveau {}, le plus haut niveau pour le moment.'),
('mod-coa-mythic-plus', 92, 'frFR', 'Mythique + : vous avez fini à temps, mais la phase de sortie actuelle abaisse votre pierre de voûte au niveau {}.'),
('mod-coa-mythic-plus', 89, 'deDE', 'Schlüsselsteine gehen derzeit nur bis Stufe'),
('mod-coa-mythic-plus', 90, 'deDE', '{} derzeit. Edrim Skysong kann deinen Schlüsselstein herunterstufen.'),
('mod-coa-mythic-plus', 91, 'deDE', 'Mythisch+: Dein Schlüsselstein bleibt auf Stufe {}, der derzeit höchsten Stufe.'),
('mod-coa-mythic-plus', 92, 'deDE', 'Mythisch+: Du warst rechtzeitig fertig, aber die aktuelle Veröffentlichungsphase senkt deinen Schlüsselstein auf Stufe {}.'),
('mod-coa-mythic-plus', 89, 'zhCN', '钥石目前最高只到'),
('mod-coa-mythic-plus', 90, 'zhCN', '{} 层。可以找艾德林·天空之歌把你的钥石降层。'),
('mod-coa-mythic-plus', 91, 'zhCN', '大秘境：你的钥石保持 {} 层，这是当前开放的最高层数。'),
('mod-coa-mythic-plus', 92, 'zhCN', '大秘境：你在时限内完成了，但当前开放阶段会把你的钥石降到 {} 层。'),
('mod-coa-mythic-plus', 89, 'zhTW', '鑰石目前最高只到'),
('mod-coa-mythic-plus', 90, 'zhTW', '{} 層。可以找艾德林·天空之歌把你的鑰石降層。'),
('mod-coa-mythic-plus', 91, 'zhTW', '大秘境：你的鑰石保持 {} 層，這是目前開放的最高層數。'),
('mod-coa-mythic-plus', 92, 'zhTW', '大秘境：你在時限內完成了，但目前開放階段會把你的鑰石降到 {} 層。'),
('mod-coa-mythic-plus', 89, 'esES', 'Las piedras angulares solo llegan al nivel'),
('mod-coa-mythic-plus', 90, 'esES', '{} por ahora. Edrim Skysong puede bajar el nivel de tu piedra angular.'),
('mod-coa-mythic-plus', 91, 'esES', 'Mítica+: tu piedra angular se queda en el nivel {}, el nivel más alto por ahora.'),
('mod-coa-mythic-plus', 92, 'esES', 'Mítica+: terminasteis a tiempo, pero la fase de lanzamiento actual baja tu piedra angular al nivel {}.'),
('mod-coa-mythic-plus', 89, 'esMX', 'Las piedras angulares solo llegan al nivel'),
('mod-coa-mythic-plus', 90, 'esMX', '{} por ahora. Edrim Skysong puede bajar el nivel de tu piedra angular.'),
('mod-coa-mythic-plus', 91, 'esMX', 'Mítica+: tu piedra angular se queda en el nivel {}, el nivel más alto por ahora.'),
('mod-coa-mythic-plus', 92, 'esMX', 'Mítica+: terminaste a tiempo, pero la fase de lanzamiento actual baja tu piedra angular al nivel {}.'),
('mod-coa-mythic-plus', 89, 'ruRU', 'Ключи-камни пока поднимаются только до уровня'),
('mod-coa-mythic-plus', 90, 'ruRU', '{} на данный момент. Эдрим Скайсонг может понизить ваш ключ-камень.'),
('mod-coa-mythic-plus', 91, 'ruRU', 'Мифик+: ваш ключ-камень остаётся на уровне {}, это максимальный уровень на данный момент.'),
('mod-coa-mythic-plus', 92, 'ruRU', 'Мифик+: вы успели вовремя, но текущий этап выпуска понижает ваш ключ-камень до уровня {}.');
