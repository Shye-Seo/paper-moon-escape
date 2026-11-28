import Foundation

/// 먼지가 두껍게 앉은 거울·장부. 손으로 문질러 닦으면 아래 글씨가 드러난다.
enum DustCatalog {
    static let all: [DustPanel] = [
        DustPanel(
            id: "tower.mirror",
            room: .towerGears,
            title: "먼지 쌓인 거울",
            prompt: "거울을 문질러 먼지를 닦아 내자",
            revealText: "먼지가 걷히자 거울 대신 유리에 글씨가 새겨져 있었다. '종 아래 홈에 달을 맞추고, 종을 울려라. 홈은 닦은 뒤에 맞춘다.'",
            columns: 10,
            rows: 8,
            threshold: 0.72,
            effects: [
                .flag(Flags.mirrorWiped),
                .react(.momo, "🪞"),
                .say(.narration("닦아 낸 유리에 손자국이 남았다. 이제 종탑의 달 홈을 맞출 수 있겠다."))
            ],
            doneIf: [.flag(Flags.mirrorWiped)]
        ),
        DustPanel(
            id: "cellar.ledger",
            room: .cellarVault,
            title: "금고 장부",
            prompt: "장부의 먼지를 닦아 마지막 장을 읽자",
            revealText: "장부 마지막 장: '지하실을 드나든 사람은 모두 다락방에서 종이학을 접었다. 열두 마리를 모으면 서랍이 열린다.'",
            columns: 9,
            rows: 7,
            threshold: 0.7,
            effects: [
                .flag(Flags.cellarLedgerRead),
                .react(.momo, "📖"),
                .say(.narration("장부 끝에 다락방 서랍 이야기가 적혀 있다. 종이학을 더 모아 볼 만하겠다."))
            ],
            doneIf: [.flag(Flags.cellarLedgerRead)]
        ),
        DustPanel(
            id: "post.postmarkGlass",
            room: .stampVault,
            title: "먼지 쌓인 소인 유리",
            prompt: "금고 위 유리의 먼지를 닦아 소인 표를 읽자",
            revealText: "닦아 낸 유리 아래에는 소인 표가 새겨져 있었다. '4장면의 편지는 모두 3번 소인으로 봉한다. 봉한 편지만 금고를 연다.'",
            columns: 10,
            rows: 8,
            threshold: 0.72,
            effects: [
                .flag(Flags.postmarkSeen),
                .react(.pico, "🔍"),
                .say(.narration("유리 밑 소인 표를 읽었다. 봉인된 편지가 있으면 금고 서랍을 열 수 있겠다."))
            ],
            doneIf: [.flag(Flags.postmarkSeen)]
        ),
        DustPanel(
            id: "study.lastLedger",
            room: .finalWindow,
            title: "먼지 쌓인 마지막 장부",
            prompt: "창가 장부의 먼지를 닦아 마지막 줄을 읽자",
            revealText: "장부 마지막 줄: '달은 접는 사람이 있어야 뜬다. 다섯 장면을 다 걸은 사람이 마지막 창에서 달을 한 번 더 접는다.'",
            columns: 9,
            rows: 7,
            threshold: 0.7,
            effects: [
                .flag(Flags.lastWindowRead),
                .react(.momo, "📖"),
                .say(.narration("장부 마지막 줄을 읽었다. 마지막 창에서 종이달을 한 번 더 접어야 한다."))
            ],
            doneIf: [.flag(Flags.lastWindowRead)]
        )
    ]
}
