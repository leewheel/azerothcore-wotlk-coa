-- By leewheel 20261226
-- Worldserver MCP 小助手：指令权限行与 module_string 多语言文案（占位符统一使用 {}）
-- ID 1001..1025 只增不改，全部使用 INSERT IGNORE 保证幂等。

INSERT IGNORE INTO `command` (`name`, `security`, `help`) VALUES
('小助手', 0, '用法：.小助手 <问题描述，80字以内>（例如：.小助手 任务XXX不能完成，任务物品不掉落）；查询进度：.小助手 进度 <编号>');

INSERT IGNORE INTO `module_string` (`module`, `id`, `string`) VALUES
('worldserver_mcp', 1001, 'Usage: .xiaozhushou <describe the problem within 80 Chinese characters>, or press Shift to link a quest/item. To check progress: .xiaozhushou 进度 <number>.'),
('worldserver_mcp', 1002, 'Feedback received! Your ticket number is #{}. The assistant has recorded your position, nearby objects and related quest info. Thank you for helping improve the game!'),
('worldserver_mcp', 1003, 'You just submitted the same report, so it has been merged into ticket #{}. Its progress will be updated together.'),
('worldserver_mcp', 1004, 'You are submitting feedback too quickly. Please try again later (at most 10 new tickets per 10 minutes). You can check existing tickets with .小助手 进度 <number>.'),
('worldserver_mcp', 1005, 'Your ticket #{} is currently [{}]. Latest update: {}'),
('worldserver_mcp', 1006, 'Ticket #{} was not found, or it does not belong to your character.'),
('worldserver_mcp', 1007, 'Ticket #{} is marked for safe handling after the related player logs out. You can check it anytime with .小助手 进度 <number>.'),
('worldserver_mcp', 1008, 'Your ticket #{} has an update: {}. Thank you for your feedback!'),
('worldserver_mcp', 1009, 'The assistant feature is currently disabled. Please try again later.'),
('worldserver_mcp', 1010, 'Pending'),
('worldserver_mcp', 1011, 'Assigned to assistant'),
('worldserver_mcp', 1012, 'Investigating'),
('worldserver_mcp', 1013, 'Waiting for related player to log out'),
('worldserver_mcp', 1014, 'Ready for offline repair'),
('worldserver_mcp', 1015, 'Applying safe online fix'),
('worldserver_mcp', 1016, 'Applying offline character fix'),
('worldserver_mcp', 1017, 'Fix prepared, awaiting server maintenance'),
('worldserver_mcp', 1018, 'Fix ready, awaiting deployment'),
('worldserver_mcp', 1019, 'Resolved'),
('worldserver_mcp', 1020, 'Recorded'),
('worldserver_mcp', 1021, 'Merged into a related ticket'),
('worldserver_mcp', 1022, 'Checked (not reproducible or intended behavior)'),
('worldserver_mcp', 1023, 'Player logged back in, offline action paused'),
('worldserver_mcp', 1024, 'Escalated to server administrator'),
('worldserver_mcp', 1025, 'Reopened');

