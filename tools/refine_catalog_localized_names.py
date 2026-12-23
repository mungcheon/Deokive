"""Correct known product terms and retain the original catalog name as an alias."""
from __future__ import annotations

import datetime as dt
import json
import re
import unicodedata
from pathlib import Path

from catalog_public_meta import build_public_catalog_meta
from import_agent_goods_intake import CATALOG_FIELDS

ROOT = Path(__file__).resolve().parents[1]
CATALOG = ROOT / 'data/catalog_public.json'
PRIVATE = ROOT / '_local'
LANGS = ('name_ko', 'name_en', 'name_zh')

# Repair Korean fragments carried through the earlier catalog translations.
_HANGUL_FRAGMENT = re.compile(r'[\uac00-\ud7a3]+(?:[ \t]+[\uac00-\ud7a3]+)*')
_FRAGMENT_EN = {"껌":"Gum","뿡":"Poot","츤":"Tsundere","꺄":"Aah","하하":"Haha","챨챨챨":"Charu Charu Charu"}
_FRAGMENT_ZH = dict(line.split('|') for line in '''
껌|口香糖
후시미점 한정 후시미 이나리|伏见店限定 伏见稻荷
딱정벌레|甲虫
후시구로 메구미|伏黑惠
내추럴|原色
루프 달린 워시 타올|带挂环方巾
트레이딩 반짝반짝 마지컬 미러 참|随机闪亮魔法镜挂件
턱받이|围兜
푹신 입체 쁘띠 볼체인|软绵绵立体迷你珠链挂件
부풀어 입체 페어 키홀더|蓬松立体双款钥匙扣
어처 초코 참|微缩巧克力挂件
초코 스낵|巧克力零食
트레딩 스테인드 글라스 스타일 미러|随机彩绘玻璃风镜子
트레딩 스테인드 글라스 스타일 투명 북마커|随机彩绘玻璃风透明书签
후시미점 한정 트레이딩|伏见店限定随机款
우사기|乌萨奇
후시미점 한정 이나리 다루마|伏见店限定稻荷达摩
넥 커버|护颈套
똑딱핀|啪嗒发夹
주스업|Juice Up
펜슬 네일 케어 오일|笔式指甲护理油
호박|南瓜
스마히에|SumaHie
붙였다 떼는 스마트폰 냉각 시트|可反复粘贴的手机降温贴
부풀어 오르는 어플리케|立体贴布绣
진주 헤어 악세사리|珍珠发饰
요술지팡이|魔法棒
푹신푹신|软绵绵
반점 숄더 스트랩|中华饭店肩带
두더지고로케 특대 사컷토|鼹鼠可乐饼 超大酥脆款
포동포동 손바닥|胖嘟嘟掌心款
종|款
폰탭 달린 비즈 스트랩|带手机夹片的串珠挂绳
숙취|宿醉
초벌구이 코스터|素烧陶瓷杯垫
포동포동 다이컷 점착|胖嘟嘟异形便签
뿡 말랑말랑 베개|噗呲软绵绵靠枕
속싸개|包巾
짜임 무늬|编织花纹
접이식 양산|折叠遮阳伞
퀼팅|绗缝
컨버스 모바일 숄더백|Converse 手机斜挎包
뿡|噗呲
뿡 페이스 타올|噗呲面巾
푹신푹신 와펜 배 모양|软绵绵船形布贴
두근두근 유원지 스마트폰 케이스|心跳游乐园手机壳
두근두근 유원지 스마트폰 링|心跳游乐园手机指环
도자기 스택 머그|可叠放陶瓷马克杯
달린 립 크림|带挂件的润唇膏
모구모구 와소|Mogumogu 和装
밀림|丛林
해질녘|日暮
넥 스트랩|挂脖绳
살균 물티슈|除菌湿巾
매입|嵌入式
호화판|豪华版
포동포동 크고 쫀득한|大号胖嘟嘟软糯款
상|赏
토벌봉 스타일 포크|讨伐棒造型叉
컴팩트 양면 개폐 필통|便携双面开合笔盒
접이식 우산 자외선 차단|防紫外线折叠伞
펜|笔
속건 페이스 타올|速干面巾
렌게|汤匙
반점 자가드 페트병 홀더|中华饭店提花瓶套
이어커프|耳骨夹
훔볼트펭귄|洪堡企鹅
요정 무늬|小精灵图案
격자 비닐|格纹塑料
접이식 우산 캐릭터|角色款折叠伞
꼬치튀김|炸串
토벌창 펜|讨伐长枪造型笔
후|呼
모구모구 와소 끈|Mogumogu 和装束绳
모구모구 와소 젓가락|Mogumogu 和装筷子
모구모구 와소 스마트폰|Mogumogu 和装手机款
지우개|橡皮擦
나가노 곰 다정하게 지켜보다|长野熊温柔守望
의기양양|得意洋洋
츤|傲娇
포무포무 푸린|布丁狗
푹신한 꼬리|毛绒尾巴
용산샵 한정 아크릴|龙山店限定亚克力周边
기유|义勇
강백호|樱木花道
치비구루미 후시구로 메구미|Chibigurumi 伏黑惠
치비구루미 페른|Chibigurumi 菲伦
넨도로이드 플러스|黏土人 Plus
원화전 한정 에후다|原画展限定画札
포동포동|胖嘟嘟
이불 커버|被套
꾸물꾸물|慢吞吞
액막이 부적|驱厄护身符
넥 쿨러 글썽글썽 모두 옐로|降温颈圈 泪眼汪汪全员款（黄色）
넥 쿨러 덜덜덜 트리오 블루|降温颈圈 发抖三人组（蓝色）
문질문질|蹭来蹭去
시원한 후드 달린 담요|凉感连帽毯
삐쓰나 토끼|比耶乌萨奇
거치형|立式
수박|西瓜
개|狗
구운 초고등어|炙烤醋腌鲭鱼
토벌봉 토끼|持讨伐棒的乌萨奇
가위바위보 의태형|剪刀石头布拟态型
연두|浅绿色
투구벌레|独角仙
삐에|呜咽
간장 칩찹|酱油味 Chip Chop
가마구치 런치 백|口金午餐包
훗|呵
세이가이하 문양|青海波图案
속싸개 트리오|三人组包巾
스테이셔너리 곰돌이 포쉐트|Stationery 小熊斜挎包
밀폐용기|密封容器
세로형 복주머니|竖款福袋
비탓토 원푸시|Bitatto 一键开启湿巾盖
속닥속닥 갑옷 씨|窃窃私语的盔甲先生
원형|圆形
단 도시락|层便当盒
토벌창 블루|讨伐长枪（蓝色）
오징어포|鱿鱼干
턱받이 겸용 축의금 봉투|可作围兜的礼金袋
챨챨챨|恰恰恰
연|风筝
숄더스트랩 달린 멀티 포켓|带肩带多功能收纳袋
국물 튐 방지 오렌지|防汤汁飞溅（橙色）
포근한 라이프|温馨生活
우당탕|哐当
따끈한 찐빵|热乎乎的蒸包
쫀득|软糯
딸기 하시|草莓筷
털갈이한|换毛款
반점 볶음밥 접시|中华饭店炒饭盘
숙취 회피 부적|防宿醉护身符
반죽 늘리는|拉伸面团款
페이스 끈 주머니|脸型束口袋
사봉|Savon
풀 뽑기|拔草
진흙놀이|玩泥巴
풀풀|颤悠悠
청운|青云
수고하셨습니다|辛苦了
두근두근 유원지 박스 롤|心跳游乐园盒装卷
보온|保温
보냉 수통|保冷水壶
라면 덮밥|拉面饭碗
캔 미러 피|圆形随身镜 哔
하고 부는|吹哨的
패브릭 포스터|布艺海报
뺨|脸颊
붙였다 떼는 웻티슈 뚜껑 항균|可反复粘贴的抗菌湿巾盖
반점 아크릴 조립식 펜 홀더|中华饭店拼装亚克力笔架
모구모구 혼포 굿즈|Mogumogu 本铺周边
은혼 부쿠부 굿즈|银魂 × 大川ぶくぶ周边
'''.strip().splitlines())


