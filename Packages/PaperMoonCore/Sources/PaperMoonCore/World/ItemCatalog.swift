import Foundation

/// 손에 쥐는 물건들. 이름과 설명은 화면의 인벤토리와 획득 대사에 함께 쓰인다.
enum ItemCatalog {
    static let all: [Item] = [
        Item(id: .keyShardOval, name: "달걀 모양 열쇠 조각", glyph: "🗝", note: "한쪽 끝이 달걀처럼 둥글게 깎인 열쇠 조각."),
        Item(id: .keyShardTooth, name: "톱니 열쇠 조각", glyph: "🦷", note: "톱니처럼 이가 패인 열쇠 조각. 다른 조각과 맞물릴 것 같다."),
        Item(id: .brokenKey, name: "부러진 열쇠", glyph: "🔑", note: "두 조각을 맞댔지만 틈이 벌어져 있다."),
        Item(id: .glueBottle, name: "접착제 통", glyph: "🧴", note: "뚜껑이 굳어 꾹 눌러야 열리는 접착제."),
        Item(id: .mendedKey, name: "이어 붙인 열쇠", glyph: "🔐", note: "접착제로 튼튼하게 이어 붙인 열쇠."),

        Item(id: .seed, name: "반짝이는 씨앗", glyph: "🌰", note: "손바닥에서 작게 맥박치는 씨앗."),
        Item(id: .wateringCan, name: "낡은 물뿌리개", glyph: "🚿", note: "안이 비어 있는 물뿌리개."),
        Item(id: .emptyJar, name: "맑은 유리병", glyph: "🫙", note: "뚜껑이 달린 유리병. 무언가 담으면 빛날 것 같다."),
        Item(id: .firefly, name: "반딧불이", glyph: "✨", note: "손끝에서 따뜻하게 반짝이는 불빛."),
        Item(id: .lantern, name: "반딧불이 랜턴", glyph: "🏮", note: "유리병 가득 반딧불이 빛이 찬 랜턴."),
        Item(id: .paperMoonShard, name: "종이달 조각", glyph: "🌙", note: "잘린 종이달의 가장자리 조각."),

        Item(id: .windKey, name: "태엽 열쇠", glyph: "🔧", note: "손때가 묻어 반들반들한 태엽 열쇠."),
        Item(id: .gear, name: "작은 톱니바퀴", glyph: "⚙️", note: "이빨이 고른 작은 톱니바퀴."),
        Item(id: .clockPart, name: "시계 부품", glyph: "🧰", note: "태엽 열쇠와 톱니를 맞물려 만든 부품."),

        // 1장면 · 종이접기와 등불
        Item(id: .paperSheet, name: "종이 도면", glyph: "📜", note: "반으로 접힌 자국이 남은 크림색 종이 한 장."),
        Item(id: .paperMoonLamp, name: "종이달 등불", glyph: "🏮", note: "접어서 만든 달 모양 종이 등불. 아직 심지가 비어 있다."),
        Item(id: .candleStub, name: "짧은 초", glyph: "🕯", note: "쥐구멍 안에서 굴러나온 짧은 초. 심지가 살아 있다."),
        Item(id: .moonLamp, name: "켜진 종이달 등불", glyph: "🌙", note: "초에 불이 붙어 달 모양 종이가 은은하게 빛난다."),

        // 보너스 장면 · 지하실
        Item(id: .vellumPage, name: "양피지 한 장", glyph: "📃", note: "지하실 서랍에 접혀 있던 두꺼운 양피지."),
        Item(id: .oilLamp, name: "기름등잔", glyph: "🪔", note: "벽 고리에 걸려 있던 작은 기름등잔. 심지에 기름이 남아 있다."),
        Item(id: .rustyHandle, name: "녹슨 손잡이", glyph: "🔩", note: "철문 손잡이 대신 끼울 수 있을 만한 녹슨 쇠 손잡이."),
        Item(id: .paperBoat, name: "접은 종이배", glyph: "⛵", note: "양피지로 접은 작은 배. 물에 띄우면 잠깐은 뜬다."),
        Item(id: .vaultKey, name: "금고 열쇠", glyph: "🗝", note: "젖은 바닥에서 건져 낸 작고 무거운 열쇠."),

        // 4장면 · 종이 우체국
        Item(id: .letterBundle, name: "묶인 편지 다발", glyph: "✉️", note: "실로 묶인 채 창구에 놓여 있던 편지 다발. 아직 소인이 찍히지 않았다."),
        Item(id: .postmarkStamp, name: "소인 도장", glyph: "🔖", note: "손때가 묻은 소인 도장. 빛에 비추면 글자가 떠오른다."),
        Item(id: .sealedLetter, name: "봉인된 편지", glyph: "💌", note: "소인을 찍어 봉한 편지. 봉한 자리에서 종이달 냄새가 난다."),
        Item(id: .postKey, name: "우편함 열쇠", glyph: "🗝", note: "금고 서랍에 맞는 작은 열쇠. 끝에 우표 모양이 새겨져 있다."),
        Item(id: .pigeonFeather, name: "비둘기 깃털", glyph: "🪶", note: "분류 다락에 떨어진 비둘기 깃털. 아직 따뜻하다."),

        // 5장면 · 달 뒷면의 서재
        Item(id: .moonPage, name: "달의 마지막 장", glyph: "📖", note: "달 뒷면에 붙어 있던 종이 한 장. 접힌 자국이 달 모양이다."),
        Item(id: .inkBottle, name: "잉크병", glyph: "🖋", note: "뚜껑이 반쯤 열린 잉크병. 잉크가 아직 마르지 않았다."),
        Item(id: .starInk, name: "별빛 잉크", glyph: "🌌", note: "달의 마지막 장에 잉크를 풀면 별빛이 글자 사이로 흐른다."),
        Item(id: .silverThread, name: "은실", glyph: "🧵", note: "은빛으로 반짝이는 실. 끊어지지 않고 끝이 저절로 감긴다."),
        Item(id: .moonNeedle, name: "달바늘", glyph: "🪡", note: "별 지수 다이얼 뒤에서 나온 바늘. 달 모양 귀가 달려 있다."),
        Item(id: .boundBook, name: "매듭지은 책", glyph: "📚", note: "별빛 잉크와 은실로 매듭지은 얇은 책. 펼치면 달이 한 장씩 넘어간다."),
        Item(id: .wholeMoon, name: "온전한 종이달", glyph: "🌕", note: "매듭지은 책을 달바늘로 꿰어 만든 온전한 종이달.")
    ]
}