INSERT IGNORE INTO `module_string_locale` (`module`, `id`, `locale`, `string`) VALUES
('worldserver_mcp', 1001, 'zhCN', '用法：输入 .小助手 加一句话描述问题（80字以内，支持 Shift 点出任务/物品链接）。例如：.小助手 任务XXX不能完成，任务物品不掉落。查进度输入 .小助手 进度 编号。'),
('worldserver_mcp', 1001, 'zhTW', '用法：輸入 .小助手 加一句話描述問題（80字以內，支援 Shift 點出任務/物品連結）。查進度輸入 .小助手 進度 編號。'),
('worldserver_mcp', 1001, 'koKR', '사용법: .小助手 <80자 이내 문제 설명> (Shift로 퀘스트/아이템 링크 첨부 가능). 진행 상황 확인: .小助手 进度 <번호>'),
('worldserver_mcp', 1001, 'frFR', 'Utilisation : .小助手 <décrivez le problème en 80 caractères maximum> (lien quête/objet avec Maj possible). Progression : .小助手 进度 <numéro>.'),
('worldserver_mcp', 1001, 'deDE', 'Nutzung: .小助手 <Problem in bis zu 80 Zeichen beschreiben> (Quest-/Gegenstandslink mit Umschalt möglich). Fortschritt: .小助手 进度 <Nummer>.'),
('worldserver_mcp', 1001, 'esES', 'Uso: .小助手 <describe el problema en un máximo de 80 caracteres> (enlace de misión/objeto con Mayús). Progreso: .小助手 进度 <número>.'),
('worldserver_mcp', 1001, 'esMX', 'Uso: .小助手 <describe el problema en máximo 80 caracteres> (enlace de misión/objeto con Shift). Progreso: .小助手 进度 <número>.'),
('worldserver_mcp', 1001, 'ruRU', 'Использование: .小助手 <опишите проблему до 80 символов> (можно ссылку на задание/предмет через Shift). Прогресс: .小助手 进度 <номер>.');

INSERT IGNORE INTO `module_string_locale` (`module`, `id`, `locale`, `string`) VALUES
('worldserver_mcp', 1002, 'zhCN', '已收到你的反馈，编号 #{}。小助手已记录你当前的位置、周边物件和相关任务信息，感谢你的帮助！'),
('worldserver_mcp', 1002, 'zhTW', '已收到你的回報，編號 #{}。小助手已記錄你目前的位置、周邊物件和相關任務資訊，感謝你的協助！'),
('worldserver_mcp', 1002, 'koKR', '피드백이 접수되었습니다. 티켓 번호는 #{}입니다. 현재 위치, 주변 오브젝트 및 관련 퀘스트 정보가 기록되었습니다. 감사합니다!'),
('worldserver_mcp', 1002, 'frFR', 'Commentaire bien reçu ! Votre numéro de ticket est le #{}. Votre position, les objets proches et les infos de quête ont été enregistrés. Merci !'),
('worldserver_mcp', 1002, 'deDE', 'Feedback erhalten! Deine Ticketnummer ist #{}. Position, nahe Objekte und Quest-Infos wurden gespeichert. Vielen Dank!'),
('worldserver_mcp', 1002, 'esES', '¡Comentario recibido! Tu número de ticket es #{}. Hemos guardado tu posición, objetos cercanos y datos de misión. ¡Gracias!'),
('worldserver_mcp', 1002, 'esMX', '¡Comentario recibido! Tu número de ticket es #{}. Se guardó tu posición, objetos cercanos y datos de misión. ¡Gracias!'),
('worldserver_mcp', 1002, 'ruRU', 'Сообщение получено! Номер вашей заявки #{}. Мы сохранили вашу позицию, объекты рядом и данные задания. Спасибо!');