def repair_hangul_fragments(row, traditional):
    changed = False
    for field, translations in (('name_en', _FRAGMENT_EN), ('name_zh', _FRAGMENT_ZH),
                                ('name_zh_hant', _FRAGMENT_ZH)):
        previous = row.get(field) or ''
        if not _HANGUL_FRAGMENT.search(previous):
            continue

        def replace(match):
            value = translations.get(match.group(), match.group())
            return traditional.convert(value) if field == 'name_zh_hant' else value

        repaired = _HANGUL_FRAGMENT.sub(replace, previous)
        if repaired == previous:
            continue
        row[field] = repaired
        add_alias(row, previous)
        changed = True
    return changed


def triples(source):
    return {line.split('|')[0].strip(): tuple(part.strip() for part in line.split('|')[1:])
            for line in source.strip().splitlines() if line.strip()}


CAMPAIGNS = triples('''
ちいかわ Chiikawa Baby ぬいぐるみくじ|치이카와 베이비 인형 쿠지|Chiikawa Baby Plush Lottery|吉伊卡哇宝宝毛绒玩偶抽奖
ちいかわ Chiikawa Baby おねんね缶バッジ（全8種）|치이카와 베이비 잠자는 캔뱃지 (8종)|Chiikawa Baby Sleeping Can Badge (8 types)|吉伊卡哇宝宝睡觉吧唧（8款）
ちいかわ ちいかわだらけくじ|치이카와 가득 쿠지|Chiikawa All Chiikawa Lottery|吉伊卡哇满满抽奖
ちいかわ ハチワレだらけくじ|치이카와 하치와레 가득 쿠지|Chiikawa All Hachiware Lottery|吉伊卡哇小八满满抽奖
ちいかわ うさぎだらけくじ|치이카와 우사기 가득 쿠지|Chiikawa All Usagi Lottery|吉伊卡哇乌萨奇满满抽奖
ちいかわ 褒めろッ モモンガだらけくじ|치이카와 칭찬해 줘! 모몽가 가득 쿠지|Chiikawa Praise Me! All Momonga Lottery|吉伊卡哇快夸我！飞鼠满满抽奖
ちいかわ たぬきだもんくじ|치이카와 너구리 쿠지|Chiikawa Tanuki Lottery|吉伊卡哇狸猫抽奖
ちいかわ たこイカくじ|치이카와 타코이카 쿠지|Chiikawa Octopus and Squid Lottery|吉伊卡哇章鱼鱿鱼抽奖
ちいかわ クレープくじ|치이카와 크레페 쿠지|Chiikawa Crepe Lottery|吉伊卡哇可丽饼抽奖
ちいかわ ピース！なみんなのアクリルスタンド（全8種）|치이카와 브이! 아크릴 스탠드 (8종)|Chiikawa Peace! Acrylic Stand (8 types)|吉伊卡哇比耶亚克力立牌（8款）
僕のヒーローアカデミア×ちいかわ ホログラム缶バッジ（全9種）|나의 히어로 아카데미아×치이카와 홀로그램 캔뱃지 (9종)|My Hero Academia × Chiikawa Holographic Badge (9 types)|我的英雄学院×吉伊卡哇镭射吧唧（9款）
僕のヒーローアカデミア×ちいかわ フィギュアマスコット（全3種）|나의 히어로 아카데미아×치이카와 피규어 마스코트 (3종)|My Hero Academia × Chiikawa Figure Mascot (3 types)|我的英雄学院×吉伊卡哇手办挂件（3款）
僕のヒーローアカデミア×ちいかわ アクリルスタンド&キーホルダー（全6種）|나의 히어로 아카데미아×치이카와 아크릴 스탠드·키링 (6종)|My Hero Academia × Chiikawa Acrylic Stand & Keychain (6 types)|我的英雄学院×吉伊卡哇亚克力立牌和钥匙扣（6款）
ちいかわ 超まじかるちいかわ マルチタオル(全6種)|치이카와 초매지컬 멀티 타월 (6종)|Chiikawa Super Magical Multi Towel (6 types)|吉伊卡哇超魔法多用途毛巾（6款）
ちいかわ 超まじかるちいかわ ミニアクリルチャーム（全15種）|치이카와 초매지컬 미니 아크릴 참 (15종)|Chiikawa Super Magical Mini Acrylic Charm (15 types)|吉伊卡哇超魔法迷你亚克力挂件（15款）
ちいかわ 超まじかるちいかわ アクリルスタンド（全11種）|치이카와 초매지컬 아크릴 스탠드 (11종)|Chiikawa Super Magical Acrylic Stand (11 types)|吉伊卡哇超魔法亚克力立牌（11款）
ちいかわ 超まじかるちいかわ むちゃまじかるなソフビフィギュアコレクション （全7種）|치이카와 초매지컬 소프비 피규어 컬렉션 (7종)|Chiikawa Super Magical Soft Vinyl Figure Collection (7 types)|吉伊卡哇超魔法软胶手办系列（7款）
ちいかわ ちいかわレストラン ミニアクリルチャーム （全12種）|치이카와 레스토랑 미니 아크릴 참 (12종)|Chiikawa Restaurant Mini Acrylic Charm (12 types)|吉伊卡哇餐厅迷你亚克力挂件（12款）
ちいかわ ちいかわレストラン おまたせしました！！アクリルスタンド （全9種）|치이카와 레스토랑 기다리셨습니다!! 아크릴 스탠드 (9종)|Chiikawa Restaurant Thanks for Waiting! Acrylic Stand (9 types)|吉伊卡哇餐厅久等了！亚克力立牌（9款）
ちいかわ シーサー祭り!!! アクリルチャーム （全8種）|치이카와 시사 축제 아크릴 참 (8종)|Chiikawa Shisa Festival Acrylic Charm (8 types)|吉伊卡哇狮萨祭亚克力挂件（8款）
ちいかわ まじかるちいかわ ホログラム缶バッジ vol.2（全11種）|치이카와 매지컬 홀로그램 캔뱃지 vol.2 (11종)|Chiikawa Magical Holographic Badge Vol.2 (11 types)|吉伊卡哇魔法镭射吧唧Vol.2（11款）
ちいかわ まじかるちいかわ ミニアクリルチャーム （全9種）|치이카와 매지컬 미니 아크릴 참 (9종)|Chiikawa Magical Mini Acrylic Charm (9 types)|吉伊卡哇魔法迷你亚克力挂件（9款）
ちいかわ 東京みやげ 缶バッジ （全10種）|치이카와 도쿄 기념품 캔뱃지 (10종)|Chiikawa Tokyo Souvenir Badge (10 types)|吉伊卡哇东京伴手礼吧唧（10款）
ちいかわ 東京みやげ おなまえアクリルチャームミニ！ （全10種）|치이카와 도쿄 기념품 이름표 미니 아크릴 참 (10종)|Chiikawa Tokyo Souvenir Mini Name Acrylic Charm (10 types)|吉伊卡哇东京伴手礼迷你姓名亚克力挂件（10款）
ちいかわ 東京みやげ いろんなTOKYO！アクリルスタンド （全10種）|치이카와 도쿄 기념품 다양한 TOKYO 아크릴 스탠드 (10종)|Chiikawa Tokyo Souvenir Various TOKYO Acrylic Stand (10 types)|吉伊卡哇东京伴手礼多彩TOKYO亚克力立牌（10款）
ちいかわ まじかるちいかわ ホログラム缶バッジ（11種）|치이카와 매지컬 홀로그램 캔뱃지 (11종)|Chiikawa Magical Holographic Badge (11 types)|吉伊卡哇魔法镭射吧唧（11款）
ちいかわ まじかるちいかわ アクリルスタンド （全15種）|치이카와 매지컬 아크릴 스탠드 (15종)|Chiikawa Magical Acrylic Stand (15 types)|吉伊卡哇魔法亚克力立牌（15款）
ちいかわ お出かけ楽しみ!な アクリルスタンド（全8種）|치이카와 즐거운 외출 아크릴 스탠드 (8종)|Chiikawa Fun Outing Acrylic Stand (8 types)|吉伊卡哇开心出门亚克力立牌（8款）
ちいかわ 超まじかるちいかわ ホログラム缶バッジ（全10種）|치이카와 초매지컬 홀로그램 캔뱃지 (10종)|Chiikawa Super Magical Holographic Badge (10 types)|吉伊卡哇超魔法镭射吧唧（10款）
ちいかわ ちいかわレストラン HOTなミニアクリルチャーム （全8種）|치이카와 레스토랑 HOT 미니 아크릴 참 (8종)|Chiikawa Restaurant HOT Mini Acrylic Charm (8 types)|吉伊卡哇餐厅HOT迷你亚克力挂件（8款）
ちいかわ ちいかわ寿司 缶バッジ （全10種）|치이카와 초밥 캔뱃지 (10종)|Chiikawa Sushi Can Badge (10 types)|吉伊卡哇寿司吧唧（10款）
ちいかわ ちいかわ寿司 お寿司になっちゃった・・・ぬいぐるみ（全8種）|치이카와 초밥이 돼버렸어 인형 (8종)|Chiikawa Sushi Plush (8 types)|吉伊卡哇变成寿司毛绒玩偶（8款）
ちいかわ ちいかわ寿司 アクリルスタンド（全9種）|치이카와 초밥 아크릴 스탠드 (9종)|Chiikawa Sushi Acrylic Stand (9 types)|吉伊卡哇寿司亚克力立牌（9款）
ちいかわ まじかるちいかわ ステンドグラス風アクリルバッジ （全8種）|치이카와 매지컬 스테인드글라스풍 아크릴 뱃지 (8종)|Chiikawa Magical Stained Glass Acrylic Badge (8 types)|吉伊卡哇魔法彩窗风亚克力徽章（8款）
ちいかわ まじかるちいかわ おかおマット缶バッジ （全11種）|치이카와 매지컬 얼굴 무광 캔뱃지 (11종)|Chiikawa Magical Face Matte Can Badge (11 types)|吉伊卡哇魔法脸部磨砂吧唧（11款）
ちいかわ なんかおいしーネ!!アクスタにもなるアクキー（全14種）|치이카와 왠지 맛있네!! 아크릴 스탠드 겸 키링 (14종)|Chiikawa So Tasty! Acrylic Stand Keychain (14 types)|吉伊卡哇好好吃！亚克力立牌钥匙扣（14款）
ちいかわ てんし♡あくま ミニラメアクリルチャーム （全6種）|치이카와 천사♡악마 미니 반짝이 아크릴 참 (6종)|Chiikawa Angel & Devil Mini Glitter Acrylic Charm (6 types)|吉伊卡哇天使♡恶魔迷你闪粉亚克力挂件（6款）
ちいかわ Chiikawa Baby アクリルスタンド（全9種）|치이카와 베이비 아크릴 스탠드 (9종)|Chiikawa Baby Acrylic Stand (9 types)|吉伊卡哇宝宝亚克力立牌（9款）
エニマイくじ ちいかわ|애니마이 쿠지 치이카와|AnyMy Kuji Chiikawa|AnyMy吉伊卡哇抽奖
エニマイくじ ちいかわ ～ゆきだるまになっちゃった！～|애니마이 쿠지 치이카와 눈사람이 돼버렸어!|AnyMy Kuji Chiikawa Turned into Snowmen!|AnyMy吉伊卡哇变成雪人了！
エニマイくじ ちいかわ ～ちいかわと夏の思い出～|애니마이 쿠지 치이카와와 여름의 추억|AnyMy Kuji Chiikawa Summer Memories|AnyMy吉伊卡哇夏日回忆
''')

