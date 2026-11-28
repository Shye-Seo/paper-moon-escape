import Foundation

/// 스테이지 5 · 달 뒷면의 서재
///
/// 우체국 금고에서 올라온 종이 계단 끝, 달의 뒷면에 놓인 서재.
/// 마지막 장을 별빛 잉크로 적고 은실로 매듭지어, 온전한 종이달을 한 번 더 접는다.
enum MoonStudyStage {
    static let id = StageID.moonStudy

    static let rooms: [Room] = [
        Room(
            id: .moonShelf,
            stage: .moonStudy,
            title: "달빛 서가",
            caption: "책등마다 별이 하나씩 박힌 서가",
            art: .moonShelf
        ),
        Room(
            id: .inkRoom,
            stage: .moonStudy,
            title: "잉크 방",
            caption: "잉크가 마르지 않는 못과 실패",
            art: .inkRoom
        ),
        Room(
            id: .finalWindow,
            stage: .moonStudy,
            title: "달의 마지막 창",
            caption: "창밖에 달이 하나 더 떠 있는 방",
            art: .finalWindow,
            lock: Lock(
                .flag(Flags.starIndexAligned),
                message: "창으로 가는 문이 별 지수로 잠겨 있다. 잉크 방의 다이얼을 먼저 맞춰야 한다."
            )
        )
    ]

    /// 별 지수 다이얼 세 개. 책등에 적힌 순서를 그대로 따른다.
    static let starIndexPuzzle = Puzzle(
        id: .starIndex,
        kind: .dials,
        title: "별 지수 다이얼",
        prompt: "책등에 적힌 순서대로 세 다이얼을 맞춰라",
        clue: "책등: 첫째 고리 4시, 둘째 고리 9시, 셋째 고리 2시",
        tokens: [
            PuzzleToken(value: 0, label: "12시", symbol: "🕛"),
            PuzzleToken(value: 1, label: "9시", symbol: "🕘"),
            PuzzleToken(value: 2, label: "2시", symbol: "🕑"),
            PuzzleToken(value: 3, label: "4시", symbol: "🕓")
        ],
        solution: [3, 1, 2],
        slotLabels: ["첫째 고리", "둘째 고리", "셋째 고리"],
        successText: "세 고리가 맞물리며 다이얼이 돌아갔다. 뒤에서 달 모양 귀가 달린 바늘이 톡 떨어졌다.",
        retryText: "다이얼이 서걱거리며 되돌아갔다. 책등의 순서를 다시 보자.",
        rewards: [
            .flag(Flags.starIndexAligned),
            .give(.moonNeedle),
            .react(.momo, "🪡"),
            .say(.narration("다이얼 뒤에서 달바늘이 나왔다. 이제 마지막 창으로 갈 수 있겠다."))
        ]
    )

    /// 온전한 종이달을 마지막 모양으로 접는다.
    static let moonFoldPuzzle = Puzzle(
        id: .moonFold,
        kind: .origami,
        title: "마지막 접기",
        prompt: "온전한 종이달을 마지막 모양으로 접어라",
        clue: "달의 마지막 장: 별빛을 안쪽으로 → 고리를 세우고 → 두 겹으로 눌러 → 창밖으로 펴기",
        tokens: [
            PuzzleToken(value: 0, label: "별빛 안으로", symbol: "✨"),
            PuzzleToken(value: 1, label: "고리 세우기", symbol: "🪝"),
            PuzzleToken(value: 2, label: "두 겹 누르기", symbol: "🫱"),
            PuzzleToken(value: 3, label: "창밖으로 펴기", symbol: "🌕")
        ],
        solution: [0, 2, 1, 3],
        slotLabels: ["첫 접기", "둘째 접기", "셋째 접기", "마지막 접기"],
        successText: "마지막 접기에서 종이달이 살짝 떨리더니, 창 안쪽과 바깥쪽이 같은 밝기로 맞춰졌다.",
        retryText: "접힌 자리가 어긋나 달이 반쯤 풀렸다. 장의 순서를 다시 보자.",
        rewards: [
            .flag(Flags.moonFolded),
            .react(.momo, "🌙"),
            .say(.narration("종이달이 마지막 모양을 갖췄다. 마지막 창에 걸면 달이 두 번 뜬다."))
        ],
        goal: "마지막 종이달",
        resetText: "손이 미끄러져 접힌 자리가 풀렸다. 별빛이 다시 안쪽으로 접혀 들어갔다."
    )