INSERT IGNORE INTO `module_string_locale` (`module`, `id`, `locale`, `string`) VALUES
('worldserver_mcp', 1003, 'zhCN', '你刚刚提交过相同的内容，已合并到工单 #{}，处理进度会自动同步。'),
('worldserver_mcp', 1003, 'zhTW', '你剛剛提交過相同的內容，已合併到工單 #{}，處理進度會自動同步。'),
('worldserver_mcp', 1003, 'koKR', '방금 동일한 내용을 제출하여 티켓 #{}에 병합되었습니다. 진행 상황도 함께 갱신됩니다.'),
('worldserver_mcp', 1003, 'frFR', 'Vous venez de signaler la même chose : votre signalement a été fusionné avec le ticket #{}.'),
('worldserver_mcp', 1003, 'deDE', 'Du hast dasselbe eben gemeldet. Es wurde mit Ticket #{} zusammengeführt.'),
('worldserver_mcp', 1003, 'esES', 'Acabas de enviar lo mismo; se ha fusionado con el ticket #{}.'),
('worldserver_mcp', 1003, 'esMX', 'Acabas de enviar lo mismo; se unió al ticket #{}.'),
('worldserver_mcp', 1003, 'ruRU', 'Вы только что отправили то же самое: сообщение объединено с заявкой #{}.'),
('worldserver_mcp', 1004, 'zhCN', '你提交反馈太频繁了，请稍后再试（10分钟内最多提交10个新问题）。已有问题可输入 .小助手 进度 编号 查询。'),
('worldserver_mcp', 1004, 'zhTW', '你提交回報太頻繁了，請稍後再試（10分鐘內最多提交10個新問題）。'),
('worldserver_mcp', 1004, 'koKR', '피드백 제출이 너무 잦습니다. 잠시 후 다시 시도해 주세요 (10분당 최대 10건).'),
('worldserver_mcp', 1004, 'frFR', 'Vous envoyez trop de signalements. Réessayez plus tard (10 nouveaux tickets maximum par tranche de 10 minutes).'),
('worldserver_mcp', 1004, 'deDE', 'Du sendest zu viele Meldungen. Bitte später erneut versuchen (max. 10 neue Tickets pro 10 Minuten).'),
('worldserver_mcp', 1004, 'esES', 'Estás enviando demasiados comentarios. Inténtalo más tarde (máximo 10 tickets nuevos cada 10 minutos).'),
('worldserver_mcp', 1004, 'esMX', 'Estás enviando demasiados reportes. Intenta más tarde (máximo 10 tickets nuevos cada 10 minutos).'),
('worldserver_mcp', 1004, 'ruRU', 'Слишком много сообщений. Попробуйте позже (не более 10 новых заявок за 10 минут).');

INSERT IGNORE INTO `module_string_locale` (`module`, `id`, `locale`, `string`) VALUES
('worldserver_mcp', 1005, 'zhCN', '你名下的工单 #{} 当前状态：[{}]。最近进展：{}'),
('worldserver_mcp', 1005, 'zhTW', '你名下的工單 #{} 目前狀態：[{}]。最新進展：{}'),
('worldserver_mcp', 1005, 'koKR', '내 티켓 #{} 현재 상태: [{}]. 최근 진행: {}'),
('worldserver_mcp', 1005, 'frFR', 'Votre ticket #{} est actuellement [{}]. Dernière mise à jour : {}'),
('worldserver_mcp', 1005, 'deDE', 'Dein Ticket #{} ist derzeit [{}]. Letzter Stand: {}'),
('worldserver_mcp', 1005, 'esES', 'Tu ticket #{} está en estado [{}]. Última novedad: {}'),
('worldserver_mcp', 1005, 'esMX', 'Tu ticket #{} está en estado [{}]. Novedad más reciente: {}'),
('worldserver_mcp', 1005, 'ruRU', 'Ваша заявка #{} сейчас [{}]. Последнее обновление: {}');