VARIANTS = triples('''
ちいかわ|치이카와|Chiikawa|吉伊卡哇
ハチワレ|하치와레|Hachiware|小八
うさぎ|우사기|Usagi|乌萨奇
モモンガ|모몽가|Momonga|飞鼠
くりまんじゅう|쿠리만쥬|Kurimanju|栗子馒头
ラッコ|랏코|Rakko|海獭
シーサー|시사|Shisa|狮萨
古本屋|헌책방|Kani|古本屋
あのこ|그 아이|Anoko|那孩子
カブトムシ|장수풍뎅이|Kabutomushi|独角仙
オデ|오데|Ode|欧德
ピース|브이|Peace Sign|比耶
腕組み|팔짱 낀 모습|Arms Crossed|双手抱胸
ジャンプ|점프|Jump|跳跃
ウラララ|우라라라|Urarara|乌拉拉
垂れ耳|늘어진 귀|Droopy Ears|垂耳
罠|함정|Trap|陷阱
蔦|덩굴|Ivy|藤蔓
どんぐりDJ|도토리 DJ|Acorn DJ|橡子DJ
カヌレ|까눌레|Canelé|可露丽
ハサミ|가위|Scissors|剪刀
ピザまん|피자 호빵|Pizza Bun|披萨包
トンカチ|망치|Hammer|锤子
ぐ〜|구우~|Guu~|咕～
ほかッ...|따끈...|Warm...|暖乎乎…
フーッ...|후우...|Phew...|呼…
ヤハ|야하|Yaha|呀哈
ハァ！？|하아!?|Huh?!|哈？！
ヤダッ|싫어!|No!|不要！
撮るよーッ!!!|찍을게!!!|Taking a Photo!!!|拍照啦！！！
下剋上|하극상|Rebellion|下克上
…ってコト！？|…라는 거!?|…You Mean?!|…是这样？！
ザザァァッ|쏴아아|Splash|哗啦啦
全滅しちゃう～|전멸하겠어~|We'll Be Wiped Out~|要团灭啦～
汁はねガード|국물 튐 방지|Splash Guard|防溅挡板
ピーマンの肉詰め|피망 고기 속채움|Stuffed Green Pepper|青椒酿肉
いつもの姿|평소 모습|Usual Look|平时的样子
生え変わり|털갈이|Shedding Fur|换毛
スポーツ刈り|스포츠 머리|Crew Cut|平头
神様？|신님?|God?|神明？
つん|툭|Poke|戳戳
フー|후우|Phew|呼
ふつうのおかお|평범한 얼굴|Normal Face|普通脸
ッパーン!!|빠앙!!|Bang!!|啪！！
あくび|하품|Yawn|打哈欠
さくら|벚꽃|Cherry Blossom|樱花
キラキラ|반짝반짝|Sparkle|闪闪发光
もぐもぐ|우물우물|Munch Munch|嚼嚼
オロ...|당황...|Flustered...|慌张…
やったゾ!!|해냈다!!|I Did It!!|成功啦！！
超BIG寄り添いぬいぐるみ|초대형 꼭 붙어있는 인형|Super BIG Snuggling Plush|超大依偎毛绒玩偶
抱っこサイズぬいぐるみ|안기 좋은 크기 인형|Huggable Plush|抱抱毛绒玩偶
おかおショルダーバッグ|얼굴 숄더백|Face Shoulder Bag|脸部单肩包
アイキャッチ|아이캐치|Eyecatch|过场画面
エンディングダンス３|엔딩댄스 3|Ending Dance 3|片尾舞蹈3
テレビを見る時は|TV를 볼 때는|When Watching TV|看电视时
メインビジュアル|메인 비주얼|Main Visual|主视觉
モモンガだけ|모몽가만|Momonga Only|只有飞鼠
ちいかわのステッキ|치이카와 지팡이|Chiikawa Wand|吉伊卡哇魔杖
ハチワレのステッキ|하치와레 지팡이|Hachiware Wand|小八魔杖
ちっちゃいおかおのうさぎ|작은 얼굴 우사기|Usagi Little Face|乌萨奇小脸
ちっちゃいおかおのちいかわ|작은 얼굴 치이카와|Chiikawa Little Face|吉伊卡哇小脸
ちっちゃいおかおのハチワレ|작은 얼굴 하치와레|Hachiware Little Face|小八小脸
ちっちゃいおかお|작은 얼굴|Little Face|小脸
悪いバージョンのうさぎ|나쁜 버전 우사기|Evil Version Usagi|坏坏版乌萨奇
悪いバージョンのちいかわ|나쁜 버전 치이카와|Evil Version Chiikawa|坏坏版吉伊卡哇
悪いバージョンのハチワレ|나쁜 버전 하치와레|Evil Version Hachiware|坏坏版小八
ピンポーン|딩동|Ding Dong|叮咚
配膳ロボット|서빙 로봇|Serving Robot|送餐机器人
シーサーまつり|시사 축제|Shisa Festival|狮萨祭
大集合！|대집합!|Everyone Together!|大集合！
みんな|모두|Everyone|大家
捕まった|붙잡혔다|Caught|被抓住了
捕まっちゃった|붙잡혀 버렸다|Got Caught|被抓住啦
パワーを分けてッ!!|힘을 나눠 줘!!|Share Your Power!!|分我力量！！
鎧さん|갑옷 아저씨|Armored Person|盔甲人
鎧さんたち|갑옷 아저씨들|Armored People|盔甲人们
ちいかわとハチワレ|치이카와와 하치와레|Chiikawa & Hachiware|吉伊卡哇和小八
ハチワレとラッコ|하치와레와 랏코|Hachiware & Rakko|小八和海獭
HOTなうさぎ|HOT 우사기|HOT Usagi|HOT乌萨奇
HOTなちいかわ|HOT 치이카와|HOT Chiikawa|HOT吉伊卡哇
HOTなハチワレ|HOT 하치와레|HOT Hachiware|HOT小八
落書き|낙서|Doodle|涂鸦
オーラ占い|오라 점|Aura Fortune|气场占卜
くりまんじゅう いなり|쿠리만쥬 유부초밥|Kurimanju Inari Sushi|栗子馒头稻荷寿司
ちいかわ 中トロ|치이카와 중뱃살 참치|Chiikawa Medium Fatty Tuna|吉伊卡哇中腹金枪鱼
うさぎ／たまご|우사기 달걀초밥|Usagi Egg Sushi|乌萨奇玉子寿司
くりまんじゅう／あなご|쿠리만쥬 붕장어초밥|Kurimanju Conger Eel Sushi|栗子馒头星鳗寿司
ちいかわ／マグロ|치이카와 참치초밥|Chiikawa Tuna Sushi|吉伊卡哇金枪鱼寿司
シーサー／サーモン|시사 연어초밥|Shisa Salmon Sushi|狮萨三文鱼寿司
ハチワレ／しめさば|하치와레 고등어초밥|Hachiware Cured Mackerel Sushi|小八醋鲭鱼寿司
モモンガ／えんがわ|모몽가 광어 지느러미초밥|Momonga Flounder Fin Sushi|飞鼠比目鱼鳍边寿司
ラッコ／大トロ|랏코 참치 대뱃살초밥|Rakko Fatty Tuna Sushi|海獭大腹金枪鱼寿司
古本屋／カニ|헌책방 게초밥|Kani Crab Sushi|古本屋蟹肉寿司
うさぎ いくら|우사기 연어알|Usagi Salmon Roe|乌萨奇鲑鱼籽
うさぎ 茶|우사기 차|Usagi Tea|乌萨奇茶
オデとゴブリン|오데와 고블린|Ode and Goblins|欧德和哥布林
うさぎとカレー|우사기와 카레|Usagi and Curry|乌萨奇与咖喱
トースト|토스트|Toast|吐司
ハチワレとおいなり|하치와레와 유부초밥|Hachiware and Inari|小八与稻荷寿司
ハチワレとかき氷|하치와레와 빙수|Hachiware and Shaved Ice|小八与刨冰
プレートごはん|플레이트 식사|Plate Meal|盘装饭
マロングラッセ|마롱글라세|Marron Glacé|糖渍栗子
ぬいぐるみ（ちいかわ）|치이카와 인형|Chiikawa Plush|吉伊卡哇毛绒玩偶
ぬいぐるみ（ハチワレ）|하치와레 인형|Hachiware Plush|小八毛绒玩偶
ぬいぐるみ（うさぎ）|우사기 인형|Usagi Plush|乌萨奇毛绒玩偶
ぬいぐるみキーホルダー|인형 키링|Plush Keychain|毛绒钥匙扣
選べるクリスマスグッズ（オーナメント3種）|크리스마스 굿즈 오너먼트 (3종)|Christmas Ornaments (3 types)|圣诞挂饰（3款）
選べるクリスマスグッズ（キャンドルセット1種）|크리스마스 캔들 세트|Christmas Candle Set|圣诞蜡烛套装
選べるクリスマスグッズ（ウッドツリー）|크리스마스 나무 트리|Christmas Wooden Tree|圣诞木制树
選べるクリスマスグッズ（プレートセット1種）|크리스마스 접시 세트|Christmas Plate Set|圣诞盘子套装
スノードーム|스노우볼|Snow Globe|雪球摆件
クッション|쿠션|Cushion|抱枕
ポーチ|파우치|Pouch|收纳包
マスコット|마스코트|Mascot|吉祥物挂件
オーナメント|오너먼트|Ornament|挂饰
マグカップ|머그컵|Mug|马克杯
ルームライト|룸라이트|Room Light|室内灯
''')

