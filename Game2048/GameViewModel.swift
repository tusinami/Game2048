import SwiftUI

@MainActor
class GameViewModel: ObservableObject {
    @Published var model: GameModel
    @Published var highScore: Int

    private let highScoreKey = "2048华韵_highScore"

    init() {
        model = GameModel()
        highScore = UserDefaults.standard.integer(forKey: "2048华韵_highScore")
    }

    var grid: [[Int]]   { model.grid   }
    var score: Int      { model.score  }
    var status: GameStatus { model.status }

    func move(_ direction: MoveDirection) {
        guard model.status == .playing else { return }
        model.move(direction)
        if model.score > highScore {
            highScore = model.score
            UserDefaults.standard.set(highScore, forKey: highScoreKey)
        }
    }

    func newGame()      { model = GameModel() }
    func continueGame() { model.status = .playing }
}