    static let hotspots: [Hotspot] = [
        // 달빛 서가
        Hotspot(
            id: .readingTable,
            room: .moonShelf,
            label: "달빛 책상",
            glyph: "🕯",
            position: ScenePoint(0.48, 0.62),
            effects: [
                .react(.momo, "📖"),
                .say(.narration("책상 위에 달의 마지막 장이 펼쳐져 있다. 첫 줄은 아직 비어 있다.")),
                .give(.moonPage)
            ],
            repeatText: "책상에는 펼친 자리만 남아 있다."
        ),
        Hotspot(
            id: .bookSpine,
            room: .moonShelf,
            label: "별이 박힌 책등",
            glyph: "📚",
            position: ScenePoint(0.16, 0.34),
            effects: [
                .say(.narration("책등에 별이 박혀 있고, 그 아래에 작은 글씨로 '첫째 고리 4시, 둘째 고리 9시, 셋째 고리 2시'라고 적혀 있다.")),
                .flag(Flags.sawStarIndex),
                .react(.momo, "✨")
            ]
        ),
        Hotspot(
            id: .readingLamp,
            room: .moonShelf,
            label: "달빛 스탠드",
            glyph: "💡",
            position: ScenePoint(0.84, 0.28),
            effects: [
                .say(.pico("이 스탠드는 달빛으로 켜져 있어. 끄면 서재가 종이처럼 얇아질 것 같아."))
            ]
        ),

        // 잉크 방
        Hotspot(
            id: .threadSpool,
            room: .inkRoom,
            label: "실패",
            glyph: "🧵",
            position: ScenePoint(0.22, 0.50),
            requiredCharacter: .pico,
            characterNote: "실패가 낮은 선반 안쪽에 밀려 있다. 모모의 손은 들어가지 않지만 피코의 앞발은 닿는다.",
            effects: [
                .say(.narration("실패에 은빛 실이 감겨 있다. 피코가 앞발로 실 끝을 잡아당겨도 끊어지지 않는다.")),
                .react(.pico, "🧵")
            ]
        ),
        Hotspot(
            id: .dialShelf,
            room: .inkRoom,
            label: "별 지수 선반",
            glyph: "🎛",
            position: ScenePoint(0.62, 0.46),
            requires: [.flag(Flags.sawStarIndex)],
            blocked: "다이얼 세 개가 잠겨 있다. 어떤 순서로 맞춰야 하는지 먼저 알아야 한다. 서가의 책등이 눈에 밟힌다.",
            effects: [
                .say(.narration("세 개의 다이얼이 나란히 있다. 서가에서 본 순서를 그대로 맞추면 될 것 같다.")),
                .openPuzzle(.starIndex)
            ],
            hiddenWhen: [.flag(Flags.starIndexAligned)],
            repeatText: "다이얼은 이미 맞춰져 있다."
        ),
        Hotspot(
            id: .inkPool,
            room: .inkRoom,
            label: "잉크 못",
            glyph: "🖋",
            position: ScenePoint(0.80, 0.68),
            effects: [
                .react(.momo, "🖋"),
                .say(.narration("잉크 못가에 병 하나가 굴러다닌다. 잉크가 아직 마르지 않았다.")),
                .give(.inkBottle)
            ],
            repeatText: "잉크 못에는 병이 놓여 있던 자국만 남아 있다."
        ),
        Hotspot(
            id: .dryQuill,
            room: .inkRoom,
            label: "마른 깃펜",
            glyph: "🪶",
            position: ScenePoint(0.82, 0.24),
            effects: [
                .say(.narration("깃펜 끝이 말라 있다. 잉크 못에 담그면 다시 쓸 수 있을 것 같다."))
            ]
        ),

        // 달의 마지막 창
        Hotspot(
            id: .lastLedger,
            room: .finalWindow,
            label: "먼지 쌓인 장부",
            glyph: "📒",
            position: ScenePoint(0.24, 0.58),
            effects: [
                .say(.narration("창가에 장부가 놓여 있다. 먼지가 두껍게 앉아 마지막 줄이 보이지 않는다.")),
                .openDust("study.lastLedger")
            ],
            hiddenWhen: [.flag(Flags.lastWindowRead)],
            repeatText: "장부는 이미 닦여 있다."
        ),
        Hotspot(
            id: .starChart,
            room: .finalWindow,
            label: "별자리 판",
            glyph: "🗺",
            position: ScenePoint(0.80, 0.30),
            effects: [
                .say(.narration("별자리 판에 다섯 장면이 그려져 있다. 마지막 장면만 아직 선으로 이어지지 않았다.")),
                .react(.momo, "🌌")
            ]
        ),
        Hotspot(
            id: .moonDesk,
            room: .finalWindow,
            label: "달 접는 책상",
            glyph: "🪑",
            position: ScenePoint(0.50, 0.70),
            requires: [.item(.wholeMoon)],
            blocked: "책상 위에는 접을 자리만 비어 있다. 먼저 온전한 종이달을 만들어야 한다.",
            effects: [
                .say(.narration("달을 접는 책상이다. 온전한 종이달을 올려 두면 마지막 접기를 할 수 있다.")),
                .openPuzzle(.moonFold)
            ],
            hiddenWhen: [.flag(Flags.moonFolded)],
            repeatText: "책상 위에는 이미 접힌 달이 놓여 있다."
        ),
        Hotspot(
            id: .lastWindow,
            room: .finalWindow,
            label: "달의 마지막 창",
            glyph: "🌙",
            position: ScenePoint(0.50, 0.34),
            effects: [
                .say(.narration("창밖에 달이 하나 더 떠 있다. 창틀에 달을 걸 자리가 비어 있다."))
            ],
            itemReactions: [
                ItemReaction(
                    item: .wholeMoon,
                    consume: false,
                    requires: [.flag(Flags.moonFolded)],
                    blocked: "달을 아직 접지 않았다. 먼저 책상에서 마지막 접기를 마쳐야 한다.",
                    text: "접힌 종이달을 창틀에 걸자 창 안쪽과 바깥쪽의 달이 같은 밝기로 겹쳤다. 서재 전체가 종이 한 장처럼 반짝이고, 계단이 집으로 이어졌다.",
                    effects: [
                        .react(.momo, "🌕"),
                        .say(.narration("달이 두 번 떴다. 다섯 장면을 다 걸은 사람에게만 열리는 마지막 밤이었다.")),
                        .clearStage
                    ]
                )
            ],
            mismatchText: "창틀에는 달 모양 걸이가 있다. 무언가 달 모양인 것을 걸어야 한다."
        )
    ]