MANUAL = {
    647: ('B상 BIG 오징어 쿠션 (우사기)', 'B Prize BIG Squid Cushion (Usagi)', 'B赏 大号鱿鱼抱枕（乌萨奇）'),
    655: ('B상 페이스 쿠션 (우라라라)', 'B Prize Face Cushion (Urarara)', 'B赏 脸部抱枕（乌拉拉）'),
    656: ('B상 페이스 쿠션 (늘어진 귀)', 'B Prize Face Cushion (Droopy Ears)', 'B赏 脸部抱枕（垂耳）'),
    657: ('C상 인형 포셰트 (함정)', 'C Prize Plush Pochette (Trap)', 'C赏 毛绒随身小包（陷阱）'),
    20562: ('C상 인형 포셰트 (덩굴)', 'C Prize Plush Pochette (Ivy)', 'C赏 毛绒随身小包（藤蔓）'),
    664: ('C상 얼굴 쿠션 (평범한 얼굴)', 'C Prize Face Cushion (Normal Face)', 'C赏 脸部抱枕（普通脸）'),
    665: ('C상 얼굴 쿠션 (빠앙!!)', 'C Prize Face Cushion (Bang!!)', 'C赏 脸部抱枕（啪！！）'),
    680: ('B상 페이스 쿠션 (하극상)', 'B Prize Face Cushion (Rebellion)', 'B赏 脸部抱枕（下克上）'),
    681: ('B상 페이스 쿠션 (...라는 거?)', 'B Prize Face Cushion (You Mean…?)', 'B赏 脸部抱枕（…是这样？！）'),
}
MARKET = [
    ('마스코트', 'Mascot', '吉祥物挂件'), ('보상 ②', 'Reward ②', '奖励②'),
    ('보상 ①', 'Reward ①', '奖励①'), ('박스 전종 구매', 'Complete Box Set', '整盒购买'),
    ('인형', 'Plush', '毛绒玩偶'), ('치이카와 레스토랑', 'Chiikawa Restaurant', '吉伊卡哇餐厅'),
    ('치이카와 베이커리', 'Chiikawa Bakery', '吉伊卡哇面包店'),
    ('매지컬 치이카와·초매지컬 치이카와', 'Magical & Super Magical Chiikawa', '魔法与超魔法吉伊卡哇'),
]
for index, (ko, en, zh) in enumerate(MARKET, 4350):
    MANUAL[index] = (f'치이카와 선택형 기프트 ({ko}) [배송비 포함]', f'Chiikawa Selectable Gift ({en}) [Shipping Included]', f'吉伊卡哇可选礼品（{zh}，含运费）')

