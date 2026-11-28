import Foundation

/// 스테이지 4 · 종이 우표 우체국
///
/// 종탑에서 종이달을 되찾은 뒤, 계단이 집으로 내려가지 않고 우체국으로 접혀 들어간다.
/// 봉하지 못한 편지 다발과 소인 도장, 우표 금고가 이 장면의 세 방을 이룬다.
enum PostOfficeStage {
    static let id = StageID.postOffice

    static let rooms: [Room] = [
        Room(
            id: .postHall,
            stage: .postOffice,
            title: "우체국 창구",
            caption: "아무도 없는 창구와, 아직 봉하지 못한 편지들",
            art: .postHall
        ),
        Room(
            id: .sortingLoft,
            stage: .postOffice,
            title: "분류 다락",
            caption: "비둘기장처럼 나뉜 칸과 잉크 냄새",
            art: .sortingLoft
        ),
        Room(
            id: .stampVault,
            stage: .postOffice,
            title: "우표 금고",
            caption: "소인 유리 아래 숨은 서랍",
            art: .stampVault,
            lock: Lock(
                .flag(Flags.mailSorted),
                message: "금고로 가는 문이 편지 더미로 막혀 있다. 분류 선반부터 정리해야 한다."
            )
        )
    ]

    /// 편지를 색 순서대로 나누는 퍼즐. 게시판의 순서를 그대로 따른다.
    static let sortPuzzle = Puzzle(
        id: .letterSort,
        kind: .blocks,
        title: "편지 분류대",
        prompt: "게시판의 색 순서대로 편지를 칸에 나눠라",
        clue: "게시판: 청록 → 자주 → 하양 → 노랑. 아래에 '이 순서로 쌓는다'라고 적혀 있다.",
        tokens: [
            PuzzleToken(value: 0, label: "청록", symbol: "🟢"),
            PuzzleToken(value: 1, label: "자주", symbol: "🟣"),
            PuzzleToken(value: 2, label: "노랑", symbol: "🟡"),
            PuzzleToken(value: 3, label: "하양", symbol: "⚪")
        ],
        solution: [0, 1, 3, 2],
        slotLabels: ["첫째 칸", "둘째 칸", "셋째 칸", "넷째 칸"],
        successText: "편지를 색 순서대로 나누자 분류 선반이 덜컥 돌아가며 금고로 가는 문을 열었다. 칸 사이에서 비둘기 깃털이 한 장 떨어졌다.",
        retryText: "칸이 삐걱거리며 편지를 되돌려 놓았다. 게시판의 색 순서를 다시 보자.",
        rewards: [
            .flag(Flags.mailSorted),
            .react(.pico, "📬"),
            .say(.narration("분류 선반이 돌아갔다. 이제 우표 금고 쪽 문이 열려 있다."))
        ]
    )

    /// 봉인된 편지에 소인 도장을 비춰 금고 번호를 읽는다.
    static let postmarkPuzzle = Puzzle(
        id: .postmarkCode,
        kind: .lightReveal,
        title: "숨은 소인",
        prompt: "찢어진 소인 표를 맞추고, 봉인된 편지로 빛을 비춰 번호를 읽어라",
        clue: "소인 표 가장자리: 네 조각을 제자리에 놓으면 번호가 드러난다",
        tokens: [
            PuzzleToken(value: 0, label: "첫 조각", symbol: "▧"),
            PuzzleToken(value: 1, label: "둘째 조각", symbol: "▨"),
            PuzzleToken(value: 2, label: "셋째 조각", symbol: "▩"),
            PuzzleToken(value: 3, label: "넷째 조각", symbol: "▪")
        ],
        solution: [2, 0, 3, 1],
        slotLabels: ["첫째 자리", "둘째 자리", "셋째 자리", "넷째 자리"],
        successText: "조각이 맞춰지자 봉인된 편지에서 새어 나온 빛이 소인 표에 번호를 그렸다. 서랍이 작게 울렸다.",
        retryText: "조각이 서로 어긋나 빛이 흩어졌다. 소인 표 가장자리의 무늬를 다시 보자.",
        rewards: [
            .flag(Flags.postmarkSeen),
            .give(.postKey),
            .react(.momo, "🔍"),
            .say(.narration("소인 표에 찍힌 번호가 서랍 자물쇠와 맞았다. 작은 우편함 열쇠가 나왔다."))
        ],
        goal: "금고 번호",
        revealedCode: "3-1-4-2",
        lightSource: .sealedLetter,
        resetText: "조각이 미끄러져 소인 표가 다시 흐려졌다. 첫 조각부터 다시 맞춰야 한다."
    )

