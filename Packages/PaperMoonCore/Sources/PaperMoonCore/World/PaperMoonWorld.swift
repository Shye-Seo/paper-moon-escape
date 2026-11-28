import Foundation

/// 본편 다섯 장면과 보너스 지하실을 하나의 세계로 묶는 조립 지점.
public enum PaperMoonWorld {
    public static func build() -> World {
        World(
            stages: [
                AtticStage.stage,
                GreenhouseStage.stage,
                ClocktowerStage.stage,
                PostOfficeStage.stage,
                MoonStudyStage.stage,
                CellarStage.stage
            ],
            rooms: AtticStage.rooms
                + GreenhouseStage.rooms
                + ClocktowerStage.rooms
                + PostOfficeStage.rooms
                + MoonStudyStage.rooms
                + CellarStage.rooms,
            items: ItemCatalog.all,
            hotspots: AtticStage.hotspots
                + GreenhouseStage.hotspots
                + ClocktowerStage.hotspots
                + PostOfficeStage.hotspots
                + MoonStudyStage.hotspots
                + CellarStage.hotspots,
            puzzles: [
                AtticStage.puzzle,
                AtticStage.origamiPuzzle,
                GreenhouseStage.puzzle,
                GreenhouseStage.lightPuzzle,
                ClocktowerStage.puzzle,
                PostOfficeStage.sortPuzzle,
                PostOfficeStage.postmarkPuzzle,
                MoonStudyStage.starIndexPuzzle,
                MoonStudyStage.moonFoldPuzzle,
                CellarStage.boatPuzzle,
                CellarStage.vaultPuzzle
            ],
            combos: ComboCatalog.all,
            hints: AtticStage.hints
                + GreenhouseStage.hints
                + ClocktowerStage.hints
                + PostOfficeStage.hints
                + MoonStudyStage.hints
                + CellarStage.hints,
            collectibles: ScrapbookCatalog.all,
            dustPanels: DustCatalog.all,
            searchSpots: AtticStage.searchSpots
                + GreenhouseStage.searchSpots
                + ClocktowerStage.searchSpots
                + PostOfficeStage.searchSpots
                + MoonStudyStage.searchSpots
                + CellarStage.searchSpots,
            secretGift: .paperMoon
        )
    }
}