    static let searchSpots: [SearchSpot] = [
        SearchSpot(
            id: "study.shelfLadder",
            room: .moonShelf,
            label: "서가 사다리 끝",
            glyph: "🪜",
            position: ScenePoint(0.90, 0.62),
            requiredCharacter: .momo,
            characterNote: "사다리 끝이 높다. 피코가 올라가면 발이 미끄러질 것 같다. 모모라면 손이 닿는다.",
            odds: [0.40, 0.75, 1.0],
            observations: [
                "사다리 끝에 먼지가 수북하다. 팔을 뻗어 더듬지만 손끝에 닿는 건 나뭇결뿐이다.",
                "책 사이에 실 같은 것이 끼어 있다. 조금만 더 당겨 보자."
            ],
            foundText: "책 사이에 끼어 있던 은실 한 타래를 조심히 빼냈다. 끝이 저절로 손가락에 감겼다.",
            reward: .item(.silverThread),
            repeatText: "사다리 끝에는 실밥만 남아 있다."
        ),
        SearchSpot(
            id: "study.drawer",
            room: .inkRoom,
            label: "잉크 서랍",
            glyph: "🗄",
            position: ScenePoint(0.42, 0.74),
            odds: [0.35, 0.65, 1.0],
            observations: [
                "서랍이 잉크로 붙어 잘 열리지 않는다. 손잡이를 몇 번 당겨 본다.",
                "서랍 안쪽이 무언가 종이처럼 부스럭거린다."
            ],
            foundText: "서랍에서 오래된 우표를 한 장 꺼냈다. 달의 뒷면이 인쇄되어 있다.",
            reward: .collectible(.stampMoonShelf),
            repeatText: "서랍은 비어 있다."
        )
    ]