MOVIC = {
    17879: ('단간론파 1 희망의 학원과 절망의 고교생 복제 원화 (주문 제작)', 'Danganronpa 1 Trigger Happy Havoc Reproduction Artwork (Made to Order)', '弹丸论破1 希望的学园与绝望的高中生 复制原画（定制）'),
    17880: ('슈퍼 단간론파 2 안녕 절망학원 복제 원화 (주문 제작)', 'Danganronpa 2 Goodbye Despair Reproduction Artwork (Made to Order)', '超级弹丸论破2 再见绝望学园 复制原画（定制）'),
    17881: ('뉴 단간론파 V3 모두의 살인 신학기 복제 원화 (주문 제작)', 'Danganronpa V3 Killing Harmony Reproduction Artwork (Made to Order)', '新弹丸论破V3 大家的自相残杀新学期 复制原画（定制）'),
    17882: ('단간론파 메모리얼 클리어 카드 컬렉션', 'Danganronpa Memorial Clear Card Collection', '弹丸论破纪念透明卡片系列'),
    17883: ('단간론파 1 플레이크 스티커', 'Danganronpa 1 Flake Stickers', '弹丸论破1片状贴纸'),
    17884: ('슈퍼 단간론파 2 플레이크 스티커', 'Danganronpa 2 Flake Stickers', '超级弹丸论破2片状贴纸'),
    17885: ('뉴 단간론파 V3 플레이크 스티커', 'Danganronpa V3 Flake Stickers', '新弹丸论破V3片状贴纸'),
    17886: ('단간론파 1 페타 컬렉션', 'Danganronpa 1 Peta Collection', '弹丸论破1 Peta系列'),
    17887: ('슈퍼 단간론파 2 페타 컬렉션', 'Danganronpa 2 Peta Collection', '超级弹丸论破2 Peta系列'),
    17888: ('뉴 단간론파 V3 페타 컬렉션', 'Danganronpa V3 Peta Collection', '新弹丸论破V3 Peta系列'),
    17901: ('단간론파 캐릭터 캔뱃지 컬렉션', 'Danganronpa Character Badge Collection', '弹丸论破角色吧唧系列'),
    17902: ('단간론파 제트스트림 볼펜 (나에기 마코토)', 'Danganronpa Jetstream Pen (Makoto Naegi)', '弹丸论破Jetstream圆珠笔（苗木诚）'),
    17903: ('슈퍼 단간론파 2 제트스트림 볼펜 (히나타 하지메)', 'Danganronpa 2 Jetstream Pen (Hajime Hinata)', '超级弹丸论破2 Jetstream圆珠笔（日向创）'),
    17904: ('뉴 단간론파 V3 제트스트림 볼펜 (아카마츠 카에데)', 'Danganronpa V3 Jetstream Pen (Kaede Akamatsu)', '新弹丸论破V3 Jetstream圆珠笔（赤松枫）'),
    17905: ('단간론파 1 납작 파우치', 'Danganronpa 1 Flat Pouch', '弹丸论破1扁平收纳包'),
    17906: ('슈퍼 단간론파 2 납작 파우치', 'Danganronpa 2 Flat Pouch', '超级弹丸论破2扁平收纳包'),
    17907: ('뉴 단간론파 V3 납작 파우치', 'Danganronpa V3 Flat Pouch', '新弹丸论破V3扁平收纳包'),
    17908: ('단간론파 리플렉터 A', 'Danganronpa Reflector A', '弹丸论破反光挂件A'),
    17909: ('단간론파 리플렉터 B', 'Danganronpa Reflector B', '弹丸论破反光挂件B'),
    17910: ('단간론파 모노쿠마 메달', 'Danganronpa Monokuma Medal', '弹丸论破黑白熊奖章'),
    17911: ('단간론파 파샤코레 (전 48종)', 'Danganronpa Pashacolle (48 types)', '弹丸论破拍立得卡（48款）'),
}
MANUAL.update(MOVIC)
MANUAL.update({
    1181: ('쵸코노세 프리미엄 피규어 하츠네 미쿠', 'Chokonose Premium Figure Hatsune Miku', '初音未来坐姿高级手办'),
    1182: ('쵸코노세 프리미엄 피규어 벚꽃 미쿠', 'Chokonose Premium Figure Sakura Miku', '樱花未来坐姿高级手办'),
    1242: ('그란디스타 망가 디멘션 올마이트', 'Grandista Manga Dimensions All Might', 'Grandista 动漫色版欧尔麦特'),
    1251: ('GLITTER & GLAMOURS II 하도 네지레', 'GLITTER & GLAMOURS II Nejire Hado', 'GLITTER & GLAMOURS II 波动螺卷'),
    13725: ('이치방쿠지 귀멸의 칼날 귀살의 뜻 / C상 / LAYER SCAPE 피규어 토미오카 기유', 'Ichiban Kuji Demon Slayer Demon Slaying Resolve / C Prize / Giyu Tomioka LAYER SCAPE Figure', '一番赏 鬼灭之刃 鬼杀之志 / C赏 / 富冈义勇 LAYER SCAPE 手办'),
    12651: ('이치방쿠지 기동전사 건담 철혈의 오펀스 / 라스트원상 / 건담 발바토스 BUSTISAN (와시오 나오히로 어레인지 컬러)', 'Ichiban Kuji Mobile Suit Gundam Iron-Blooded Orphans / Last One Prize / Gundam Barbatos BUSTISAN (Naohiro Washio Arrange Color)', '一番赏 机动战士高达 铁血的奥尔芬斯 / 最后赏 / 巴巴托斯高达 BUSTISAN（鹫尾直广配色版）'),
    13385: ('이치방쿠지 다마고치 레이와에서 발견! 그 시절의 방과 다마고치 / A상 / 반짝반짝 레인보우 Original Tamagotchi', 'Ichiban Kuji Tamagotchi Rediscovered in Reiwa! / A Prize / Sparkling Rainbow Original Tamagotchi', '一番赏 拓麻歌子 令和发现！那时的房间与拓麻歌子 / A赏 / 闪亮彩虹 Original Tamagotchi'),
    2970: ('치이카와 바르산 벌레퇴치 걸이·거치형 (우사기)', 'Chiikawa Varsan Insect Repellent Hanging & Standing Type (Usagi)', '吉伊卡哇Varsan驱虫剂挂式及立式（乌萨奇）'),
    2972: ('치이카와 바르산 벌레퇴치 걸이·거치형 (치이카와)', 'Chiikawa Varsan Insect Repellent Hanging & Standing Type (Chiikawa)', '吉伊卡哇Varsan驱虫剂挂式及立式（吉伊卡哇）'),
    191: ('나가노 FRIENDS 마스코트 (초로기)', 'Nagano Friends Mascot (Chorogi)', 'Nagano Friends吉祥物挂件（宝塔菜）'),
    269: ('치이카와 카와고에점 한정 고구마 인형 (치이카와)', 'Chiikawa Kawagoe Exclusive Sweet Potato Plush (Chiikawa)', '吉伊卡哇川越店限定红薯毛绒玩偶（吉伊卡哇）'),
    270: ('치이카와 카와고에점 한정 고구마 인형 (하치와레)', 'Chiikawa Kawagoe Exclusive Sweet Potato Plush (Hachiware)', '吉伊卡哇川越店限定红薯毛绒玩偶（小八）'),
    389: ('나가노 캐릭터즈 메쉬 숄더백 (카키 / 두더지)', 'Nagano Characters Mesh Shoulder Bag (Khaki / Mole)', 'Nagano角色网布单肩包（卡其色／鼹鼠）'),
})
for index, (ko, en, zh) in enumerate([('쿠리만쥬', 'Kurimanju', '栗子馒头'), ('랏코', 'Rakko', '海獭'), ('시사', 'Shisa', '狮萨'), ('모몽가', 'Momonga', '飞鼠')], 771):
    MANUAL[index] = (f'치이카와 반점 라이라이 쁘띠 미니 마스코트 ({ko})', f'Chiikawa Chinese Restaurant Rai Rai Petite Mini Mascot ({en})', f'吉伊卡哇饭店来来迷你挂件（{zh}）')