INSERT IGNORE INTO `module_string_locale` (`module`, `id`, `locale`, `string`) VALUES
('worldserver_mcp', 1006, 'zhCN', '未找到编号 #{} 的工单，或该工单不属于你的角色。'),
('worldserver_mcp', 1006, 'zhTW', '找不到編號 #{} 的工單，或該工單不屬於你的角色。'),
('worldserver_mcp', 1006, 'koKR', '번호 #{}인 티켓을 찾을 수 없거나 해당 캐릭터의 티켓이 아닙니다.'),
('worldserver_mcp', 1006, 'frFR', 'Ticket #{} introuvable, ou il ne vous appartient pas.'),
('worldserver_mcp', 1006, 'deDE', 'Ticket #{} nicht gefunden oder gehört nicht zu deinem Charakter.'),
('worldserver_mcp', 1006, 'esES', 'No se encontró el ticket #{} o no pertenece a tu personaje.'),
('worldserver_mcp', 1006, 'esMX', 'No se encontró el ticket #{} o no es de tu personaje.'),
('worldserver_mcp', 1006, 'ruRU', 'Заявка #{} не найдена или принадлежит не вашему персонажу.'),
('worldserver_mcp', 1007, 'zhCN', '工单 #{} 已标记为等你退出游戏后安全处理，请放心。你可以随时输入 .小助手 进度 编号 查询。'),
('worldserver_mcp', 1007, 'zhTW', '工單 #{} 已標記為等你退出遊戲後安全處理。你可以隨時輸入 .小助手 進度 編號 查詢。'),
('worldserver_mcp', 1007, 'koKR', '티켓 #{}은(는) 플레이어가 게임에서 나간 후 안전하게 처리되도록 표시되었습니다.'),
('worldserver_mcp', 1007, 'frFR', 'Le ticket #{} sera traité en toute sécurité une fois le joueur connecté déconnecté.'),
('worldserver_mcp', 1007, 'deDE', 'Ticket #{} wird sicher bearbeitet, sobald der betreffende Spieler sich ausloggt.'),
('worldserver_mcp', 1007, 'esES', 'El ticket #{} se tratará de forma segura cuando el jugador salga del juego.'),
('worldserver_mcp', 1007, 'esMX', 'El ticket #{} se atenderá de forma segura cuando el jugador salga del juego.'),
('worldserver_mcp', 1007, 'ruRU', 'Заявка #{} будет безопасно обработана после выхода игрока из игры.');

INSERT IGNORE INTO `module_string_locale` (`module`, `id`, `locale`, `string`) VALUES
('worldserver_mcp', 1008, 'zhCN', '你反馈的 #{} 已有处理结果：{}。感谢你的反馈！'),
('worldserver_mcp', 1008, 'zhTW', '你回報的 #{} 已有處理結果：{}。感謝你的回報！'),
('worldserver_mcp', 1008, 'koKR', '피드백 #{}에 대한 결과가 나왔습니다: {}. 소중한 의견 감사합니다!'),
('worldserver_mcp', 1008, 'frFR', 'Votre signalement #{} a reçu une réponse : {}. Merci !'),
('worldserver_mcp', 1008, 'deDE', 'Deine Meldung #{} hat eine Rückmeldung: {}. Danke für dein Feedback!'),
('worldserver_mcp', 1008, 'esES', 'Tu aviso #{} tiene una respuesta: {}. ¡Gracias por tu ayuda!'),
('worldserver_mcp', 1008, 'esMX', 'Tu reporte #{} tiene una respuesta: {}. ¡Gracias por tu ayuda!'),
('worldserver_mcp', 1008, 'ruRU', 'По вашей заявке #{} есть результат: {}. Спасибо за обратную связь!');

INSERT IGNORE INTO `module_string_locale` (`module`, `id`, `locale`, `string`) VALUES
('worldserver_mcp', 1009, 'zhCN', '小助手功能当前未开启，请稍后再试。'),
('worldserver_mcp', 1009, 'zhTW', '小助手功能目前未開啟，請稍後再試。'),
('worldserver_mcp', 1009, 'koKR', '도우미 기능이 현재 비활성화되어 있습니다. 잠시 후 다시 시도해 주세요.'),
('worldserver_mcp', 1009, 'frFR', 'L’assistant est actuellement désactivé. Veuillez réessayer plus tard.'),
('worldserver_mcp', 1009, 'deDE', 'Der Assistent ist derzeit deaktiviert. Bitte später erneut versuchen.'),
('worldserver_mcp', 1009, 'esES', 'El asistente está desactivado ahora mismo. Inténtalo más tarde.'),
('worldserver_mcp', 1009, 'esMX', 'El asistente está deshabilitado por ahora. Intenta más tarde.'),
('worldserver_mcp', 1009, 'ruRU', 'Функция помощника сейчас отключена. Попробуйте позже.');