    static let hints: [Hint] = [
        Hint(
            id: "study.progress.1",
            stage: .moonStudy,
            doneIf: .item(.moonPage),
            levelOne: "서재 책상 위에 무언가 펼쳐져 있다. 눌러 보자.",
            levelTwo: "달빛 책상을 눌러 달의 마지막 장을 얻자."
        ),
        Hint(
            id: "study.progress.2",
            stage: .moonStudy,
            doneIf: .item(.starInk),
            levelOne: "마지막 장에 쓸 잉크가 필요하다. 우체국에서 주운 잉크병이 아직 있을 것이다.",
            levelTwo: "인벤토리에서 달의 마지막 장과 잉크병을 차례로 눌러 합치면 별빛 잉크가 된다."
        ),
        Hint(
            id: "study.progress.3",
            stage: .moonStudy,
            doneIf: .item(.boundBook),
            levelOne: "별빛 잉크만으로는 책이 되지 않는다. 실이 필요하다.",
            levelTwo: "모모로 바꿔 서가 사다리 끝을 여러 번 더듬어 은실을 찾고, 별빛 잉크와 합치자."
        ),
        Hint(
            id: "study.progress.4",
            stage: .moonStudy,
            doneIf: .flag(Flags.starIndexAligned),
            levelOne: "잉크 방의 다이얼이 잠겨 있다. 순서는 서가의 책등에 적혀 있었다.",
            levelTwo: "서가의 별이 박힌 책등을 눌러 순서를 본 뒤, 다이얼을 4시 · 9시 · 2시로 맞추자."
        ),
        Hint(
            id: "study.progress.5",
            stage: .moonStudy,
            doneIf: .cleared(.moonStudy),
            levelOne: "매듭지은 책과 달바늘이 있으면 마지막 달을 만들 수 있다.",
            levelTwo: "책과 달바늘을 합쳐 온전한 종이달을 만들고, 달 접는 책상에서 마지막 접기를 한 뒤 창틀에 걸자."
        )
    ]

    static let stage = Stage(
        id: .moonStudy,
        number: 5,
        title: "달 뒷면의 서재",
        subtitle: "마지막 장을 접는 밤",
        rooms: [.moonShelf, .inkRoom, .finalWindow],
        opening: "종이 계단 끝에 서재가 있었다. 책등마다 별이 박혀 있고, 창밖에는 달이 하나 더 떠 있다. 이 방에서 마지막 장을 접으면 집으로 돌아갈 수 있다.",
        closing: "달이 두 번 뜬 밤, 종이 계단이 다락방 창으로 이어졌다. 모모는 온전한 종이달을 품에 안고, 피코는 그 옆을 종종걸음으로 따라 내려갔다. 거실에는 아직 비가 내리고, 목마는 조용히 웃고 있다.",
        next: nil
    )
}
