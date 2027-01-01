-- By leewheel 20270101 bug_349 P2-2 任务文本 zhCN 补录（131 条，6 条原文全空跳过）
-- 译文按玩家第二期 MD 字段映射：Title<-LogTitle Details<-QuestDescription Objectives<-LogDescription CompletedText<-QuestCompletionLog ObjectiveText1-4 同名
-- 幂等：仅当 quest_template_locale 无 zhCN 行时插入，不覆盖任何已有译文（含发布库/玩家库漂移场景）
USE `acore_world`;
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 1340, 'zhCN', '钓鱼钓心', '你瞧瞧他……在那儿一坐就是几个钟头，瞪着水面，好像水欠他钱似的。一条鱼也不咬钩。\\n\\n我又累又饿，他那倔脾气还不肯承认鱼就是不咬他的钩。\\n\\n你要是能露一手给他瞧瞧就好了？给我带几片新鲜的洛克狂鱼柳回来，我保准不亏待你。', '从洛克莫丹的洛克狂鱼身上收集 6 片狂鱼柳，然后把它带给卡拉·深掘。', '回洛克莫丹找卡拉·深掘。', '已收集的狂鱼柳', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=1340 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 11522, 'zhCN', NULL, '[PH]不管出于什么原因，（待定），\\n\\n你要收集 5 根锐棘草根。$b$b这种东西只在沙塔斯东北方一处偏僻的地方才有——就在你翻上通往地狱火半岛的高坡时。', NULL, '返回。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=11522 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 17010, 'zhCN', '沉没的宝藏', '这尊神像是个鱼人的理想化造型，牙齿和眼睛都特别大。希望它对什么人能值点钱。$B$B要说谁会对另一个文明的古物感兴趣，那肯定是铁炉堡的探险者协会了。也许他们知道答案。', '把雕纹鱼人神像带给铁炉堡的探险者协会。', '把雕纹鱼人神像带给铁炉堡的探险者协会。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=17010 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 18077, 'zhCN', '悬赏：瓦沙克王', '英雄，那头被称为瓦沙克王的巨型魔暴龙，凭一身蛮力称霸着安戈洛环形山。这头可怕的猛兽痛击所有挡它路的家伙，连其他魔暴龙都要听它的凶蛮号令。勇敢的勇士，我恳请你前去猎杀这头祸害。', '杀死瓦沙克王', '回到悬赏板前。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=18077 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 51042, 'zhCN', '与焰冠为友', '你走近时，焰冠目不转睛地盯着你。它虽然警惕，却对你的到来显得颇有兴致，似乎在期待着什么。你注意到它的目光一直望向这里以南，朝着鳄鱼出没的那条河。带些鲜嫩的鳄鱼肉来，说不定就能让它对你亲热起来？\\n\\n给焰冠带去一些鲜嫩鳄鱼肉帮帮它，你也许就能赢得一个火热的小朋友！', '给焰冠带去 5 块鲜嫩鳄鱼肉，赢得它的信任！', '回湿地找焰冠！', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=51042 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 51043, 'zhCN', '如何驯服一条龙', '焰冠帮你把鳄鱼肉烤得恰到好处，正是龙族喜欢的那种焦香。烤完之后，它把目光转向了东方。你说不清是什么吸引了它的注意，但它眼中的神情再清楚不过。\\n\\n它想让你去帮帮其他的龙。\\n\\n外面还有更多幼龙，孤独而警惕。如果你把这份烤鳄鱼肉带给它们，或许它们也会信任你。\\n\\n你有种预感：赢得它们的信任，也许会带来更多东西。说不定，龙也有朋友。', '喂食 5 条幼龙烤鳄鱼肉，与它们结为朋友。', '回湿地找焰冠！', '已结为朋友的幼龙', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=51043 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85001, 'zhCN', '再添一缕亡魂', '纠缠我可不是明智之举。你是傲慢，还是无知……抑或两者皆有？\\n\\n我是渐逝之光的侍祭，守护着被遗忘的亡者。我们在悲怆与沉默中守着家园仅存的一切。你不是瑟莱德索尔的孩子，无论是我还是那些灵魂，都不欢迎你的到来。\\n\\n可你依然闯了进来，全然不顾我们的怒火。既然你执意要踏入这片圣地，就必须体会我们所承受的悲伤。我不愿在你身上浪费时间——去遗迹深处找大祭司吧。唯有她能决定，像你这样莽撞的流浪者，是否配得上帮助这些迷失者。', '与大祭司谈一谈', '与瑟莱德索尔遗迹中的大祭司艾瑞希尔·哀歌交谈。', '前往瑟莱德索尔之心，找到大祭司', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85001 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85002, 'zhCN', '亡者的解脱', '面前的尸体冰冷，鲜血浸透。\\n\\n你想辨认她的身份，却在她的颈间发现一枚坠饰，上面刻着「永远的挚友——安德里尔与艾尔丹娜」。\\n\\n也许你能找到名字中的其中一人，告知她挚友惨死的噩耗。', '找到项链的主人，把挚友的死讯告诉她。', '把艾尔丹娜的项链交给侍祭安德里尔。', '把项链交还给侍祭安德里尔', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85002 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85003, 'zhCN', '虔信者的职责', '尽管你的到来出乎意料，但我从未拒绝过任何一个想要照拂我们同胞的灵魂。他们理应得到我们所能给予的一切……甚至更多。\\n\\n我们的祭司人手寥寥，好在这些年陆续有幸存者回来致哀，人数稍有增长。其他人散落在瑟莱德索尔各处，各自以自己的方式与悲伤抗争。如果可以，请你去看望他们，尽力施以援手……也许，我们能一同为这些可怜的灵魂带来些许安宁。\\n\\n不过我得承认……这样的事，还从未有人做到过。', '协助瑟莱德索尔遗迹中的各位渐逝之光守护者。', '回去找大祭司艾瑞希尔·哀歌', '协助侍祭西安德莉丝', '协助看墓人达莱尼安', '协助看墓人瑟拉德林', '协助女祭司伊尔琳', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85003 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85004, 'zhCN', '清明之心', '啊，那边那位！对，你看起来长着腿，完美。\\n别再傻站着对我眨眼了，我昨天就需要一名跑腿的信使。\\n\\n这是一瓶清明药剂。菲拉莉亚祭司正在尝试一种与灵魂沟通的新仪式，要是她不能尽快拿到，她多半会晕倒在地，漂亮的小脑壳磕在墓碑上。\\n\\n所以！赶紧把这个送去给她，能跑多快跑多快。不许观光，不许跟鬼魂搭讪，看在艾露恩的份上，千万别喝下去。那种头疼你可撑不过去。', '趁药剂尚未失效，把清明药剂送到瑟莱德索尔遗迹中的女祭司菲拉莉亚手上。', '把清明药剂交给女祭司菲拉莉亚', '赶在药剂失效前送到', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85004 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85005, 'zhCN', '失落的知识', '啊，是大祭司派你来的？新面孔，真让人高兴。\\n\\n<瑟拉德林对你微微一笑，但目光很快又飘回了废墟。>\\n\\n客套就不多说了，我正缺一双帮忙的手。瓦砾之间散落着圣物与纪念品——是往昔的碎片，也是我们族人的碎片。艾瑞希尔希望把它们找回来，而我会让她的心愿达成。\\n\\n你挖出来的每一样东西都要小心对待。对她而言，过去的每一件遗物都是神圣的。', '收回散落在瑟莱德索尔遗迹各处的圣物。', '把圣物交还给看墓人瑟拉德林', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85005 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85006, 'zhCN', '供给信众', '……哎呀，一位新来的人……！\\n\\n你也看到了……我们还活着，而我们这些活人……很不幸，也是有需求的。这不是借口……只是我一心挂念着那些灵魂……连最简单的琐事都荒废了。\\n\\n我……我不是有意要麻烦你，真的……这些事本该我自己料理，可是……我实在迈不开腿。不是现在。也不是这副样子……', '从瑟莱德索尔遗迹周围的野生动物身上收集各种补给。', '回去找侍祭西安德莉丝', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85006 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85007, 'zhCN', '失踪的看墓人', '<你发现一张皱巴巴的字条，匆匆塞在一本日志里。>\\n\\n瑟拉德林：\\n\\n我……我知道你叫我别去，可我再也无法充耳不闻了。那些低语……树林……它们在尖叫，出事了。我能感觉到，在胸口里，在骨头里……\\n\\n我必须亲眼去看。我……我会小心的，我保证。一有危险我就跑。我只是……不能袖手旁观。\\n\\n如果我迟迟没有音讯……请你……不要自责。我……我只是必须去试一试……\\n\\n<这里可能发生了可怕的事。也许你该趁一切还来得及的时候查个明白……>', '调查附近区域，寻找失踪的看墓人。', '与看墓人达莱尼安谈一谈。', '找到看墓人行踪的线索', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85007 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85008, 'zhCN', '困于黑暗', '我的伤口火烧火燎，我……我几乎动弹不得。\\n\\n<他哀求地看着你，声音颤抖。>\\n\\n求你……我需要你帮我离开这里。我做不到……我一个人走不出去。我会跟着你走，我发誓不会拖累你太多……我只是……我太虚弱了，既无力面对它们，也跑不动。\\n\\n我……我从没想来过这里。我根本就不该来……可是我……我放不下那些灵魂。求你……带我出去吧。', '护送看墓人达莱尼安安全返回瑟莱德索尔遗迹。', '向大祭司艾瑞希尔·哀歌复命', '护送达莱尼安安全离开洞穴', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85008 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85010, 'zhCN', '不幸的结局', '这些灵魂紧攥着自己的悲怆，任由情绪吞没自己。只要他们的死还含冤未雪，他们就无法安息。至少，大祭司是这么教导我的。我不过是一名侍祭……正如艾尔丹娜曾经那样。\\n\\n如果她曾试图安抚一个拒绝她仪式的灵魂，又因我们的到来而动怒，那么它可能仍被怒火所缚——会向活人挥爪，或把其他灵魂也拖入混乱。\\n\\n教义姑且不论，总得有人做点什么。你看起来比我强得多。你可愿意找到这个灵魂，让它安息？', '在瑟莱德索尔遗迹中找到狂怒的灵魂，让它安息。', '回去找侍祭安德里尔', '消灭狂怒的灵魂', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85010 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85011, 'zhCN', '致女神的祷言', '如果你想帮助我们，就必须明白瑟莱德索尔曾经是什么——我们又失去了什么。\\n\\n我们，渐逝之光的祭司们，曾是这座城的智慧与指引。我们选择反抗艾萨拉女王和她的恶魔……而为此，我们的朋友、家人，还有我发誓要守护的无辜者，都遭受了可怕的命运。那些在大分裂中为对抗艾萨拉而陨落的人，抱憾而终，爱侣失散，幻梦成空……而这一切，源于我的抉择。\\n\\n我每天都在向艾露恩祈祷，为他们的灵魂，求指引，求光明。也许你也该这样做。', '前往瑟莱德索尔的各处月亮井，与每一位守井者一同 /祈祷。', '回去找大祭司艾瑞希尔·哀歌', '与守井者卡兰妮亚一同祈祷', '与守井者德尔瓦娜一同祈祷', '与守井者奈瑞尔一同祈祷', NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85011 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85012, 'zhCN', '缅怀逝者', '大分裂之后……瑟莱德索尔沦为废墟。这里……就是我们挚爱家园仅存的一切。日复一日，我们辛勤劳作，想找回失去的一切，不只是为了我们自己，更是为了那些被困于此、生非生死非死的同胞。他们比我们任何人都更需要一个可以归去的家……\\n\\n我们挖出了几座雕像，那是我已经开始遗忘的老朋友的面容。我……我不原谅自己，哪怕只是一瞬，我竟让对他们的记忆溜走。\\n\\n我绝不会再让他们的容颜蒙尘。带上这块抛光布……好好擦拭他们。也许借着这份追忆，你能体会到这些灵魂背负的悲伤……还有我因遗忘而承受的重量。', '使用抛光布清洁瑟莱德索尔遗迹中的各座雕像。', '回去找大祭司艾瑞希尔·哀歌', '擦拭勇士之像', '擦拭贵族之像', '擦拭游侠之像', '擦拭哨兵之像', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85012 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85013, 'zhCN', '搅扰灵魂者', '朋友，有件事你或许愿意知道：达莱尼安的伤已经痊愈了。被萨特掳走——那些受诅咒的同胞——是我最不愿任何人遭受的折磨，更别提一位亲密的伙伴。\\n\\n萨特在瑟莱德索尔边缘徘徊，我一直忍着……可如今他们竟钻进我们的圣地，亵渎这片废墟，折磨本已饱受苦难的灵魂与幸存者。这件事，我绝不容忍。\\n\\n去见见那位看墓人吧。养伤期间，他掌握了肃清林中这些怪物所急需的消息。', '与瑟莱德索尔遗迹中的看墓人达莱尼安谈一谈。', '与看墓人达莱尼安谈一谈', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85013 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85014, 'zhCN', '危在眉睫', '我必须承认……虽然伤口已经痊愈，我的皮肤上却还残留着他们爪子的触感。那种触碰挥之不去，每当我闭上眼睛，就看见他们又在等着我。他们把我吓破了胆，搅得我不得安宁，神志恍惚……我夜里一入睡就会在惊恐中惊醒。\\n\\n而这还只是我个人的遭遇。那些灵魂——被他们邪恶的妖法进一步折磨的可怜魂灵……一想到这种事还会重演，我就无法忍受。\\n\\n我……我自己不敢面对他们，但你……你比我强大得多。如果你能把他们击退，哪怕只是稍稍逼退，我们大家都能松一口气。', '驱逐雷加什营地中的萨特。', '回去找看墓人达莱尼安', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85014 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85015, 'zhCN', '恶魔窃贼', '被囚的那些日子……我从佐萨尔的爪牙口中套出了不少内情。\\n\\n他们趁夜深人静潜入瑟莱德索尔，偷走祭品和圣物——那些我们长久以来用来安抚灵魂、平息他们怒火与悲伤的东西。\\n\\n他们以激怒我们逝去的亲人为乐，挑拨我们的族人与我们反目……只等着有朝一日，这些灵魂被怒火吞没、迷失自我，然后……然后他们就能……不，我不敢往下想。\\n\\n求你……把失物夺回来，趁更多已被悲伤压垮的魂灵尚未遭殃。', '从雷加什营地夺回被窃的祭品。', '回去找看墓人达莱尼安', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85015 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85016, 'zhCN', '从萨特到圣所', '我留你的时间大概太久了……哦，可我怎么感谢你都不够！\\n\\n快回大祭司那儿去，把你的功绩——你的英勇讲给她听！我会大声传颂你的美名，哪怕是最黯淡的灵魂也能听见！\\n\\n哦……谢谢你，真心地，谢谢你！', '向瑟莱德索尔遗迹中的大祭司复命。', '向大祭司艾瑞希尔·哀歌复命', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85016 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85017, 'zhCN', '神庙中的暗影', '如今你已了解我们的处境，也明白了历史与追忆的分量……但并非每座城都像瑟莱德索尔这样幸运，有幸存者回来重拾失落的家园。\\n\\n我的神庙至今仍未收复，其余的神庙已被形形色色的生物占据。我本想亲自荡涤它们，可我实在无法再离开瑟莱德索尔。上一次离开……回来时只剩断壁残垣。你尽管叫我懦夫，但我无法再面对那样的满目疮痍。\\n\\n抱歉，我的朋友，我……我需要独处片刻。请去找看墓人瑟拉德林，他会告诉你更多。', '与瑟莱德索尔遗迹中的看墓人瑟拉德林谈一谈。', '与看墓人瑟拉德林谈一谈', '找到看墓人瑟拉德林。', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85017 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85018, 'zhCN', '清除爬行者', '艾瑞希尔总是忘了，正因为有我们在，瑟莱德索尔才成了异类，而非常态。\\n\\n虽说大祭司本人肯定巴不得亲手痛击海神，可我承认……我很高兴她派的是你。当然，这绝不是说我对你有什么恶意。\\n\\n话虽如此，如果你能清掉一些阿科兰的信徒——别去招惹那头海巨人本人——或许能减轻一点艾瑞希尔心中的愧疚。\\n\\n她救不了全世界……也救不了每一个她遇见的灵魂和每一处废墟。我只是希望能让她明白这一点。', '将阿科兰的信徒从阿科兰神庙中清除。', '回去找看墓人瑟拉德林', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85018 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85019, 'zhCN', '信仰的废墟', '神庙要么被人遗弃，要么被不友善的邻居占据，看着它沦落到这般田地，我心中的匠人只觉刺痛。\\n\\n唉，我的朋友……要是你能亲眼见见艾露恩神庙鼎盛时的模样就好了。流光溢彩，彩旗招展，还有世上最美丽的女子……\\n\\n虽然过去几千年我们挖开了瑟莱德索尔的大半，但离修复神庙还差得远。它半浸在水中的样子让我忧心，我怕它的汉白玉墙正遭受着侵蚀。\\n\\n拿上这把藤壶刮刀，右键点击它，把神庙墙上坚硬的藤壶刮下来。', '清除附着在阿科兰神庙墙上的硬化藤壶。', '回去找看墓人瑟拉德林', '已清除藤壶', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85019 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85020, 'zhCN', '微小的欢欣', '如果可以，请把我们的好消息带回给大祭司。\\n\\n告诉她，神庙免遭了进一步的损毁，藤壶已经清除干净，我们已竭力保住了它残存的美。我相信你的消息会让艾瑞希尔脸上泛起微笑……至少，让我们盼着如此。\\n\\n她肩上的担子已经够重了，片刻的欢欣，是我们唯一能献给她的东西。', '把好消息带给瑟莱德索尔遗迹中的大祭司。', '把好消息带给大祭司艾瑞希尔·哀歌', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85020 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85021, 'zhCN', '依旧不安', '萨特已除，庭院已净……我本以为总能看到些什么——哪怕一点点。灵魂们哪怕有一丝变化的迹象……可依然……什么都没有。永远什么都没有。\\n\\n我们做的一切似乎都无法带给他们安宁。我们只能站在一旁束手无策，眼看每颗心都被绝望灌满。这不是生活……不是安眠……只有悲怆，所有人仍被困在往昔。\\n\\n菲拉莉亚祭司向来与灵魂最为相通……或许——我只能祈盼——若真有什么变化，她能察觉到。\\n\\n求你……去和她谈谈。我必须知道。', '与瑟莱德索尔遗迹中的女祭司菲拉莉亚谈谈，看灵魂们的心性是否有变化。', '与女祭司伊尔琳谈一谈', '与女祭司菲拉莉亚谈一谈', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85021 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85023, 'zhCN', '缺一件法器', '天底下竟有这般莽撞不懂事的家伙——哼！\\n\\n她最好祈祷这法子灵验，不然艾瑞希尔就要降罪于人了——多半是我！\\n\\n不……不行，这太冒险了。菲拉莉亚才刚刚晋升为正式祭司，我不是信不过她……只是这远超她所能承受。\\n\\n一定还有别的办法。与其把菲拉莉亚当作导管来增幅，不如用一件并非活物的东西？这一带曾住着许多伟大的上层精灵法师。如果这类圣物尚存于世，被那些可恶的娜迦在废墟里顺手掳走，我一点都不会意外。', '从娜迦手中夺回一件魔法法器，交给瑟莱德索尔遗迹中的女祭司伊尔琳。', '回去找女祭司伊尔琳', '（可选）与奥术师德莉安娜谈一谈', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85023 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85024, 'zhCN', '帷幕彼端的声音', '好了！但愿这法子真能奏效……但愿我不会成为瑟莱德索尔又一个悲剧的罪魁。\\n\\n<女祭司伊尔琳对你笑了笑，只是那笑容明显黯淡了几分。>', '借助艾尔达拉的魔法法器，帮助女祭司菲拉莉亚与瑟莱德索尔遗迹中的灵魂沟通。', '回去找大祭司艾瑞希尔·哀歌', '把魔法法器交给菲拉莉亚', '协助菲拉莉亚与微光灵魂沟通', NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85024 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85025, 'zhCN', '无法开口的请求', '她不信我。时至今日，历经这一切，她仍死守着她的守望……她的职责……她的悲恸。艾露恩助我，我竟无法因此责怪她。那是我曾最爱她的地方——无论付出何等代价，那颗心都不曾背弃。\\n\\n可正是那颗心在一点点碾碎她……也把亡者锁在了此地。\\n\\n求你了，我恳求你。去和她谈谈。你帮助过我们，为瑟莱德索尔带来了改变，揭开了灵魂们的困境，而我不过掸了掸圣物上的灰。她信任你。告诉她，留下便是将亡者判入囚笼，而放下……才能给他们安宁。若她听不进丈夫的话，或许她会听她的勇士说。', '说服大祭司放下手中的事务，永远离开瑟莱德索尔遗迹。', '与大祭司谈一谈', '说服大祭司离开瑟莱德索尔', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85025 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85026, 'zhCN', '当光消逝', '灵魂们依然无法安息……纵然一切已然发生。\\n\\n尽管我亲眼看着她死去……我向星辰起誓，我仍能感觉到她的灵魂……\\n\\n如果她的灵魂仍被困在此地，我求你……找到她……让她安息。让这一切结束吧……', '让艾瑞希尔·哀歌的灵魂得以安息。', '回去找女祭司伊尔琳', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85026 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85028, 'zhCN', '沉痛的追忆', '我听说你做了什么。她的灵魂仍受折磨，这让我心如刀绞。如果她与其他灵魂被困在无尽的不安轮回里，彼此从坟墓中相互呼唤……她还能得到安宁吗？\\n\\n我无以言表心中之痛。也许如今把她从坟墓中唤回的正是我自己，在不知不觉中再次把他们锁进了这非生非死的状态。轮回……仍在继续。\\n\\n我不敢奢望什么，但已把她仅存的几件遗物收进山上的一只箱子。你离开瑟莱德索尔时，带上它们吧。也许借着它们，艾瑞希尔的灵魂终于能被劝出这座被诅咒的地方……得到她被夺走的安息。', '收取艾瑞希尔在瑟莱德索尔遗迹中的遗物。', '找到艾瑞希尔的遗物', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85028 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85029, 'zhCN', '不祥的发现', '菲拉莉亚与亡者对话了？我几乎已对此不抱希望。$B$B告诉我他们说了什么，$N。尽量原原本本地复述。', '与瑟莱德索尔遗迹中的看墓人瑟拉德林谈一谈，查明那道明光的来源。', '回去找大祭司艾瑞希尔·哀歌', '询问看墓人瑟拉德林', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85029 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 85031, 'zhCN', '苦涩的终局', '我会召集其他人，带上我们仅存的几件遗物。他们是否有力气抛下家园……亲族……回忆……我尚不得而知。\\n\\n但走着瞧吧。到瑟莱德索尔边缘与我们汇合。我们需要在那里停留片刻，道别之后，再启程离开。', '在瑟莱德索尔遗迹边缘与渐逝之光的守护者们会合。', '在瑟莱德索尔之心与女祭司伊尔琳交谈', '与渐逝之光的守护者们会合', '确保守护者们安全离开瑟莱德索尔', NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=85031 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 208183, 'zhCN', '进阶：哈卡之心', '哈卡之心自内而外地燃烧着。尽管夺灵者已被击败，他力量的本核仍留在这颗受诅咒的心脏之中。', '把哈卡之心带到尤亚姆巴岛，交给莫托尔。', NULL, NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=208183 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 254048, 'zhCN', '内线', '嘿嘿，你看着就像那种抡得动、打得坏东西还不哭鼻子的人。\\n\\n离这儿不远有个朋友，叫奎克斯尔。他正找有你这种……多面手本事的人。活儿具体是什么我不知道，只知道报酬不菲，而且他等得快没耐心了。\\n\\n有兴趣？去找他聊聊吧。就说是菲兹尔巴布介绍你来的。他准知道这话什么意思。多半吧。', '与纳兹菲里提湖的奎克斯尔·尼夫特库尔谈谈。', '与纳兹菲里提湖的奎克斯尔·尼夫特库尔交谈。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=254048 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 254049, 'zhCN', '零件与还债', '活儿是这样的。湖对岸有个风险投资公司的营地，你不可能错过。机器吵，架子更大。一个个都是自鸣得意的小扳手匠，早该给他们吃点苦头。\\n\\n所以你过去，敲掉几颗牙，或许再拧松几颗螺栓。总之想方设法让那些机械师罢工就行。\\n\\n哦，对了……要是你碰到一个叫史蒂夫的，也许放他一马。耳朵大、腰不好的小个子。他还算个好人。', '奎克斯尔·尼夫特库尔要你杀掉 5 名风险投资公司机械师。', '与纳兹菲里提湖附近的奎克斯尔·尼夫特库尔交谈。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=254049 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 254050, 'zhCN', '主管故障', '听着，你刚完事的那单活儿？感觉不错吧？接下来来点真正痛快的。\\n\\n风险投资公司营地中央有个人。整天开着伐木机转来转去，俨然这里的主人——呃，某种意义上他确实是。但这不重要！\\n\\n他吆三喝四，克扣工钱，把大伙干成的每件事都记在自己头上。\\n\\n活儿应该很简单。你把那身机甲废了，连带里面的人，我保你报酬丰厚。', '杀死营地中央的监工什科克兹普，然后回去找奎克斯尔·尼夫特库尔。', '与纳兹菲里提湖附近的奎克斯尔·尼夫特库尔交谈。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=254050 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 254052, 'zhCN', '职业风险', '那些毒蝎害虫毫无求生本能，径直爬上赛道，跟晒日光浴似的。而赛车手们呼啸而过的时候，可不会停下来问路。\\n\\n我得找人在再来一次撞车事故之前把最碍事的清掉。吓走也行，碾扁也罢，怎么管用怎么来。就是在外面当心脚下。', '蒂比·菲兹克兰克要你清理附近赛道上的毒蝎障碍物。', '向千针石林幻象赛道的蒂比·菲兹克兰克汇报。', '已驱赶迷失的恐蝎', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=254052 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 254065, 'zhCN', '蚀月之夜', '在这附近当心脚下。这些树林里依然到处是狼人，虽然我看起来不过是又一具尸体，可连我也想四肢齐全。\\n\\n我来这里是为了研究他们。至少比在火烬林里乱翻安全些。这顶帽子帮了大忙。遮住气味，让他们晕头转向，不至于扑上来。\\n\\n实话说，研究阶段已经过去了。我大概摸清了如何压制诅咒。不是治愈，是压制。但缺少资源做进一步尝试。琥珀磨坊把我拒之门外，还嚷嚷着要把我送回坟墓里去。真有礼貌。\\n\\n不过你或许更有运气。我需要三样东西：一个稳定的魔法能源；一件能与诅咒互动的东西；还要有一条经由翡翠梦境传导附魔的途径。最后这个有点棘手，但我记得达拉然的法师们收集过各种奇怪的小玩意，多半有能派上用场的。\\n\\n如果你能把我要的东西弄来，我们或许就能找到驯服这诅咒的办法。', '从琥珀磨坊取得诅咒束缚之杖、奥术增幅水晶和奇异捕梦网，帮助莉莉完成她的装置。', '回去找莉莉。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=254065 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 254066, 'zhCN', '蚀月之夜', '就是它了。一件精巧的织合物：附魔、能源、束缚诅咒的阵纹，还有一点点梦境材料。如果理论成立，它应该能唤醒狼人的神智，至少给他们一个抵抗疯狂的机会。\\n\\n得把它安放在高处，靠近村庄的地方。那栋建筑的上层应该合适。从那里，附魔法术便能浸润整个区域。\\n\\n至于我，我才不去。这顶帽子只在安全距离内管用，而我还想四肢齐全。\\n\\n你只要进去，放下它，让它充能，然后离开。对你这种人来说再简单不过了，对吧？', '把莉莉的装置安装到附近房屋的顶层，然后保护它直到启动。', '回去找莉莉', '莉莉的装置已安置并守护', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=254066 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 254072, 'zhCN', '曾经的美好', '星尘废墟曾是圣地。我初次到访时，它是我见过最美的地方之一。\\n\\n唉，万物终有尽头。北方大地的腐化已渗入水中，本已废弃的神龛也塌成了废墟。连植物都陷入狂怒——它们承受着苦痛，却无法明白缘由，于是对每个靠近的人都挥枝相向。\\n\\n若不尽快遏止，腐化还会蔓延。我们有净化这种腐化的仪式，但神龛一带太过危险。我的教派多为治疗者，而非战士，我们能做的实在有限。\\n\\n我恳求你，让那些苏醒的植物安息吧。它们理应得到解脱，而除掉它们之后，废墟也会变得更安全，或许就安全到我们可以开始仪式了。', '在星尘废墟击败影丛生物', '回玛洛恩花园找塞里乌斯·鹿心。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=254072 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 254073, 'zhCN', '最后的星尘', '恐怕我们还得再劳烦你。\\n\\n虽然眼下踏入废墟已算安全，但我们的仪式只能把腐化引出来，还需要有人守在那里，将我们掘出的东西摧毁。\\n\\n你已证明了自己的力量，若能再匀出些时间，请到废墟中央的月盆处与我们会合，我们将在那里以艾露恩残存的力量举行仪式。\\n\\n消灭涌现出来的东西，别让它毁掉我们的力量，那片土地或许才终于能开始痊愈。', '完成净化星尘废墟的仪式', '回玛洛恩花园找塞里乌斯·鹿心。', '星尘废墟已净化', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=254073 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 254074, 'zhCN', '铁须徽记', '我看得出来你眼里的神色。你不是那种会久留的人。没关系，我不要求你入伙，不过你既然在这儿，要不要接个快活儿？报酬丰厚，带点危险，正对你的路子。\\n\\n实话实说，我们接了个合同，去附近的墓穴找回一件古老的矮人遗物。本来该是进进出出的简单活儿。可下面有什么东西，我的人一个接一个折在里面，说实话，这都快把我的老本赔进去了。我不能继续把优秀的佣兵往黑咕隆咚的地方送，可要是现在撂挑子，传出去就是「这帮人接了活不干完」。\\n\\n那件遗物叫铁须徽记。你把它带回来，我就按整份合同的价钱付你。怎么样？接不接？', '取回铁须徽记', '回黑木营地找克拉兹尔·火花塞', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=254074 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 254075, 'zhCN', '利益冲突', '嘿，上一份合同你干得漂亮。再来一单如何？\\n\\n老规矩。报酬给足，不问缘由。这一单来自米奈希尔港的几位客人，他们要把沼泽路上的苔皮豺狼人清干净。轻松活儿，应该没什么麻烦。\\n\\n问题在于，我们队伍里现在也混着几个苔皮。不多，但够扎眼。让他们去打自己的同族？那可不好受，提一句都可能掀起风波，而不满扩散得比金币还快。\\n\\n我可冒不起这个险。这帮人嘴巴太多，一句错话能变成十句。所以这事这么办：你去处理。悄悄地。人不知鬼不觉地干完活，那些豺狼人便什么都不知道。\\n\\n你拿报酬，我在港口那边赚面子，这儿的人也不会被搅得心浮气躁。成交？', '在湿地杀死苔皮豺狼人', '回黑木营地找克拉兹尔·火花塞', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=254075 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 254076, 'zhCN', '不友善的龙', '龙可不是什么好东西，你瞧，它们老跑到这儿，把火喷得我的公羊满身都是！毛被燎成那样，它们可难受了。\\n\\n趁那些坏龙还没长成真正的祸害，你能给它们上一课吗？', '在湿地杀死红龙幼崽、迷失幼龙和深红幼龙', '回公羊牧场找多林·燃柄', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=254076 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 254077, 'zhCN', '公羊牧场的烦恼', '冒险者！我几只公羊跑丢啦！\\n\\n你瞧，这附近的地方对公羊来说一点也不安全，一想到它们要被沼泽居民打死、被鳄鱼吃掉、或是被豺狼人烤着吃了，我就受不了……\\n\\n我们是农夫，不是战士，求你把我那些公羊安然带回来行吗？', '把走失的公羊带回公羊牧场', '回公羊牧场找多林·燃柄', '已带回走失的棕色公羊', '已带回走失的灰色公羊', '已带回走失的白色乘骑公羊', NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=254077 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 254078, 'zhCN', '高风堡的龙蛋', '假以时日，再凶猛的生物也能学会信任，但必须趁早。\\n\\n翱翔于群峰之上的风蛇骄傲而强壮，可大多野性难驯，无法接受骑手。所以我们如今寄望于尚未破壳的蛋。只要精心养育，它们或许会把部落视作亲族，而非威胁。\\n\\n悬崖上散落着一些巢穴。若你发现完好的蛋，就带到高风堡来。我们会照看它们长大，尽力引导它们。', '为高风堡的布拉穆克·土蹄收集 10 枚风蛇蛋', '回高风堡找布拉穆克·土蹄', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=254078 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 254082, 'zhCN', '独行猎手', '你外出打猎时，能帮我个忙吗？\\n\\n我那位老保镖朋友莱昂内尔跟我一起加入了远征队。他似乎也挺享受这种慢节奏，在附近扎了自己的小营地，带回来的猎物都相当不错。\\n\\n不过一个人那样扎营很危险，而他上次来这儿已是好些日子前的事了，我开始担心了。海梅特总笑话我大惊小怪，说他多半猎得正起劲，可他有该求助时偏不求助的毛病。\\n\\n劳驾去看看他好吗？若他安然无恙，就劝他多来这边转转。', '奈辛瓦里远征队的萨·杰·厄尔加丁爵士要你去查看莱昂内尔的营地。', '调查莱昂内尔的营地', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=254082 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 254083, 'zhCN', '独行猎手', '<仔细搜寻后，你在草丛下发现了几个人形脚印，似乎通向东方。也许莱昂内尔试图回到远征队的营地？>', '寻找莱昂内尔。', '把字条带给萨·杰·厄尔加丁爵士', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=254083 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 254085, 'zhCN', '供给堡垒的肉', '风蛇饿了不会多说什么，但我看得出来。它们动作迟缓，眼神涣散，连风声都仿佛轻了下来。\\n\\n这几天我们的肉快见底了，剩下的大多留给伤患和育幼的母蛇。好在附近的雄鹿不少，鹿肉也耐存放。自堡垒建立以来，我们一直以此为食。\\n\\n你有空的话，能收多少收多少。六块就够让幼崽们保持健壮。\\n\\n取所需即可。这片鹿群养活了堡垒多年，我希望一直如此。', '为高风堡的布拉穆克·土蹄收集 6 块雄鹿肉。', '回高风堡找布拉穆克·土蹄。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=254085 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 254092, 'zhCN', '灰烬黎明', '我的主人看不起你，原因我也看得出来。不过，你或许对我有些用处。\\n\\n我们的族人里有条傲慢的龙，自以为是低等生物中的神明。她以铁爪统治着一处兽人前哨，凡供奉不足者皆为她的口粮。\\n\\n不管她算什么东西，她倒是配得上她所夸耀的实力，挑战她的人无不化为焦尸或鲜肉。族中鲜有人对她有好感，但她的强大至少让人不得不容着她。\\n\\n她会像宰杀其他挑战者一样宰了你。不过，你若能召集几个同类，兴许能在她把你们统统烤脆之前，至少气一气她。单是这一点，对我就足够了。', '击败灰烬黎明之龙兹瓦斯特莉亚', '回燃烧平原的滑石找阿比迪翁。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=254092 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 254093, 'zhCN', '暴怒之爪', '族中大多数人对她没什么耐心，但也有几个马屁精看中了她武力的价值，争相献媚。这六个家伙自称「兹瓦斯特莉亚之爪」。他们是蠢货，但不弱。\\n\\n武技最为精湛的三人自称暴怒之爪：阿菲莉安、伊尔维西恩和伊诺西亚。他们绝非弱者——对无条件效忠者，兹瓦斯特莉亚是强大的靠山。不过，若能眼见那份忠诚被打进焦土，我心中倒也快意。', '在燃烧平原击败三位暴怒之爪', '回燃烧平原的滑石找阿比迪翁。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=254093 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 254094, 'zhCN', '恶毒之爪', '族中大多数人对她没什么耐心，但也有几个马屁精看中了她武力的价值，争相献媚。这六个家伙自称「兹瓦斯特莉亚之爪」。他们是蠢货，但不弱。\\n\\n魔法造诣最深的三人自称恶毒之爪：奈斯莉克希亚、瑞希丝莉亚和莉法莉安。他们是危险而狡诈的对手——对绝对信奉者，兹瓦斯特莉亚会借予莫大权能。不过，若能眼见那份信仰化为飞灰，我心中倒也快意。', '在燃烧平原击败三位恶毒之爪', '回燃烧平原的滑石找阿比迪翁。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=254094 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 254096, 'zhCN', '疏忽不得的东西', '是来帮忙的？好，好，那你帮我个忙，正经事。我把一件要紧的东西掉下去了，直接从塔上摔了下去。箱子是瑟银做的，摔不坏，可我一时半会儿脱不开岗，走下去的路也够长的。\\n\\n你替我下去捡回来，我就欠你一份情。', '在瞭望塔下找到卡德里尔丢失的箱子。', '在瞭望塔下找到卡德里尔丢失的箱子。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=254096 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 254097, 'zhCN', '烫手的箱子', '<箱子已经空了，还半开着。也许是附近哪个黑铁矮人抢在你前头得手了。不过，不管是谁，都跑不太远。或许你还能追上。>', '找到偷走失窃物资的黑铁窃贼。', '与投降的窃贼交谈。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=254097 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 254104, 'zhCN', '阿拉希的元素', '$C，你可知道当我远眺这片高地时看见了什么？我看见翻涌的能量沿着山丘奔腾流淌。去守护每块缚灵石的元素身上取来一只护腕，我便为你调制一剂灵叶药膏，让你也看见同样的景象。', '为阿拉希高地的迪亚妮从每个缚灵之环各取得 1 只护腕。', '回阿拉希高地找迪亚妮。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=254104 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 254105, 'zhCN', '拥抱元素', '谢谢你，$N。借着护腕上残留的能量，我为你调制了一剂灵叶药膏。待你准备好饮下这剂药、获得启悟之时，再来找我。', '饮下始源灵叶药膏，见证幻象，然后回来找迪亚妮。', '回阿拉希高地找迪亚妮。', '饮下灵叶药膏', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=254105 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 254110, 'zhCN', '我们还有……椒盐卷饼吗？', '所以火靴姐妹跑去加入兄弟会了？我一直纳闷那俩人去了哪儿。普拉格做饭确实一绝，可味道终究不一样。\\n\\n你知道吗，我回心转意了。咱们皇帝该滚蛋了，所以我决定投靠瑟银兄弟会。当然，纯属思想觉悟上的原因。\\n\\n好好好，钱袋也给你，应该够再去卡拉那儿买个椒盐卷饼。这下没意见了吧？你要放我走了，对吧？\\n\\n……拜托了？', '从瑟银点的卡拉·火靴那里弄一份新的岩浆香料椒盐卷饼。', '回瑟银点找哨兵卡德里尔。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=254110 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255011, 'zhCN', '疏散', '能撤的我们都撤了，可我知道那边住着的几户人家还没出来。不知道还有没有活口……我们能做的也就是守在这儿这条防线，真是累得要命。你是新来的生力军，看起来比我们眼下这帮人更有希望冲进去。\\n\\n去把那几栋房子搜一遍，趁兽人下手之前把可怜人救出来。', '从燃杜拉尔救出幸存者', '回湿地燃杜拉尔找泰尔·红命。', '已找到曼维芙·钢力', '已找到希农·良峰', '已找到霍加姆·深熊', '已找到乌吉尔·粗鬃', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255011 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255012, 'zhCN', '粉碎攻势', '感觉像在自家农场里对付兔子，杀一只，转眼又冒出三只顶上。圣光啊，我真希望现在对付的是兔子。\\n\\n要是你想帮忙，最好就是多砍几个兽人，至少让他们慢下来。我不指望你一个人终结这场攻势，但至少让我们喘口气。我倒是憋着劲还想再砸几颗兽人头骨，可其他人大多吃不消这么长时间连轴转地打仗。', '在燃杜拉尔附近杀死龙喉兽人', '回湿地燃杜拉尔找卫队长奈玛斯。', '已消灭龙喉进攻者', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255012 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255013, 'zhCN', '精良的矮人武器', '这些好乡亲大多只想着讨还血债，或者至少出一份力，别让大伙被屠干净。他们或许不是战士，但有胳膊，也知道怎么抡，眼下这就够用了。最大的问题是武器全打光了。\\n\\n要是人人都能上手打，我们的处境会好得多。我敢肯定路障那头还丢着一些武器。你出去的时候顺手捡几件回来行吗？', '从燃杜拉尔外围收集矮人军械', '回湿地燃杜拉尔找猎手乌库恩。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255013 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255014, 'zhCN', '胜利在望', '这一切都太有章法了。我一开始就在琢磨，现在可以肯定：他们有个头目，而且——尽管我不想承认——是个相当出色的头目。\\n\\n可你知道这也意味着什么，对吧？意味着他们有弱点。又有一些人手准备好参战了，我们能再守一阵防线，但这不代表我们能离开路障。\\n\\n一直往前冲的是你。所以要是你能找到那个头目，也许这回就能真正粉碎这场攻势。', '在燃杜拉尔外杀死指挥官阿姆祖斯特', '回湿地燃杜拉尔找卫队长奈玛斯。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255014 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255015, 'zhCN', '红衣旅人', '看样子这波攻势快撑不住了，剩下的交给我们。\\n\\n你要是还留在这一带，镇上有位怪人，名叫艾利尔。几年前才出现，没姓没氏，可他懂龙喉的事比谁都多。\\n\\n如今我们终于腾得出手来反攻了，我敢打赌，接下来该干什么，他肚子里有的是主意。', '与燃杜拉尔的艾利尔谈谈', '在湿地燃杜拉尔与艾利尔交谈。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255015 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255016, 'zhCN', '祖卢玛尔之门', '龙喉看起来无穷无尽，但我向你保证并非如此。他们只是漠视生命，连同族的生命也不放在心上。\\n\\n他们不懂共情，那就让他们在权力受创时体会痛楚。不断斩杀他们的武士，直到他们无法轻易从族中补充人手。\\n\\n这算残忍吗？别忘了他日倒在你剑下的人，若换了位置，只会更加残忍，且毫无悔意。', '在祖卢玛尔杀死龙喉督军、龙喉黑暗萨满和龙喉死亡占卜师', '回湿地燃杜拉尔找艾利尔。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255016 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255017, 'zhCN', '弄瞎龙喉之眼', '龙喉曾经骑着他们奴役的巨龙，从天上监视敌人。\\n\\n所幸那些巨龙大多已获自由，他们只能退而求其次，爬上自己造的塔楼张望。但若能把这群「眼线」彻底拔掉，自然更好。\\n\\n被派驻塔顶的都是他们最老练的哨兵，许多曾当过龙骑士。不过你既然在这里顶住了他们的攻势，我相信你应付得来。', '杀死祖卢玛尔周围瞭望塔上的龙喉哨兵', '回湿地燃杜拉尔找艾利尔。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255017 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255018, 'zhCN', '残忍的主人', '龙喉手里还关着许多俘虏，可怜的孩子被迫伺候他们为所欲为。那种痛苦、那种连逃都逃不掉的绝望，我再清楚不过……\\n\\n其余的请求都是为了燃杜拉尔，可你去了那边，我还想求一件私事。求你把孩子从龙喉的魔掌里救出来。他们或许会被迫反抗，但只要奴役他们的人倒下，我相信他们自己就能逃出来。', '从龙喉手中营救「孩子们」', '回湿地燃杜拉尔找艾利尔。', '已营救「孩子们」', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255018 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255019, 'zhCN', '桥头之战', '我们斩了他们的臂膀，瞎了他们的眼，但唯有砸碎他们的头颅，他们才会罢手。\\n\\n说得直白些：我们必须杀掉在祖卢玛尔统领他们兵力的兽人。她是个残忍的首领，也是位强悍的战士，但我确信，我们的战果已经足够把她引出堡垒——哪怕只是为了找个替罪羊来发泄失利的怒火。\\n\\n这样的机会不能放过。狠狠地打，快快地打，$N。', '在祖卢玛尔击败破龙者科尼姆', '回湿地燃杜拉尔找艾利尔。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255019 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255025, 'zhCN', '囤积知识', '洛丹伦曾从达拉然的奥术知识中获益良多。\\n\\n可惜近来的一些……变故，让我们再难接触那些知识，我们的法师们也因此苦不堪言。当然，无意冒犯我们的好朋友达拉尔——可一位法师无论多么才华横溢，也远比不上达拉然的图书馆。\\n\\n若有人能……「劝说」他们多借几本典籍给我们，那自然是再好不过，你说呢？了解达拉然人的做派，我敢说他们大多数身上都揣着一两本法术书。', '从琥珀磨坊的达拉然部队那里收集达拉然法术书。', '回银松森林的坟场找扬尼克·奥伦。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255025 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255026, 'zhCN', '逾期未还', '借了东西，理应归还，你不觉得吗？\\n\\n当然，当然，我很高兴你我意见一致——这就两个人了。可惜不算老亨里库斯，他似乎认定了我的法杖没有任何理由还回来。\\n\\n按理说他在阿尔萨斯兵进洛丹伦后不久就该还了，可他一口咬定那法杖如今归他了。我还活着，法杖还是我的法杖。他既然不讲理，或许你能换个法子替我取回来。', '从塔顶的大法师亨里库斯手中夺回法杖。', '回银松森林的坟场找扬尼克·奥伦。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255026 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255027, 'zhCN', '永不停工的秘密', '你知道吗，还有件事我一直好奇。查一查只会有风险投资公司吃亏，别担心。\\n\\n我见过几起事故：有人从坡道上摔下来，伐木机的机械臂抡错了地方，都是常事。没有真正的好医师，那多半就是最后一面了。可怪就怪在，我看见那些人之后又活蹦乱跳地上工了。只是打那以后他们就怪怪的，呃，比平时更怪。\\n\\n也许他们终于请了位靠谱的牧师来治伤。但我知道这一切都发生在此地西边某桩交易之后，所以我一直在想，要是有人去那边转转，说不定能查出点什么。', '奎克斯尔·尼夫特库尔要你在赞吉尔的手下中找出风险投资公司的联络人', '回纳兹菲里提湖附近找奎克斯尔·尼夫特库尔。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255027 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255030, 'zhCN', '麦酒兄弟', '我离家已经好些年了，可我哥哥还是每周都下来喝上一品脱。说明他心里有数，酿酒我比他强，哈哈！\\n\\n……不过这周他还没露面，对他来说有点反常。我倒不是担心什么，只是你要是旅途中去燃杜拉尔，替我传句话，就说他迟到了，行吗？', '在燃杜拉尔找到旅店老板阿尼思', '在湿地燃杜拉尔找到旅店老板阿尼思。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255030 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255031, 'zhCN', '公羊待取', '我跟燃杜拉尔的一位主顾谈成了一桩买卖，听口气是个喜欢高大健壮公羊的人。\\n\\n可他到现在还没下来取货，我开始担心他打了退堂鼓。你要是正好去那儿，劳驾替我问一声行吗？他要是真不来了，我好歹死个心，不用在这儿干等。', '在燃杜拉尔找到猎手乌库恩。', '在湿地燃杜拉尔找到猎手乌库恩。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255031 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255032, 'zhCN', '燃杜拉尔的补给', '我们兴许挡得住龙喉，可这挡不住挨饿啊！\\n\\n我们最足的存粮都在烧焦木桶里——那是我的旅店的名字，不过照龙喉那帮人的作派，如今那儿没准真烧塌了几个木桶。我不指望你有本事把全部家当扛回来，可你带几样回来，就够我们撑上几天。\\n\\n还有麦酒！别忘了麦酒，总不能让我们渴死吧！', '从烧焦木桶旅店收集补给', '回湿地找旅店老板阿尼思。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255032 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255033, 'zhCN', '静养恢复', '哟，这不是我的救命恩人吗！有什么能为你效劳的？就冲你把我从那摊烂事里捞出来，我至少欠你一杯酒。\\n\\n这倒提醒我了，那帮兽人抢走了我最心爱的酒杯。攻势缓解后我出去找过，哪儿都找不着，可那个红衣服的家伙还非要我「静养恢复」。\\n\\n连喝酒都不对味，我还静养个什么劲？我是不该拿这事麻烦你，可你反正要去收拾龙喉，能替我留意留意吗？', '从龙喉手中夺回乌吉尔的酒杯', '回湿地燃杜拉尔找乌吉尔·粗鬃。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255033 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255038, 'zhCN', '元素之核', '要跟枯野的头领交手，我需要元素之力。你收集的毛皮和獠牙可以做成一条项链，我好把那种力量系在上面。\\n\\n可这里的元素闹起了脾气，不肯给我需要的力量。身为萨满，我不能伤害元素，可你没有这层规矩，对吧？\\n\\n给我带些元素之核来，我就能把它们系进项链里。', '为鲁尔汉收集元素之核', '回阿拉希高地的灼热丘陵找鲁尔汉。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255038 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255039, 'zhCN', '鲁尔汉的计划', '末日到了，兄弟！我们终于可以一起面对枯野的头领了！\\n\\n等我念完这道咒语，我们就准备开打！', '杀死枯野高等萨满', '调查那条项链。', '已消灭枯野头领', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255039 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255043, 'zhCN', '永燃之焰', '几个月前我们雇了个新农工，是人类，干活很卖力。可惜几个月前抵御枯野的袭击时，他死了。\\n\\n可我总觉得自己看见他的脸出现在山上，烧着火，瞪着我。好像怪我们没救他，要来讨命似的……\\n\\n八成是我压力太大了，但你在山上的话，能帮我看一眼吗？至少让我安安心。', '消灭永燃之焰憎恶', '回阿拉希高地的艾尔斯通农庄找农夫罗伊。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255043 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255044, 'zhCN', '艾尔斯通的复仇', '今年收成不怎么样，其实算得上这些年最差的了——倒不是说过往能拿到多少，如今连该得的都拿不齐。\\n\\n真正的麻烦是枯野那帮人。他们知道我们粮食充足，又不爱讲公平交易。我们倒是扛得住他们，可这么劫来劫去的，有时真觉得不值。\\n\\n这样吧，你看着像是打惯了架的。我备了些金子，就为让他们减减员。总比庄稼被偷走损失更多强。', '在阿拉希高地杀死枯野勇士、枯野剥皮者和枯野酿酒师', '回阿拉希高地的艾尔斯通农庄找农夫萨尔。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255044 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255045, 'zhCN', '微薄的收成', '枯野这，枯野那。照这么下去，没了收成，我们全得饿得枯掉！\\n\\n找他们报仇也许痛快，可痛快填不饱肚子。\\n\\n……倒也不是不行，只是我们缺香料，不然巨魔肉也咽得下去。\\n\\n他们搜刮得不算干净，我敢说田里还剩下不少好庄稼，只要你肯四处转转。可眼下我们没人手去找。', '收集艾尔斯通农庄残留的庄稼', '回阿拉希高地的艾尔斯通农庄找农夫库尔特。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255045 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255046, 'zhCN', '基础材料', '看来你也是枯野的死对头，兄弟。他们就像这片圣地上的毒疮，想要什么就拿什么，从来不付一点回报！\\n\\n杀几个小喽啰拦不住他们，唯一要紧的是他们的头领——枯野最强的萨满。强到没法单挑。\\n\\n第一步，我需要山狮的獠牙和灰熊的毛皮。你要是没被扒层皮地活着回来，我再讲剩下的。', '为鲁尔汉收集山狮獠牙和灰熊毛皮', '回阿拉希高地的灼热丘陵找鲁尔汉。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255046 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255047, 'zhCN', '虹光囚笼', '像这样系住力量并不牢靠，我需要更好的东西来盛它。\\n\\n阿拉希周围有些奇怪的水晶，我看它们是某种囚笼的一部分，兄弟。\\n\\n附近这一个像是休眠着。我想我能把元素之核系在它的一块碎片上。就一小块——整个囚笼可没法戴着到处跑。', '为鲁尔汉收集一块虹光碎片', '回阿拉希高地的灼热丘陵找鲁尔汉。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255047 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255058, 'zhCN', '最后一次机会', '腐化已经不止蔓延到部落了。我最亲爱的朋友米休不是森林熊怪，可他如今沉睡在山上。此刻唤醒他的只有疯狂——我相信，那是我最后一次受他感激的举动。\\n\\n可我还是不能抛下他，至少现在不能。虽然他不愿意，但我必须再试一次。我从附近的废墟采来了一种草药，可没有肉他不肯吃，而我不是猎人。\\n\\n他最爱吃暗角雄鹿的肉。把那肉带给我，也许还有一线生机。', '为艾克塔收集暗角雄鹿肉。', '回灰谷找艾克塔。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255058 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255059, 'zhCN', '沉睡的巨熊', '我仍不愿违逆他的心愿。\\n\\n求你把这个带去喂给他，必要时亲手喂。只是千万小心，别把他从沉睡中惊醒。\\n\\n他若真醒了，就快跑。我相信他不会追你太远，至少他还保有这点自制。', '喂食沉睡的巨熊米休。', '回灰谷找艾克塔。', '已喂食米休', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255059 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255060, 'zhCN', '邪能工程', '庇护所的一些居民在沼泽东端发现了我认为是加纳尔格的东西——那些效力于燃烧军团的小技师。\\n\\n我们绝不能让军团在附近立足。若是任其发展，迷失者们势必遭受更深的腐化，连庇护所也将不复安全。\\n\\n找到他们的营地，把一切都毁了。不许留下任何一个恶魔，也不许留下他们那些破烂机器。', '在悲伤沼泽杀死加纳尔格工人，摧毁邪能火炮原型机。', '回悲伤沼泽找主教艾文。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255060 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255061, 'zhCN', '他们有技术', '你既然是那些恶魔的对头，大概想听听我打听到的事，对吧？\\n\\n抓我的那个不是恶魔，不，是别的什么东西。浑身散发着死亡和黑魔法的味道。\\n\\n他们叫他维尔伊沙。他一挥手，施出黑魔法，那些小恶魔就冒出来开始干活。\\n\\n他让我带路找到了那个地方，离什么都远远的。你杀了维尔伊沙，兄弟，整摊子事就散了——那些小家伙离了金属和火，笨得跟一滩烂泥没两样。', '在悲伤沼泽击败维尔伊沙。', '与庇护所的贾卡尼交谈。', '消灭维尔伊沙', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255061 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255062, 'zhCN', '贾卡尼的逃脱', '等等！收起你的刀，兄弟。我没有恶意。你看，我是个俘虏。\\n\\n他们抓我当向导。我对这沼泽一无所知，可他们连贾卡尼一句话都不听。\\n\\n灵魂们对他们动怒了，也许正因如此，灵魂才派你来了？灵魂行事，有时就是这么玄妙。\\n\\n我认得沼泽的路，可这附近满是那些恶魔和他们的机器。他们不会放我出去。能否请你陪我走一程，直到我们离开他们的营地，兄弟？', '护送贾卡尼离开恶魔营地。', '回庇护所找贾卡尼。', '护送贾卡尼离开恶魔营地', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255062 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255064, 'zhCN', '邪能工程', '我们这边的一些斥候在沼泽东端发现了我认为是加纳尔格的东西——小个子的恶魔技师。\\n\\n明说吧，我对恶魔本无成见，可野生的恶魔不该出现在这儿，而一支效忠于错主的技师大军，听起来更是糟上加糟。\\n\\n没错，加纳尔格并不常见，但我听说过几个术士学会了束缚他们——多半是那种窝在屋里造东西、不爱出门冒险的类型。\\n\\n不如你去找找他们的营地，拆散他们，顺便看看能不能弄清楚他们在搞什么名堂？', '在悲伤沼泽杀死加纳尔格工人，摧毁邪能火炮原型机。', '回斯通纳德找瑟曦·暮歌。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255064 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255065, 'zhCN', '贾卡尼的逃脱', '等等！收起你的刀，兄弟。我没有恶意。你看，我是个俘虏。\\n\\n他们抓我当向导。我对这沼泽一无所知，可他们连贾卡尼一句话都不听。\\n\\n灵魂们对他们动怒了，也许正因如此，灵魂才派你来了？灵魂行事，有时就是这么玄妙。\\n\\n我认得沼泽的路，可这附近满是那些恶魔和他们的机器。他们不会放我出去。能否请你陪我走一程，直到我们离开他们的营地，兄弟？', '护送贾卡尼离开恶魔营地。', '与斯通纳德的贾卡尼交谈。', '护送贾卡尼离开恶魔营地', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255065 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255066, 'zhCN', '他们有技术', '你既然是那些恶魔的对头，大概想听听我打听到的事，对吧？\\n\\n抓我的那个不是恶魔，不，是别的什么东西。浑身散发着死亡和黑魔法的味道。\\n\\n他们叫他维尔伊沙。他一挥手，施出黑魔法，那些小恶魔就冒出来开始干活。\\n\\n他让我带路找到了那个地方，离什么都远远的。你杀了维尔伊沙，兄弟，整摊子事就散了——那些小家伙离了金属和火，笨得跟一滩烂泥没两样。', '在悲伤沼泽击败维尔伊沙。', '回斯通纳德找贾卡尼。', '消灭维尔伊沙', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255066 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255084, 'zhCN', '守护者的庄严职责', '守护激流堡的历史遗物，是守护者们庄严的职责。如今历史正在我们身边崩塌，这份职责比以往任何时候都更重要。$B$B我们最珍贵的圣物——特洛加尔之刃——仍安然存放于这座墓穴中。可惜，堡垒内的其他几件圣物，我们却没能守住。奥珀之音圣杯、元素防护披风，还有我们历史中更黑暗的一页——疯女王之戒，都已落入辛迪加之手。$B$B我不放心把这些圣物交给他们保管，它们也绝不属于这些篡夺者。所以我恳请你代我们夺回。披风据报在一名狂妄的辛迪加雇佣兵手里，他就在诺斯霍尔德庄园附近活动；圣杯和戒指多半还在堡垒墙内。', '为守护者夺回奥珀之音圣杯、元素防护披风和疯女王之戒', '回激流堡要塞找守护者阿拉里克。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255084 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255085, 'zhCN', '自学成才', '我钻研奥术也有一阵子了。算不上大法师，只会几个帮忙干活的小戏法，洗碗之类的，连打架用的都不会。$B$B不过眼下的局面，我还想再学一个法术——凭我对魔法那点浅薄的理解，它应该还算简单。可惜激流堡从来没出过几个法师，我们固守的这片街区里，哪儿都找不到相关的书。$B$B倒是我们的士兵一直在跟辛迪加里的不少施法者交手。那地方其余部分破败得厉害，我猜他们把法术书随手一扔，扔在哪儿算哪儿。$B$B你下次出门，能不能把找得到的都捡回来？我来一本本翻着筛。', '在激流堡要塞内收集辛迪加法术书', '回激流堡要塞找旅店老板辛多妮。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255085 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255086, 'zhCN', '你能听见暗影吗？', '<那名卫兵正手忙脚乱地翻着一本模样古怪的日志，过了好一会儿才注意到你。>$B$B啊！你好，我们应该没见过。我们总算找到外援了吗？$B$B就你一个？也罢，多一双手总比没有强。你要是想出力，我正担心我的一位同袍。她昨天举止怪异，被撤下岗去休息。然后……长话短说，我还是不放心，结果翻出了她这几天写下的一些东西。$B$B满纸疯话，说什么暗影在跟她说话。我得留在这儿，随时可能被叫去守路障。你能不能去她家看看她？她叫丝泰芬娜，就住在铁匠铺旁边。', '去看看举止怪异的激流堡士兵丝泰芬娜·弗莱斯。', '回激流堡要塞找埃斯德拉斯·马林斯。', '探望丝泰芬娜·弗莱斯', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255086 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255087, 'zhCN', '大麻烦', '你是来援助激流王国的？$B$B身为王子，向外人求援实在有伤我的尊严，但我知道眼下不能拒绝盟友。所以，我，加伦·托尔贝恩王子，感谢你的援助。辛迪加是我们在此最大的敌人，他们占据要塞大部，还在觊觎我们仅存的最后一片街区。$B$B不过这场战事里还有第三股势力。石拳食人魔暂时满足于盘踞古阿拉索区，但别搞错，食人魔是绝不会安分太久的蛮类。$B$B我的人都提心吊胆，等着食人魔哪天发难。虽然我不情愿承认，我们实在无力两线作战，但既然有你在，或许你能把他们打疼，让他们舔着伤口，再远离这场纷争一阵子。', '杀死石拳击碎者和石拳萨满。', '回激流堡要塞找加伦·托尔贝恩王子。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255087 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255088, 'zhCN', '寻找无形之物', '我听说了那名可怜士兵丝泰芬娜的遭遇。$B$B这一带的人大多认为，她是日夜死守我们日渐缩小的地盘，精神压力太大才垮掉的。士兵因重压崩溃，史上也非头一遭……$B$B但这件事总觉得有些不对。据她的朋友埃斯德拉斯说，她忠诚而坚定。这不代表她没有强撑门面，可那些关于暗影的话，让我想起了茜贝尔女王的故事。$B$B我认为，至少该为她查一查有没有外部因素作祟。我们这里有一件圣物可以借你——真视之镜。若真有什么藏在暗影里，或是有来路不明的暗影，它能让你现出原形。$B$B我的职责在于守护历史，除此之外我只能给你提供建议。若发现任何实际危险的迹象，请直接上报加伦王子。', '使用真视之镜搜寻激流堡要塞中格格不入的暗影。', '把你的发现告诉加伦·托尔贝恩王子。', '已发现第一道暗影', '已发现第二道暗影', '已发现第三道暗影', '已发现第四道暗影', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255088 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255089, 'zhCN', '圣光灼烧', '看看你目前查到的，我猜想这或许只是我们早已熟知的那种危险的另一面。$B$B我手下有几个人报告过，辛迪加里有个女人，衣着古怪，用他们听不懂的语言自言自语。她从不亲自参战，可所有人都觉得她让人心里发毛。$B$B因为她从未出现在我们遭遇过的任何一次进攻中，我至今都没把她当回事。但现在，我开始觉得，她或许正以自己的方式与我们为敌。$B$B反正她分明就是辛迪加的人。把她拿下，这一切或许就能终结。', '杀死激流堡要塞中的辛迪加怨灵织者。', '与喷泉旁那个怪异的女人交谈。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255089 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255090, 'zhCN', '虚空的抚慰', '你杀的是激流的敌人，那就继续吧，我忠实的子民。$B$B北边一座农庄里还游荡着一个，跟你刚斩掉的那个同类。她已经没用了——她还在跟激流作对。她的神志早已崩坏，如今也该轮到她的皮肉崩坏了。$B$B……嗯，对，这样最好。伤口有时必须先灼烧，才能愈合。世事自有其因果。$B$B不必在意我。你总不会因为信不过我，就放过一个辛迪加吧？他们全是废物猪猡，这一点上你我总该有共识。', '在通往诺斯霍尔德庄园的路上杀死疯狂者萨兰尼斯。', '向激流堡报告你的战果。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255090 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255091, 'zhCN', '激流堡陷落', '你的奋战为我们争得了喘息，幸存者们能留在这里，多半也只因为这一点。可等我们衰弱下去，辛迪加迟早会来赶尽杀绝。$B$B反正这场仗已经毫无意义。我们失去了君王，也失去了历史。再撑下去也是徒劳，就算我们还能多打几天。$B$B辛迪加要的只是要塞和里面的财宝。尽管还有其他圣物留存……我虽是守护者，如今也是众人的领袖，人命必须放在第一位。所以我已决定，交出最后这片街区，连同我们尚存的财物，换大家的性命。$B$B我需要料理逝者。请把我作为摄政的第一道、也是最后一道命令，传达给幸存者们。', '把阿拉里克的决定告知激流堡剩下的人。', '把众人的回应告诉阿拉里克。', '已告知凯里斯克军士', '已告知温妮弗蕾德·马滕', '已告知旅店老板辛多妮', '已告知铁匠加尔维尔', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255091 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255092, 'zhCN', '激流的「仁慈」', '我们唤不回逝者，但或许还能夺回特洛加尔。若还要继续战斗，这就是头等大事。$B$B我不知道部落把它带到了哪里，但那些士兵或许知道。强攻落锤镇太冒险，可他们东边占着一座农场。$B$B那里的一些士兵也许知情。带上我们的另一件圣物——仁慈之锤——它能瘫痪一个已被削弱的敌人。$B$B用它逼问到底，直到有人吐出有用的情报。动作要快，我担心没等我们赶到，那把剑就会被转移到一个我们再也够不着的地方。', '在戈榭农场审问落锤镇步兵，直到找到知晓激流堡遇袭真相的人。', '把你的发现报告给激流堡要塞的守护者阿拉里克。', '已查明特洛加尔的下落', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255092 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255093, 'zhCN', '骑兵的余晖', '你走后不久，瓦洛考尔中尉就摇摇晃晃地穿过了路障——被部落打得半死丢下等死，就为了夺走他的徽记。$B$B可他还活着，这对我们所有人都是天大的好消息。他向来是我们中最出色的人之一，徽记正是因此才托付给他。$B$B你应该见见他。他的谋略向来远胜于我，或许他能帮上找回赞古的忙。', '与瓦洛考尔中尉谈一谈。', '在激流堡要塞与瓦洛考尔中尉交谈。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255093 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255094, 'zhCN', '激流的传承', '没想到他们这么轻易就得手了，可事已至此。$B$B幕后主使竟是个落单的巨魔？我怀疑他不会雇那几个冒险者护送——我们都见过他们，太扎眼了。$B$B那就是说，他多半是独自偷偷摸摸溜走。阿拉希的出路有两条：西边的索拉丁之墙，南边的萨多尔大桥。$B$B西边是明摆着的选择，走得够远就能到幽暗城。他也会算准我们知道这一点。所以我断定他走的是萨多尔大桥。我们会把人手都撒到石墙去堵他，而他却偷偷溜进湿地——一个我们做梦也想不到的地方——再在那边雇人把他送回部落的地盘。', '在萨多尔大桥截住赞古，夺回特洛加尔。', '与站在你面前的幻影交谈。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255094 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255095, 'zhCN', '意志的交锋', '我国度中的一切都归我所有，理固当然。你是唯一配得上的容器，你也属于我。$B$B屈服吧，作为谢意，我将容你继续活着，做我的谋士。$B$B但我必须回去。叛徒们会屈服，会臣服。阿拉索将再度一统。我只差一副血肉，好让我再次行走在艾泽拉斯。$B$B它属于我。把它给我。', '抵抗女王茜贝尔。', '把特洛加尔交还激流堡的守护者阿拉里克。', '已抵抗女王茜贝尔', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255095 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255096, 'zhCN', '悠然漫步', '哟，这不是夺回特洛加尔的英雄吗？！干得漂亮！$B$B阿拉里克把摄政之位交给了我。看来他宁愿回他的墓穴待着。$B$B……其实你我都不该被列进这个职位的考虑之列，可如今是危难之际。索拉斯的侄子丹纳德才是加伦之后的王位正统继承人，可他已在黑暗之门后失踪多年。$B$B战场之外我一向没什么用处，但既然人民要我带领他们，我就不打算让他们失望。那杯酒，看来还得再等等。$B$B陪我走走吧，对我的伤有好处，而且有件事，我需要跟你谈谈。', '与瓦洛考尔中尉同行。', '把瓦洛考尔的请愿信送到暴风城。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255096 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255108, 'zhCN', '激流堡要塞', '避难营地眼下还算安全，但我们大部分兵力仍在要塞里，试图守住我们的家园。$B$B据我收到的战报，局面并不乐观，不过他们还在固守最后一片街区。你想帮忙的话，就去那儿找加伦王子吧——夺回激流堡该做什么，他比我清楚得多。', '在激流堡要塞与加伦·托尔贝恩王子会面。', '在激流堡要塞与加伦·托尔贝恩王子会面。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255108 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255110, 'zhCN', '艾尔斯通农庄', '陷在联盟腹地这么深，我们的补给迟迟跟不上。这一带猎物倒是不少，可自己打猎觅食，毕竟分了打仗的心。\\n\\n听说东边不远处有几只蛮锤矮人开着一座农庄。他们不掺和这场战争——倒不是我信得过矮人，只是眼下这儿也没别的选择。也许你能跟他们谈出个结果。', '与艾尔斯通农庄的农夫萨尔谈谈', '与艾尔斯通农庄的农夫萨尔交谈。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255110 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255147, 'zhCN', '值一枚铜板', '奥尔森叔叔买下那座农场只花了一枚铜板。当然，一分钱一分货。那地比我死了还荒，谷仓离塌下来砸到里头所有人就差一根烂梁，房子上的窟窿多得干脆睡外头都一样。\\n\\n我小时候倒爱去那儿玩，觉得挺冒险。等我意识到那地方有多糟，他已经把一切修得像模像样了——奥尔森叔叔能修好的极限，毕竟他是个抠死鬼。可惜他没能被复活，我都能听见他的声音……\\n\\n「胳膊腿还能动，不是吗？就因为不体面些就大惊小怪，犯得上吗？」\\n\\n……唉，我最后一次听说，农场已经被占满了，恐怕又变回了从前的破样子。我知道这想法很傻，可他费了那么多心血，就这么荒掉，我心里不得劲。你至少能帮我把食尸鬼和骷髅清出去吧？报酬肯定不止一枚铜板，放心。', '在奥尔森铜板农场消灭 6 只鸦爪掠夺者和 6 只鸦爪奴隶。', '回银松森林的坟场找珍娜·贝茨。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255147 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 255148, 'zhCN', '登霍尔姆一家的安息', '登霍尔姆一家从前每周都来这里，为那些无人缅怀的亡者献上鲜花。都是善良的灵魂。\\n\\n我听说，他们的农庄如今被称作死亡之田。那命运一定很可怕。我从未感到他们的灵魂离开，可继续行走于此的亡者中，也没有他们。\\n\\n我的灵魂被缚在这座坟墓上，无能为力。不过我的墓碑顶上有一枚小护符，还留存着我的一丝力量。能否劳烦你把它带去登霍尔姆农庄……死亡之田……若他们的灵魂真的还在那里，就放了他们？', '帮助戴顿神父让登霍尔姆一家在死亡之田安息。', '回银松森林的坟场找戴顿神父。', '阿尔昆·登霍尔姆已安息', '玛莉丝·登霍尔姆已安息', NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=255148 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 308183, 'zhCN', '英雄：哈卡之心', '哈卡之心自内而外地燃烧着。尽管夺灵者已被击败，他力量的本核仍留在这颗受诅咒的心脏之中。', '把哈卡之心带到尤亚姆巴岛，交给莫托尔。', NULL, NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=308183 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 408183, 'zhCN', '史诗：哈卡之心', '哈卡之心自内而外地燃烧着。尽管夺灵者已被击败，他力量的本核仍留在这颗受诅咒的心脏之中。', '把哈卡之心带到尤亚姆巴岛，交给莫托尔。', NULL, NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=408183 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 500002, 'zhCN', '峡谷的暗影', '冬泉谷最南端，寒霜让位于阴影之处，便是暗语峡谷——燃烧军团的污秽在此根深蒂固。虽然第三次大战已经过去，峡谷里仍挤满了效命于军团残念的爪牙。\\n\\n末日守卫新兵——初被召唤或新近堕落——聚在污秽的仪式中。杀戮者，军团纪律的残暴执行者，用利刃与烈火让其他家伙俯首听命。更可怕的则是法力窃取者——靠嗅探魔力本源来猎食的恶魔，以惊人的精准从活物身上抽取魔力。\\n\\n他们不是散落的残党。他们在备战。\\n\\n$N，你的任务很明确：搅乱他们的队列，让他们闭嘴，并提醒军团——这个世界不会轻易易主。', '你受命削减在暗语峡谷集结的恶魔部队。在他们形成有组织的威胁之前，重点消灭新兵、杀戮者和法力窃取者。', '回暗语峡谷找坚毅的塞尔夫林。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=500002 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 500003, 'zhCN', '腐化之棘', '暗语峡谷深处，某种污秽之物已然扎根。在焦黑的石块与燎灼的土地之间，邪疫之棘破土而出——浸满邪能的扭曲孽物。\\n\\n这些荆棘被割开时会淌出绿色的脓血，有人说风穿过时能听见它们的低语。它们不是自然之物，而且在蔓延。\\n\\n我们怀疑它们是久埋于峡谷之下的远古恶魔仪式的残余——或者说前兆。如果军团想唤醒冰层下的什么东西，这些荆棘也许就是第一个征兆。\\n\\n给我带些样本回来，$N。但要当心：荆棘生长之处，暗影紧随其后。\\n\\n', '从暗语峡谷收集 8 根邪疫之棘。这些腐化的孽物或许能揭示该地区恶魔活动的线索。', '回暗语峡谷找商人奥罗琳。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=500003 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 508183, 'zhCN', '血铸：哈卡之心', '哈卡之心自内而外地燃烧着。尽管夺灵者已被击败，他力量的本核仍留在这颗受诅咒的心脏之中。', '把哈卡之心带到尤亚姆巴岛，交给莫托尔。', NULL, NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=508183 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 550000, 'zhCN', '被诅咒者的缝合', '银色十字军令：\\n\\n被称为缝合医师的憎恶已被目击现身于瘟疫之木附近的瘟铸金字塔。此怪物负责组装天灾憎恶，用陨落者的残骸缝制恐怖。\\n\\n缝合医师必须被摧毁，不留任何残骸。\\n\\n凡能带回其毁灭证据者，将获得奖赏。', '找到并消灭缝合医师。', '回东瘟疫之地的圣光之愿礼拜堂找贝蒂娜·比格辛克。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=550000 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 550001, 'zhCN', '净化瘟疫之木', '实证观察证实：亡者并未安息。瘟疫之木仍浸透着非生非死的状态，由残余的死灵能量驱动。模式如出一辙：密度高，聚集不规则，衰减率极低。\\n\\n清除这些异常，既能带来近期的战场稳定，也能为推算本地腐化阈值提供长期数据。你将在本次行动中担任执行者。\\n\\n清除他们。逐个消灭可以接受，但效率优先。', '你受命消灭瘟疫之木的亡灵恐魔，削减天灾的兵力。', '回去找十字军斯宾格勒', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=550001 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 661105, 'zhCN', '盐滩疾驰者', '嘿嘿！那边那位！对，说的就是你！觉得自己能驾驭我的最新发明吗？轰鸣疾驰者可是千针石林这一侧最快的机器，但她有点……小脾气。那些地精老是拿乌龟转轮和火焰地块搞坏我的试车道！过火焰的时候用冷却系统，那些背壳的祸害挡路时就用乌龟保险杠！跑完全程，让那些地精修油猴见识见识什么叫真正的工程学！怎么样，快手？准备好烧盐了吗？', '驾驶轰鸣疾驰者完成盐滩赛道。', '回千针石林幻象赛道找利兹·齿轮磨。', '完成比赛！', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=661105 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 765100, 'zhCN', '灰烬中的绽放', '这片树林透着疲态。风里的寂静多得反常。土壤之下有什么东西在抽取植物的生机。缓慢地，有预谋地。但并非所有植物都屈服。\\n\\n有一朵花仍在坚持，明亮而倔强。我们称它阳炎花瓣。它只生长在树林仍能深深呼吸的地方，在腐朽尚未染指的温热土地上。\\n\\n去找它们。只取你所需的。它们的光不属于我们独享，但或许能帮我们弄明白，是什么在让这片土地生病。', '在安戈洛环形山的泰坦遗迹附近，从发光植物上收集 5 片阳炎花瓣。', '回安戈洛环形山的恐惧之奔找大德鲁伊塔拉赛。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=765100 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 775155, 'zhCN', '费伍德竞速', '这座森林毒影密布……但我依然奔跑。\\n\\n我是疾风，曾属于雷霆崖，如今属于蜿蜒的长路。大地母亲以奔跑教诲，以呼吸教诲，以蹄声叩击大地教诲。即使在这被诅咒的费伍德森林，我也把她的教诲带在脚下。\\n\\n如果你的双腿尚有余力，心中之火仍在燃烧，就来与我赛跑。不为胜负，为澄明，为火焰。\\n\\n你接受挑战吗，奔跑者？', '与疾风蹄跑者赛跑，抢在他之前冲过终点。', '与桥边的疾风蹄跑者交谈，或回到起点找他。', '赢得比赛！', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=775155 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 777901, 'zhCN', '鱼王之争', '鱼人王吉利安一世——湖泽游泳者、鱼人主宰、小虫饕客——驾崩了。他的尸身还没干透，这群家伙就迫不及待地争抢王位！没有一个鱼人配得上继承吉利安的衣钵。捍卫他的传承，别让这些弱者坐上他的王座！', '在大王的遗体风干之前，抵御王位争夺者 5 分钟。', '回去找寡居的鱼人王后。', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=777901 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 900450, 'zhCN', '鳞中的声音', '嗯嗬……当风穿过鳞片与苍穹呼啸，灵魂便会骚动。\\n\\n谷地尖啸者飞行的路线，早在远古便已写定。\\n\\n它们的皮震颤着尚未到来的事。\\n\\n骨语者需要那些鳞片，需要贴近倾听。\\n\\n把它们带来，我便读出前方等待的命运。', '为骨语者从诡诈谷地尖啸者身上收集 3 片风蛇鳞。', '回菲拉斯找骨语者。', '风蛇之鳞', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=900450 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 900451, 'zhCN', '会歌唱的水晶', '此地空气稀薄。\\n\\n嗯嗬……灵魂们说，更深沉的真相藏于饮日之石。\\n\\n双塔山附近的水晶闪着答案与力量的光。\\n\\n巨人看守着它们。吵闹，笨拙，危险。\\n\\n骨语者走不到那里。你可以。', '在双塔山附近收集 5 块山地水晶碎片，然后回去找骨语者。', '回菲拉斯找骨语者。', '山地水晶碎片', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=900451 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 900452, 'zhCN', '封住巫师之口', '嗯嗬……幻象乱了。太吵。太尖锐。\\n\\n鳞片灼烧，水晶尖啸。怒痕堡垒里沸腾着邪恶。\\n\\n那里有个巫师，正在撕扯属于我部族的灵魂。\\n\\n若留他活口，他的魔法腐坏的不止是白骨。必须让他闭嘴。', '为骨语者杀死怒痕堡垒中的迪加恩。', '回菲拉斯找骨语者。', '迪加恩已被消灭', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=900452 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 900460, 'zhCN', '伊瑟迪恩的遗物', '此地以南是伊瑟迪恩的废墟。它曾是一座举足轻重的精灵城市，如今只剩下残石和挥之不去的回忆。\\n\\n戈杜尼食人魔占据了残存的一切，以他们最热衷的方式把历史踩在脚下。大分裂后许多东西已随时间湮没，但我猜还有几件小玩意躺在被遗忘的角落。\\n\\n圣物总爱在不该存活的地方存活。搜一搜废墟、旧神庙，必要的话连食人魔的巢穴也翻一翻。找到什么都带给我。', '搜寻伊瑟迪恩的废墟、旧神庙和食人魔巢穴中的遗物，把它们带给卡尔德·维拉斯。', '回菲拉斯找卡尔德·维拉斯。', '搜寻废墟中的遗物', '搜寻神庙中的遗物', '搜寻食人魔巢穴中的遗物', NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=900460 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 900461, 'zhCN', '沙扎鲁巢穴的遗物', '过路的旅人给我带来了一些传闻。说是近海有座岛——恐惧之岛——岛上一个巨大的洞穴里爬满了娜迦。\\n\\n你知道的，大分裂把他们扭曲成如今这副模样之前，他们曾是上层精灵。那样的生物总爱囤积前生的旧物——那些他们放不下的过去。\\n\\n据说沙扎鲁的巢穴深处有一处古老的秘藏。若它真存在，我想看看里面藏着什么。', '找到沙扎鲁巢穴中的古老秘藏，把发现的遗物带回给卡尔德·维拉斯。', '回菲拉斯找卡尔德·维拉斯。', '找到沙扎鲁巢穴中的古老秘藏', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=900461 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 900470, 'zhCN', '制墨：黏合剂', '哎，你看着就像那种冒险者！就是那种抡刀砍过人生大部分难题的家伙？真是？哦，太好了！\\n\\n这一带没人卖墨水，我就想着干脆自己做。唯一的问题是，大路倒还算安全，可森林深处对我而言太危险了。你要是愿意，材料就劳你代劳？\\n\\n制墨需要三样东西：黏合剂、颜料和液体。\\n\\n先从黏合剂开始！我看见镇外到处游荡着树人，它们身上也许有某种树液或树脂？把你找到的臭烘烘的东西带回来，我们再从那儿入手！', '从城镇附近的森林里收集树液。把树液带给塔姆辛·莱夫雷。', '回去找塔姆辛·莱夫雷。', '收集树液', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=900470 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 900471, 'zhCN', '制墨：最纯净的水', '接下来，我们需要一种调和用的液体……按理我随便接点附近的饮用水就行，但我一直有个想法想试试！\\n\\n前几天我翻过山丘，看见水元素沿着海岸游荡！你能想象它们的水有多纯净吗？拿来做墨水的基底简直完美！\\n\\n去海岸边替我收集一些，好吗？不过千万小心。', '从海岸边的水元素身上收集纯净水。把它带给塔姆辛·莱夫雷。', '回去找塔姆辛·莱夫雷。', '收集纯净水', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=900471 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 900472, 'zhCN', '制墨：颜料', '现在只差最后一样——颜料！与其凑合着用单调的黑色，不如试试更鲜亮的……红色如何？或者绿色？\\n\\n突然灵光一闪。豺狼人提过，这里的东南边住着奇怪的虫子！\\n\\n那种生物最适合做浓烈的红色！哦，真让人兴奋！能替我去取一些它们的腺体吗？', '收集其拉虫人的色素腺体，把它们带给塔姆辛·莱夫雷。', '回去找塔姆辛·莱夫雷。', '收集其拉虫色素腺体', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=900472 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 900480, 'zhCN', '隆克丢失的木棒', '隆克丢了木棒。心爱的木棒。落在旧洞穴了。坏地方。吵闹凶恶的食人魔。隆克不回去。隆克找到新家了。\\n\\n虽然有时吵，但大多还好。可隆克想念旧木棒，想要回来。你看起来很强壮，能帮隆克把木棒拿回来吗？隆克会非常非常高兴。\\n\\n八成是隆克的弟弟占了。弟弟把那儿弄得不像家了。', '前往戈杜尼前哨击败格隆克，取回隆克心爱的木棒。', '回去找隆克。', '取回隆克心爱的木棒', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=900480 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 982259, 'zhCN', '归还钓竿', '这根顺来的钓竿品质出人意料地好——一定有人想要回它。\\n\\n手柄上刻着姓名缩写 E. H.。', '找到遗失钓竿的主人。', '把钓竿还给它的主人', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=982259 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 999931, 'zhCN', '染血的报告', '羊皮纸浸透了鲜血，它的主人身上遍布上百道刀伤。\\n\\n上报这名巡逻者下落的苦差，如今落到了你头上。档案员塞尔诺会想看看这些纸页，听听那位女士的死讯。', '把染血的报告交给档案员塞尔诺。', '回哨兵岭的图书馆找档案员塞尔诺。', '把染血的报告交给档案员塞尔诺。', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=999931 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 999932, 'zhCN', '遗失的报告', '一份破旧的巡逻报告，结尾记着对詹戈洛德矿洞的调查。页数不全，但关键批注仍在，揭示了悲惨的命运。\\n\\n档案员塞尔诺会想看看这个。', '把遗失的报告交给档案员塞尔诺。', '回哨兵岭的图书馆找档案员塞尔诺。', '把遗失的报告交给档案员塞尔诺。', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=999932 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 999934, 'zhCN', '皱巴巴的报告', '这份报告被揉成一团又被踩过，正如它的主人一样伤痕累累。\\n\\n不过字迹依然可辨。档案员塞尔诺会想看看这个。', '把皱巴巴的报告交给档案员塞尔诺。', '回哨兵岭的图书馆找档案员塞尔诺。', '把皱巴巴的报告交给档案员塞尔诺。', NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=999934 AND `locale`='zhCN');
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 1844325, 'zhCN', '与瑟拉德林一叙', '<艾瑞希尔陷入了沉默。>$B$B<你应该向看墓人瑟拉德林打听那道明光。去遗迹之心东南方的废墟找他。>', '与瑟莱德索尔遗迹中的看墓人瑟拉德林谈一谈。', '与看墓人瑟拉德林谈一谈', NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=1844325 AND `locale`='zhCN');
-- End By leewheel