def normalize(text):
    return re.sub(r'\s+', '', unicodedata.normalize('NFKC', text))


CAMPAIGN_KEYS = {normalize(k): v for k, v in CAMPAIGNS.items()}
VARIANT_PREFIX = re.compile(r'^(?:([A-Z](?:-\d+)?)賞?\s+|(?:缶バッジ|バッジ|アクスタ|フィギュア|アクリル|タオル|チャーム|ソフビ|ぬい)\s+)')


def rank_names(rank):
    rank = unicodedata.normalize('NFKC', rank).strip()
    match = re.fullmatch(r'([A-Z](?:-\d+)?)\s*賞?', rank)
    if match:
        rank = match.group(1)
        return (f'{rank}상', f'{rank} Prize', f'{rank}赏')
    if re.search('ラスト|Last|라스트', rank, re.I):
        return ('라스트원상', 'Last One Prize', '最后赏')
    if re.search('ダブル|Double|더블', rank, re.I):
        return ('더블찬스', 'Double Chance', '双重机会')
    return None


def add_alias(row, value):
    if value and value not in row.get('name_aliases', []):
        row.setdefault('name_aliases', []).append(value)


def set_manual(row, names):
    for field, name in zip(LANGS, names):
        if row.get(field) != name:
            row[field] = name
        if field in row.get('machine_translated_names', []):
            row['machine_translated_names'].remove(field)