    static let hotspots: [Hotspot] = [
        // 우체국 창구
        Hotspot(
            id: .mailCounter,
            room: .postHall,
            label: "우체국 창구",
            glyph: "📮",
            position: ScenePoint(0.46, 0.56),
            effects: [
                .react(.pico, "🤩"),
                .say(.narration("창구 위에 실로 묶인 편지 다발이 놓여 있다. 소인이 찍히지 않은 채로, 오래 기다린 것처럼 먼지가 앉아 있다.")),
                .give(.letterBundle),
                .say(.pico("이거 봉해야 우체국이 일을 시작해! 소인 도장 어디 있지?"))
            ],
            repeatText: "창구에는 편지 다발이 놓여 있던 자리만 남아 있다."
        ),
        Hotspot(
            id: .posterBoard,
            room: .postHall,
            label: "분류 게시판",
            glyph: "📋",
            position: ScenePoint(0.18, 0.30),
            effects: [
                .say(.narration("게시판에 분류 규칙이 적혀 있다. '청록 → 자주 → 하양 → 노랑. 이 순서로 쌓는다.' 모서리가 손때로 닳아 있다.")),
                .flag(Flags.sawSortPoster),
                .react(.momo, "📋")
            ]
        ),
        Hotspot(
            id: .postBell,
            room: .postHall,
            label: "창구 종",
            glyph: "🔔",
            position: ScenePoint(0.82, 0.38),
            effects: [
                .say(.pico("종을 눌렀더니 소리가 종이 안에서만 나. 우체국이 잠들어 있었나 봐.")),
                .react(.pico, "🔔")
            ]
        ),

        // 분류 다락
        Hotspot(
            id: .sortRack,
            room: .sortingLoft,
            label: "분류 선반",
            glyph: "🗂",
            position: ScenePoint(0.44, 0.60),
            requires: [.flag(Flags.sawSortPoster)],
            blocked: "선반이 잠겨 있다. 어떤 순서로 나눠야 하는지 먼저 알아야 한다. 창구 게시판이 눈에 밟힌다.",
            effects: [
                .say(.narration("네 칸짜리 분류 선반이 잠겨 있다. 편지를 색 순서대로 나눠야 열릴 것 같다.")),
                .openPuzzle(.letterSort)
            ],
            hiddenWhen: [.flag(Flags.mailSorted)],
            repeatText: "분류 선반은 가지런히 정리되어 있다."
        ),
        Hotspot(
            id: .inkStand,
            room: .sortingLoft,
            label: "잉크대",
            glyph: "🖋",
            position: ScenePoint(0.20, 0.44),
            requiredCharacter: .momo,
            characterNote: "잉크대가 높고 병이 작다. 피코의 앞발로는 넘어뜨릴 것 같다. 모모의 손이 필요하다.",
            effects: [
                .say(.narration("닳은 촉과 굳은 잉크가 늘어선 잉크대. 모모가 조심히 한 병씩 살펴본다.")),
                .react(.momo, "🖋")
            ]
        ),
        Hotspot(
            id: .loftWindow,
            room: .sortingLoft,
            label: "다락 창",
            glyph: "🪟",
            position: ScenePoint(0.80, 0.24),
            effects: [
                .say(.pico("밖에 종이 비가 내려. 우체국 지붕을 타고 흐르는 소리가 물소리 같아."))
            ]
        ),

        // 우표 금고
        Hotspot(
            id: .postmarkGlass,
            room: .stampVault,
            label: "소인 유리",
            glyph: "🪞",
            position: ScenePoint(0.50, 0.40),
            effects: [
                .say(.narration("금고 위 유리에 먼지가 두껍다. 아래에 무언가 새겨져 있는 것 같다.")),
                .openDust("post.postmarkGlass")
            ],
            hiddenWhen: [.flag(Flags.postmarkSeen)],
            repeatText: "유리는 이미 닦여 있다."
        ),
        Hotspot(
            id: .stampAlbum,
            room: .stampVault,
            label: "우표 앨범",
            glyph: "📔",
            position: ScenePoint(0.22, 0.56),
            requires: [.item(.sealedLetter)],
            blocked: "앨범 첫 장이 봉인된 편지 모양으로 파여 있다. 봉인된 편지가 있어야 페이지가 넘어간다.",
            effects: [
                .say(.narration("앨범 첫 장에 봉인된 편지 크기의 홈이 있다. 편지를 올려 두면 소인 표가 비칠 것 같다.")),
                .openPuzzle(.postmarkCode)
            ],
            hiddenWhen: [.flag(Flags.postmarkSeen)],
            repeatText: "앨범 첫 장은 소인 표만 남기고 넘어가 있다."
        ),
        Hotspot(
            id: .moonStampFrame,
            room: .stampVault,
            label: "달 우표 액자",
            glyph: "🖼",
            position: ScenePoint(0.82, 0.22),
            effects: [
                .say(.narration("액자 안 우표에는 종이달이 인쇄되어 있다. 지금 창밖의 달과 같은 모양이다.")),
                .react(.momo, "🌙")
            ]
        ),
        Hotspot(
            id: .vaultDrawer,
            room: .stampVault,
            label: "금고 서랍",
            glyph: "🗄",
            position: ScenePoint(0.50, 0.70),
            effects: [
                .say(.narration("금고 서랍에 우표 모양 열쇠 구멍이 있다. 안에서 종이 냄새가 새어 나온다."))
            ],
            itemReactions: [
                ItemReaction(
                    item: .postKey,
                    consume: true,
                    text: "작은 열쇠를 돌리자 서랍이 스르르 열렸다. 안에는 봉인되지 않은 편지 한 통과, 우체국이 마지막으로 남긴 문장이 들어 있었다.",
                    effects: [
                        .flag(Flags.vaultOpened),
                        .react(.pico, "🎉"),
                        .say(.narration("'달은 접는 사람이 있어야 뜬다. 다섯 번째 장면은 달 뒷면의 서재에.' 서랍 바닥에서 종이 계단이 접혀 올라왔다.")),
                        .clearStage
                    ]
                )
            ],
            mismatchText: "서랍은 꿈쩍도 하지 않는다. 우표 모양 열쇠 구멍이 있다."
        )
    ]