INSERT IGNORE INTO `module_string_locale` (`module`, `id`, `locale`, `string`) VALUES
('worldserver_mcp', 1010, 'zhCN', '待小助手认领'), ('worldserver_mcp', 1010, 'zhTW', '待小助手認領'), ('worldserver_mcp', 1010, 'koKR', '대기 중'), ('worldserver_mcp', 1010, 'frFR', 'En attente'), ('worldserver_mcp', 1010, 'deDE', 'Ausstehend'), ('worldserver_mcp', 1010, 'esES', 'Pendiente'), ('worldserver_mcp', 1010, 'esMX', 'Pendiente'), ('worldserver_mcp', 1010, 'ruRU', 'Ожидает'),
('worldserver_mcp', 1011, 'zhCN', '小助手已接手'), ('worldserver_mcp', 1011, 'zhTW', '小助手已接手'), ('worldserver_mcp', 1011, 'koKR', '접수됨'), ('worldserver_mcp', 1011, 'frFR', 'Pris en charge'), ('worldserver_mcp', 1011, 'deDE', 'Übernommen'), ('worldserver_mcp', 1011, 'esES', 'Asignado'), ('worldserver_mcp', 1011, 'esMX', 'Asignado'), ('worldserver_mcp', 1011, 'ruRU', 'Принято'),
('worldserver_mcp', 1012, 'zhCN', '正在排查原因'), ('worldserver_mcp', 1012, 'zhTW', '正在排查原因'), ('worldserver_mcp', 1012, 'koKR', '원인 조사 중'), ('worldserver_mcp', 1012, 'frFR', 'En cours d’analyse'), ('worldserver_mcp', 1012, 'deDE', 'Wird untersucht'), ('worldserver_mcp', 1012, 'esES', 'Investigando'), ('worldserver_mcp', 1012, 'esMX', 'Investigando'), ('worldserver_mcp', 1012, 'ruRU', 'Расследуется'),
('worldserver_mcp', 1013, 'zhCN', '已记录方案，等玩家退出游戏后处理'), ('worldserver_mcp', 1013, 'zhTW', '已記錄方案，等玩家退出遊戲後處理'), ('worldserver_mcp', 1013, 'koKR', '접속 종료 후 처리 대기'), ('worldserver_mcp', 1013, 'frFR', 'En attente de la déconnexion du joueur'), ('worldserver_mcp', 1013, 'deDE', 'Wartet auf Logout des Spielers'), ('worldserver_mcp', 1013, 'esES', 'Esperando a que el jugador salga'), ('worldserver_mcp', 1013, 'esMX', 'Esperando que el jugador salga'), ('worldserver_mcp', 1013, 'ruRU', 'Ожидает выхода игрока'),
('worldserver_mcp', 1014, 'zhCN', '相关玩家已离线，等待安全修复执行'), ('worldserver_mcp', 1014, 'zhTW', '相關玩家已離線，等待安全修復執行'), ('worldserver_mcp', 1014, 'koKR', '오프라인 수리 준비 완료'), ('worldserver_mcp', 1014, 'frFR', 'Prêt pour la réparation hors ligne'), ('worldserver_mcp', 1014, 'deDE', 'Bereit für Offline-Reparatur'), ('worldserver_mcp', 1014, 'esES', 'Listo para reparación sin conexión'), ('worldserver_mcp', 1014, 'esMX', 'Listo para reparación sin conexión'), ('worldserver_mcp', 1014, 'ruRU', 'Готово к офлайн-ремонту'),
('worldserver_mcp', 1015, 'zhCN', '正在安全热修'), ('worldserver_mcp', 1015, 'zhTW', '正在安全熱修'), ('worldserver_mcp', 1015, 'koKR', '온라인 수정 적용 중'), ('worldserver_mcp', 1015, 'frFR', 'Application du correctif à chaud'), ('worldserver_mcp', 1015, 'deDE', 'Online-Korrektur läuft'), ('worldserver_mcp', 1015, 'esES', 'Aplicando corrección en vivo'), ('worldserver_mcp', 1015, 'esMX', 'Aplicando corrección en vivo'), ('worldserver_mcp', 1015, 'ruRU', 'Применяется исправление онлайн'),
('worldserver_mcp', 1016, 'zhCN', '正在离线修复角色数据'), ('worldserver_mcp', 1016, 'zhTW', '正在離線修復角色資料'), ('worldserver_mcp', 1016, 'koKR', '오프라인 캐릭터 데이터 수정 중'), ('worldserver_mcp', 1016, 'frFR', 'Réparation des données hors ligne'), ('worldserver_mcp', 1016, 'deDE', 'Offline-Datenreparatur läuft'), ('worldserver_mcp', 1016, 'esES', 'Reparando datos sin conexión'), ('worldserver_mcp', 1016, 'esMX', 'Reparando datos sin conexión'), ('worldserver_mcp', 1016, 'ruRU', 'Идёт офлайн-исправление данных'),
('worldserver_mcp', 1017, 'zhCN', '已备好修复，等待停服更新生效'), ('worldserver_mcp', 1017, 'zhTW', '已備好修復，等待停服更新生效'), ('worldserver_mcp', 1017, 'koKR', '서버 점검 업데이트 대기 중'), ('worldserver_mcp', 1017, 'frFR', 'Correctif prêt, en attente de maintenance'), ('worldserver_mcp', 1017, 'deDE', 'Korrektur bereit, wartet auf Wartung'), ('worldserver_mcp', 1017, 'esES', 'Corrección lista, esperando mantenimiento'), ('worldserver_mcp', 1017, 'esMX', 'Corrección lista, esperando mantenimiento'), ('worldserver_mcp', 1017, 'ruRU', 'Исправление готово, ожидается техобслуживание'),
('worldserver_mcp', 1018, 'zhCN', '修复已完成，等待版本上线'), ('worldserver_mcp', 1018, 'zhTW', '修復已完成，等待版本上線'), ('worldserver_mcp', 1018, 'koKR', '배포 대기 중'), ('worldserver_mcp', 1018, 'frFR', 'Correctif prêt, en attente de déploiement'), ('worldserver_mcp', 1018, 'deDE', 'Korrektur fertig, wartet auf Veröffentlichung'), ('worldserver_mcp', 1018, 'esES', 'Corrección lista, esperando despliegue'), ('worldserver_mcp', 1018, 'esMX', 'Corrección lista, esperando publicación'), ('worldserver_mcp', 1018, 'ruRU', 'Исправление готово к выпуску'),
('worldserver_mcp', 1019, 'zhCN', '已解决'), ('worldserver_mcp', 1019, 'zhTW', '已解決'), ('worldserver_mcp', 1019, 'koKR', '해결됨'), ('worldserver_mcp', 1019, 'frFR', 'Résolu'), ('worldserver_mcp', 1019, 'deDE', 'Gelöst'), ('worldserver_mcp', 1019, 'esES', 'Resuelto'), ('worldserver_mcp', 1019, 'esMX', 'Resuelto'), ('worldserver_mcp', 1019, 'ruRU', 'Решено'),
('worldserver_mcp', 1020, 'zhCN', '已收录记录'), ('worldserver_mcp', 1020, 'zhTW', '已收錄記錄'), ('worldserver_mcp', 1020, 'koKR', '기록됨'), ('worldserver_mcp', 1020, 'frFR', 'Enregistré'), ('worldserver_mcp', 1020, 'deDE', 'Erfasst'), ('worldserver_mcp', 1020, 'esES', 'Registrado'), ('worldserver_mcp', 1020, 'esMX', 'Registrado'), ('worldserver_mcp', 1020, 'ruRU', 'Зарегистрировано'),
('worldserver_mcp', 1021, 'zhCN', '已合并到同类工单'), ('worldserver_mcp', 1021, 'zhTW', '已合併到同類工單'), ('worldserver_mcp', 1021, 'koKR', '유사 티켓에 병합됨'), ('worldserver_mcp', 1021, 'frFR', 'Fusionné avec un ticket similaire'), ('worldserver_mcp', 1021, 'deDE', 'Mit ähnlichem Ticket zusammengeführt'), ('worldserver_mcp', 1021, 'esES', 'Fusionado con un ticket similar'), ('worldserver_mcp', 1021, 'esMX', 'Unido a un ticket similar'), ('worldserver_mcp', 1021, 'ruRU', 'Объединено с похожей заявкой'),
('worldserver_mcp', 1022, 'zhCN', '已核查（无法复现或属正常机制）'), ('worldserver_mcp', 1022, 'zhTW', '已核查（無法重現或屬正常機制）'), ('worldserver_mcp', 1022, 'koKR', '확인됨 (재현 불가 또는 정상 동작)'), ('worldserver_mcp', 1022, 'frFR', 'Vérifié (non reproduit ou normal)'), ('worldserver_mcp', 1022, 'deDE', 'Geprüft (nicht reproduzierbar oder beabsichtigt)'), ('worldserver_mcp', 1022, 'esES', 'Revisado (no reproducible o previsto)'), ('worldserver_mcp', 1022, 'esMX', 'Revisado (no reproducible o previsto)'), ('worldserver_mcp', 1022, 'ruRU', 'Проверено (не воспроизводится или так задумано)'),
('worldserver_mcp', 1023, 'zhCN', '玩家重新上线，暂停离线操作'), ('worldserver_mcp', 1023, 'zhTW', '玩家重新上線，暫停離線操作'), ('worldserver_mcp', 1023, 'koKR', '플레이어 재접속으로 오프라인 작업 일시정지'), ('worldserver_mcp', 1023, 'frFR', 'Joueur reconnecté, opération hors ligne suspendue'), ('worldserver_mcp', 1023, 'deDE', 'Spieler wieder online, Offline-Aktion pausiert'), ('worldserver_mcp', 1023, 'esES', 'Jugador reconectado, acción sin conexión pausada'), ('worldserver_mcp', 1023, 'esMX', 'Jugador reconectado, acción sin conexión en pausa'), ('worldserver_mcp', 1023, 'ruRU', 'Игрок вернулся в игру, офлайн-действие приостановлено'),
('worldserver_mcp', 1024, 'zhCN', '已转交管理员人工核查'), ('worldserver_mcp', 1024, 'zhTW', '已轉交管理員人工核查'), ('worldserver_mcp', 1024, 'koKR', '관리자에게 이관됨'), ('worldserver_mcp', 1024, 'frFR', 'Transmis à l’administrateur'), ('worldserver_mcp', 1024, 'deDE', 'An den Administrator weitergegeben'), ('worldserver_mcp', 1024, 'esES', 'Enviado al administrador'), ('worldserver_mcp', 1024, 'esMX', 'Enviado al administrador'), ('worldserver_mcp', 1024, 'ruRU', 'Передано администратору'),
('worldserver_mcp', 1025, 'zhCN', '已重新打开排查'), ('worldserver_mcp', 1025, 'zhTW', '已重新打開排查'), ('worldserver_mcp', 1025, 'koKR', '다시 조사 중'), ('worldserver_mcp', 1025, 'frFR', 'Rouvert pour analyse'), ('worldserver_mcp', 1025, 'deDE', 'Wieder geöffnet'), ('worldserver_mcp', 1025, 'esES', 'Reabierto'), ('worldserver_mcp', 1025, 'esMX', 'Reabierto'), ('worldserver_mcp', 1025, 'ruRU', 'Возобновлено');

-- End By leewheel