/// 아이템 조합 규칙. 순서는 상관없다.
enum ComboCatalog {
    static let all: [Combo] = [
        Combo(
            a: .keyShardOval,
            b: .keyShardTooth,
            result: .brokenKey,
            text: "두 조각을 맞대자 열쇠 모양이 되었다. 하지만 틈이 벌어져 힘을 주면 부러질 것 같다."
        ),
        Combo(
            a: .brokenKey,
            b: .glueBottle,
            result: .mendedKey,
            text: "끈적한 접착제를 틈에 바르자 서서히 굳으며 튼튼한 열쇠가 되었다.",
            flag: Flags.keyMended
        ),
        Combo(
            a: .emptyJar,
            b: .firefly,
            result: .lantern,
            text: "반딧불이를 유리병에 넣자 병이 따뜻한 빛으로 가득 찼다."
        ),
        Combo(
            a: .windKey,
            b: .gear,
            result: .clockPart,
            text: "태엽 열쇠에 작은 톱니를 맞물려 시계 부품을 만들었다."
        ),
        Combo(
            a: .paperMoonLamp,
            b: .candleStub,
            result: .moonLamp,
            text: "종이달 등불의 빈 심지에 짧은 초를 끼우고 불을 붙였다. 종이가 달빛처럼 은은하게 밝아진다.",
            flag: Flags.lampLit
        ),
        Combo(
            a: .letterBundle,
            b: .postmarkStamp,
            result: .sealedLetter,
            text: "편지 다발에 소인을 찍어 봉했다. 봉한 자리에서 종이달 냄새가 났다.",
            flag: Flags.postmarkSeen
        ),
        Combo(
            a: .moonPage,
            b: .inkBottle,
            result: .starInk,
            text: "달의 마지막 장에 잉크를 풀자, 글자 사이로 별빛이 흘렀다.",
            flag: Flags.moonPageTaken
        ),
        Combo(
            a: .starInk,
            b: .silverThread,
            result: .boundBook,
            text: "별빛 잉크와 은실로 얇은 책을 매듭지었다. 펼치면 달이 한 장씩 넘어간다."
        ),
        Combo(
            a: .boundBook,
            b: .moonNeedle,
            result: .wholeMoon,
            text: "달바늘로 책을 꿰자, 책 전체가 둥근 종이달로 접혔다. 손안에 달이 하나 들어왔다."
        )
    ]
}