    static let searchSpots: [SearchSpot] = [
        SearchSpot(
            id: "post.pigeonHole",
            room: .sortingLoft,
            label: "비둘기장 칸",
            glyph: "🕳",
            position: ScenePoint(0.62, 0.36),
            requiredCharacter: .pico,
            characterNote: "칸이 좁고 높다. 피코의 앞발이라면 사이에 끼인 것을 꺼낼 수 있겠다.",
            odds: [0.40, 0.70, 1.0],
            observations: [
                "칸마다 편지가 한 장씩 꽂혀 있다. 손끝에 닿는 건 종이 모서리뿐이다.",
                "칸 사이에 무언가 단단한 것이 끼어 있다. 조금만 더 밀어 보자."
            ],
            foundText: "칸 사이에 끼어 있던 소인 도장을 꺼냈다. 손때가 묻어 글자가 흐릿하다.",
            reward: .item(.postmarkStamp),
            repeatText: "비둘기장 칸은 이제 비어 있다."
        ),
        SearchSpot(
            id: "post.parcelShelf",
            room: .sortingLoft,
            label: "소포 선반",
            glyph: "📦",
            position: ScenePoint(0.90, 0.66),
            odds: [0.35, 0.60, 0.85, 1.0],
            observations: [
                "소포 상자들이 쌓여 있다. 겉장에 적힌 이름은 모두 지워져 있다.",
                "상자 사이에서 유리 부딪히는 소리가 난다. 무언가 병이 들어 있는 것 같다."
            ],
            foundText: "상자 사이에 끼어 있던 비둘기 깃털을 꺼냈다. 아직 따뜻하다.",
            reward: .item(.pigeonFeather),
            repeatText: "소포 선반에는 빈 상자만 남아 있다."
        )
    ]

    static let hints: [Hint] = [
        Hint(
            id: "post.progress.1",
            stage: .postOffice,
            doneIf: .flag(Flags.sawSortPoster),
            levelOne: "분류 선반이 잠겨 있다. 어떤 순서로 나눠야 하는지 어딘가에 적혀 있을 것이다.",
            levelTwo: "창구 옆 게시판을 눌러 색 순서를 확인하자."
        ),
        Hint(
            id: "post.progress.2",
            stage: .postOffice,
            doneIf: .flag(Flags.mailSorted),
            levelOne: "편지 다발을 들고 분류 선반을 눌러 보자.",
            levelTwo: "게시판 순서 그대로 청록 → 자주 → 하양 → 노랑으로 편지를 나누면 금고 문이 열린다."
        ),
        Hint(
            id: "post.progress.3",
            stage: .postOffice,
            doneIf: .flag(Flags.postmarkSeen),
            levelOne: "편지를 봉하려면 소인 도장이 필요하다. 좁은 곳에 숨어 있다.",
            levelTwo: "피코로 바꿔 분류 다락의 비둘기장 칸을 여러 번 더듬자. 세 번 안에 소인 도장이 나온다."
        ),
        Hint(
            id: "post.progress.4",
            stage: .postOffice,
            doneIf: .item(.sealedLetter),
            levelOne: "편지 다발과 소인 도장이 있으면 할 수 있는 일이 있다.",
            levelTwo: "인벤토리에서 편지 다발과 소인 도장을 차례로 눌러 합치면 봉인된 편지가 된다."
        ),
        Hint(
            id: "post.progress.5",
            stage: .postOffice,
            doneIf: .cleared(.postOffice),
            levelOne: "금고 서랍에는 우표 모양 열쇠 구멍이 있다. 앨범 첫 장도 비어 있다.",
            levelTwo: "봉인된 편지를 들고 우표 앨범을 눌러 소인 퍼즐을 풀면 우편함 열쇠가 나온다. 그 열쇠로 금고 서랍을 열자."
        )
    ]

    static let stage = Stage(
        id: .postOffice,
        number: 4,
        title: "종이 우표 우체국",
        subtitle: "봉하지 못한 편지들",
        rooms: [.postHall, .sortingLoft, .stampVault],
        opening: "종탑의 종이 계단이 집으로 내려가지 않고, 접힌 채로 우체국 창구 앞에 내려섰다. 창구에는 아직 봉하지 못한 편지가 쌓여 있다.",
        closing: "금고 서랍에서 종이 계단이 다시 접혀 올라왔다. 계단 끝에는 서가 하나가 보였고, 그 서가의 책등마다 별이 하나씩 박혀 있었다. 다섯 번째 장면은 달 뒷면의 서재다.",
        next: .moonStudy
    )
}