def fix_kuji(row, original):
    source = original['name_ko']
    if ' - ' not in source:
        return
    campaign, variant = source.split(' - ', 1)
    reissue = campaign.startswith('【追加販売】')
    lookup = campaign.removeprefix('【追加販売】')
    campaign_names = CAMPAIGN_KEYS.get(normalize(lookup))
    if not campaign_names:
        return
    if reissue:
        campaign_names = tuple(prefix + title for prefix, title in zip(('[추가 판매] ', '[Additional Sale] ', '【追加销售】'), campaign_names))
    prefix = VARIANT_PREFIX.match(variant)
    label = variant[prefix.end():] if prefix else variant
    rank = rank_names(prefix.group(1)) if prefix and prefix.group(1) else None
    exact = VARIANTS.get(label)
    for index, field in enumerate(LANGS):
        prior = row.get(field, '')
        old_variant = prior.split(' - ', 1)[-1]
        if exact:
            variant_name = (rank[index] + ' ' if rank else '') + exact[index]
        elif rank:
            variant_name = re.sub(r'^\s*[A-Z](?:-\d+)?(?:\s*\S{1,8})?\s+', '', old_variant, count=1).strip()
            variant_name = f'{rank[index]} {variant_name or label}'
        else:
            variant_name = old_variant
        row[field] = f'{campaign_names[index]} - {variant_name}'
    if exact:
        row['machine_translated_names'] = [field for field in row.get('machine_translated_names', []) if field not in LANGS]
    add_alias(row, original.get('name_ja'))
    row['name_ja'] = source
    row['series_name'] = campaign_names[0]


def fix_ichiban(row, original):
    parts = original['name_ko'].split(' / ')
    if len(parts) != 4:
        return
    rank = rank_names(parts[1])
    for index, field in enumerate(LANGS):
        localized = row.get(field, '').split(' / ')
        if len(localized) != 4:
            continue
        if rank:
            localized[1] = rank[index]
        if parts[3] in ('기타', '혼합'):
            localized[3] = (('기타', 'Other', '其他') if parts[3] == '기타' else ('혼합', 'Assorted', '混合'))[index]
        elif field == 'name_ko':
            localized[3] = parts[3]
        row[field] = ' / '.join(localized)


def clean(value):
    value = unicodedata.normalize('NFC', value)
    value = re.sub(r'<(?:unk|pad|s|/s)>', '', value, flags=re.I)
    value = re.sub(r'(\b\w+(?:\s+\w+){0,3})(?:\s+\1){2,}', r'\1', value, flags=re.I)
    value = re.sub(r'([ㅋㅎᄏᄒ])\1{5,}', r'\1\1', value)
    return re.sub(r'\s+', ' ', value).strip()


