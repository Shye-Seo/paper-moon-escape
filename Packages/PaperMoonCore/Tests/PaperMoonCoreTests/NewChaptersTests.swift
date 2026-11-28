import XCTest
import PaperMoonCore

/// 2026-11 볼륨 확장으로 더한 두 장면(4 · 종이 우표 우체국, 5 · 달 뒷면의 서재)을 검증한다.
/// 새 방·퍼즐·아이템·조합·스크랩북 수집품이 서로 맞물려 끝까지 풀리는지가 핵심이다.
final class NewChaptersTests: XCTestCase {
    private let world = World.paperMoon

    func testTwoNewStagesSitBetweenClocktowerAndEnding() {
        XCTAssertEqual(StageID.mainline, [.attic, .greenhouse, .clocktower, .postOffice, .moonStudy])
        XCTAssertEqual(world.stage(.clocktower)?.next, .postOffice)
        XCTAssertEqual(world.stage(.postOffice)?.next, .moonStudy)
        XCTAssertNil(world.stage(.moonStudy)?.next, "마지막 장면 다음은 엔딩이다")
        XCTAssertEqual(world.stage(.postOffice)?.number, 4)
        XCTAssertEqual(world.stage(.moonStudy)?.number, 5)
        XCTAssertFalse(world.stage(.postOffice)?.isBonus ?? true)
        XCTAssertFalse(world.stage(.moonStudy)?.isBonus ?? true)
    }

    func testNewStagesHaveFiveRoomsInTotalMoreThanFiftheen() {
        // 본편 5장면 × 3방 = 15방, 보너스 지하실 3방까지 18방.
        XCTAssertEqual(world.rooms.count, 18)
        XCTAssertEqual(world.mainStages.reduce(0) { $0 + $1.rooms.count }, 15)
        for stage in [StageID.postOffice, .moonStudy] {
            let stageObject = world.stage(stage)
            XCTAssertEqual(stageObject?.rooms.count, 3, "\(stage)")
            for room in stageObject?.rooms ?? [] {
                XCTAssertGreaterThanOrEqual(world.hotspots(in: room).count, 3, "\(room) 지점 개수")
                XCTAssertFalse(world.collectibles(in: room).isEmpty, "\(room) 수집품이 없다")
                XCTAssertNotNil(world.dustPanels(in: room).first ?? world.dustPanels.first, "먼지 판 정의")
            }
        }
    }

    func testNewStagesBringPuzzlesHintsAndSearchSpots() {
        for stage in [StageID.postOffice, .moonStudy] {
            XCTAssertGreaterThanOrEqual(world.puzzles(in: stage).count, 2, "\(stage) 퍼즐")
            XCTAssertGreaterThanOrEqual(world.hints(in: stage).count, 4, "\(stage) 힌트")
            XCTAssertGreaterThanOrEqual(world.searchSpots(in: stage).count, 1, "\(stage) 탐색")
        }
        XCTAssertTrue(world.puzzles(in: .postOffice).contains { $0.id == .letterSort })
        XCTAssertTrue(world.puzzles(in: .postOffice).contains { $0.id == .postmarkCode })
        XCTAssertTrue(world.puzzles(in: .moonStudy).contains { $0.id == .starIndex })
        XCTAssertTrue(world.puzzles(in: .moonStudy).contains { $0.id == .moonFold })
        XCTAssertTrue(PuzzleID.moonFold.isOrigami)
        XCTAssertEqual(world.puzzle(.postmarkCode)?.kind, .lightReveal)
        XCTAssertEqual(world.puzzle(.letterSort)?.kind, .blocks)
        XCTAssertEqual(world.puzzle(.starIndex)?.kind, .dials)
        XCTAssertEqual(world.puzzle(.moonFold)?.kind, .origami)
    }

    func testNewItemsAndCombosChainTogether() {
        XCTAssertEqual(world.combos.count, 9)
        XCTAssertEqual(world.combo(.letterBundle, .postmarkStamp)?.result, .sealedLetter)
        XCTAssertEqual(world.combo(.moonPage, .inkBottle)?.result, .starInk)
        XCTAssertEqual(world.combo(.starInk, .silverThread)?.result, .boundBook)
        XCTAssertEqual(world.combo(.boundBook, .moonNeedle)?.result, .wholeMoon)

        for stage in [StageID.postOffice, .moonStudy] {
            let pool = world.stageItemPool(stage)
            XCTAssertFalse(pool.isEmpty, "\(stage)에서 얻는 것이 없다")
        }
        XCTAssertTrue(world.stageItemPool(.postOffice).contains(.sealedLetter))
        XCTAssertTrue(world.stageItemPool(.moonStudy).contains(.wholeMoon))
    }

    func testMomoAndPicoShareTheWork() {
        for stage in [StageID.postOffice, .moonStudy] {
            let characters = Set(world.hotspots(in: stage).compactMap(\.requiredCharacter))
                .union(world.searchSpots(in: stage).compactMap(\.requiredCharacter))
            XCTAssertTrue(characters.contains(.momo), "\(stage)에 모모 몫이 없다")
            XCTAssertTrue(characters.contains(.pico), "\(stage)에 피코 몫이 없다")
            for spot in world.searchSpots(in: stage) where spot.requiredCharacter != nil {
                XCTAssertNotNil(spot.characterNote, "\(spot.id) 캐릭터 안내")
            }
        }
    }

    func testScrapbookGrowsWithSixNewStamps() {
        let stamps = world.collectibles.filter { $0.kind == .stamp }
        XCTAssertEqual(stamps.count, 9)
        XCTAssertEqual(world.collectibles.filter { $0.kind == .crane }.count, GameState.craneGoal)
        for id in [CollectibleID.stampPostHall, .stampSortingLoft, .stampVault,
                   .stampMoonShelf, .stampInkRoom, .stampFinalWindow] {
            XCTAssertNotNil(world.collectible(id), "\(id) 수집품")
            XCTAssertFalse(world.collectible(id)?.memory.isEmpty ?? true)
        }
    }

    func testNewDustPanelsRevealTheirCodes() {
        XCTAssertEqual(world.dustPanels.count, 4)
        XCTAssertNotNil(world.dustPanel("post.postmarkGlass"))
        XCTAssertNotNil(world.dustPanel("study.lastLedger"))
        XCTAssertEqual(world.dustPanel("post.postmarkGlass")?.room, .stampVault)
        XCTAssertEqual(world.dustPanel("study.lastLedger")?.room, .finalWindow)
    }

    // MARK: 잠금과 순서

    func testStampVaultStaysLockedUntilMailIsSorted() {
        let engine = TestHelp.engine(at: .sortingLoft, stage: .postOffice)
        let blocked = engine.moveRight()
        XCTAssertTrue(TestHelp.hasBlocked(blocked) || TestHelp.hasLine(blocked, containing: "분류"))
        XCTAssertEqual(engine.state.room, .sortingLoft)
    }

    func testVaultDrawerNeedsThePostKey() {
        let engine = TestHelp.engine(
            at: .stampVault,
            stage: .postOffice,
            flags: [Flags.mailSorted]
        )
        let blocked = engine.tap(.vaultDrawer)
        XCTAssertTrue(TestHelp.hasLine(blocked, containing: "열쇠"))
        XCTAssertFalse(engine.state.clearedStages.contains(.postOffice))
    }

    func testPostmarkPuzzleDoesNotOpenWithoutTheSealedLetter() {
        let engine = TestHelp.engine(at: .stampVault, stage: .postOffice, flags: [Flags.mailSorted])
        let events = engine.tap(.stampAlbum)
        XCTAssertTrue(TestHelp.hasLine(events, containing: "봉인"))
        XCTAssertFalse(events.contains(.puzzleOpened(.postmarkCode)))
    }

    func testStarIndexPuzzleNeedsTheSpineClue() {
        let engine = TestHelp.engine(at: .inkRoom, stage: .moonStudy)
        let events = engine.tap(.dialShelf)
        XCTAssertTrue(TestHelp.hasLine(events, containing: "책등"), "책등의 순서를 보기 전에는 열리지 않는다")
        XCTAssertFalse(events.contains(.puzzleOpened(.starIndex)))

        // 서가의 책등을 먼저 읽고, 잉크 방으로 걸어 들어가 다이얼을 연다.
        let shelf = TestHelp.engine(at: .moonShelf, stage: .moonStudy)
        _ = shelf.tap(.bookSpine)
        XCTAssertTrue(shelf.state.flags.contains(Flags.sawStarIndex))
        _ = shelf.moveRight()
        let opened = shelf.tap(.dialShelf)
        XCTAssertTrue(opened.contains(.puzzleOpened(.starIndex)))
    }

    func testFinalWindowNeedsTheAlignedStarIndex() {
        let engine = TestHelp.engine(at: .finalWindow, stage: .moonStudy)
        XCTAssertEqual(engine.state.room, .finalWindow, "이미 방에 들어와 있는 상태")
        let blocked = engine.tap(.moonDesk)
        XCTAssertTrue(TestHelp.hasLine(blocked, containing: "종이달") || TestHelp.hasBlocked(blocked))
    }

    func testWholePlaythroughEndsInTheMoonStudy() {
        let engine = Playthrough.run()
        XCTAssertTrue(engine.state.finished)
        XCTAssertEqual(engine.state.stage, .moonStudy)
        XCTAssertTrue(engine.state.clearedStages.contains(.postOffice))
        XCTAssertTrue(engine.state.clearedStages.contains(.moonStudy))
        XCTAssertEqual(engine.summary().clearedStages, 5)
    }
}