def fix_repeated_names(row, original):
    repeat = re.compile(r'(?<!\S)(\S+)(?:\s+\1){3,}(?!\S)')
    character_zh = {'치이카와': '吉伊卡哇', '하치와레': '小八', '우사기': '乌萨奇',
                    '모몽가': '飞鼠', '쿠리만쥬': '栗子馒头', '랏코': '海獭', '시사': '狮萨'}
    name = original['name_ko']
    # Repair repeated output from a few particularly ambiguous concrete titles.
    if '플라워 가든' in name:
        kind = '筷子架' if '젓가락 받침' in name else '筷子' if '젓가락' in name else '陶瓷勺' if '스푼' in name else None
        if kind and row.get('character_name') in character_zh:
            row['name_zh'] = f'吉伊卡哇花园{kind}（{character_zh[row["character_name"]]}）'
    if row['catalog_index'] in (6124, 6126, 6128):
        color = {6124: '奶油色', 6126: '浅灰色', 6128: '黑色'}[row['catalog_index']]
        row['name_zh'] = f'吉伊卡哇 × CONVERSE ALL STAR LIGHT PLTS PT HI（{color}，不可与其他商品同购）'
    for field in LANGS:
        value = row[field]
        if repeat.search(value):
            # Collapse hallucinated repeated phrases, retaining the distinct source
            # name separately for lookup and the original-name preview.
            while repeat.search(value):
                value = repeat.sub(r'\1', value)
            row[field] = value


def main():
    from opencc import OpenCC
    original_path = min(PRIVATE.glob('catalog_before_localization_*.json'), key=lambda p: p.stat().st_mtime)
    originals = {row['catalog_index']: row for row in json.loads(original_path.read_text(encoding='utf-8'))['items']}
    payload = json.loads(CATALOG.read_text(encoding='utf-8'))
    rows = payload['items']
    simplified, traditional = OpenCC('t2s'), OpenCC('s2t')
    for row in rows:
        original = originals[row['catalog_index']]
        if row['catalog_index'] in MANUAL:
            add_alias(row, original.get('name_ko'))
            set_manual(row, MANUAL[row['catalog_index']])
            if row['catalog_index'] in (2970, 2972):
                character = 'うさぎ' if row['catalog_index'] == 2970 else 'ちいかわ'
                row['name_ja'] = f'ちいかわ バルサン 虫よけ 吊り下げ・置き型（{character}）'
        elif original.get('source_store') in ('치이카와 온라인 쿠지', 'AnyMy'):
            fix_kuji(row, original)
        elif original.get('source_store') == '이치방쿠지':
            fix_ichiban(row, original)
        for field in (*LANGS, 'name_ja'):
            row[field] = clean(row[field])
        row['name_zh'] = simplified.convert(row['name_zh'])
        fix_repeated_names(row, original)
        row['name_zh_hant'] = traditional.convert(row['name_zh'])
        repair_hangul_fragments(row, traditional)
        if not row.get('machine_translated_names'):
            row.pop('machine_translated_names', None)
    refine_primary_images(rows)
    ts = dt.datetime.now(dt.timezone.utc).replace(microsecond=0).isoformat().replace('+00:00', 'Z')
    meta = build_public_catalog_meta(rows, fields=CATALOG_FIELDS, generated_at=ts)
    payload['meta'] = meta
    CATALOG.write_text(json.dumps(payload, ensure_ascii=False, separators=(',', ':')) + '\n', encoding='utf-8')
    (ROOT / 'data/catalog_public_meta.json').write_text(json.dumps(meta, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    print('Refined', len(rows), 'products')


def refine_primary_images(rows):
    """Use two individually checked images and flag the remaining shared photos."""
    from collections import defaultdict
    from shutil import copyfile
    import requests
    from cache_catalog_images import _cache_name, _optimize_image_bytes

    by_id = {row['catalog_index']: row for row in rows}
    primary = {
        1182: ('https://info.miku.sega.jp/wp-content/uploads/2019/04/D101951_01.jpg',
               'https://info.miku.sega.jp/14389', None),
        1242: ('https://figuya-media.com/cdn-cgi/image/width=1600,quality=85,format=auto,fit=scale-down/uploads/store/aae41bca057660194c006c113edac88f.jpg',
               'https://figuya.com/en/products/all-might-grandista-manga-dimensions-17589-en', '4983164161144'),
    }
    for catalog_id, (url, source, barcode) in primary.items():
        row = by_id[catalog_id]
        target = ROOT / 'assets/catalog_images' / _cache_name(url)
        if not target.is_file():
            response = requests.get(url, headers={'User-Agent': 'Mozilla/5.0'}, timeout=25)
            response.raise_for_status()
            success, error = _optimize_image_bytes(response.content, target, 960, 90)
            if not success:
                raise ValueError(f'Image {catalog_id}: {error}')
        deployed = ROOT / 'assets' / target.relative_to(ROOT)
        deployed.parent.mkdir(parents=True, exist_ok=True)
        copyfile(target, deployed)
        row['image_url'] = url
        row['local_image_path'] = target.relative_to(ROOT).as_posix()
        row['source_url'] = source
        row['image_role'] = 'product'
        if barcode:
            row['barcode'] = barcode

    groups = defaultdict(list)
    for row in rows:
        if row.get('local_image_path'):
            groups[row['local_image_path']].append(row)
    # Visually reviewed images showing a specific character, despite being shared.
    confirmed = {1181, 1251, 1317, 1506, 1562, 1565, 1182, 1242}
    mismatched = {966, 1189, 1278, 1279, 1315, 1507, 1563, 1566, 1611, 1612, 1613, 1930, 1931, 1932}
    for group in groups.values():
        if len({row.get('character_name') for row in group}) < 2:
            continue
        for row in group:
            catalog_id = row['catalog_index']
            row['image_role'] = ('product' if catalog_id in confirmed else
                                 'unverified' if catalog_id in mismatched else 'reference')
    report = {
        'replaced': list(primary),
        'reference': [row['catalog_index'] for row in rows if row.get('image_role') == 'reference'],
        'unverified': [row['catalog_index'] for row in rows if row.get('image_role') == 'unverified'],
    }
    (PRIVATE / 'catalog_primary_image_review_result.json').write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding='utf-8')
    print('Image roles:', {key: len(ids) for key, ids in report.items()})


if __name__ == '__main__':
    main()
