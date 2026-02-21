import Foundation

enum MoveDirection {
    case up, down, left, right
}

enum GameStatus: Equatable {
    case playing, won, lost
}

struct GameModel {
    var grid: [[Int]] = Array(repeating: Array(repeating: 0, count: 4), count: 4)
    var score: Int = 0
    var status: GameStatus = .playing
    private var hasWonOnce = false

    init() {
        addRandomTile()
        addRandomTile()
    }

    /// 将一行数字向左压缩合并
    private func slideLeft(_ row: [Int]) -> ([Int], Int) {
        var line = row.filter { $0 != 0 }
        var result = [Int]()
        var gained = 0
        var i = 0
        while i < line.count {
            if i + 1 < line.count && line[i] == line[i + 1] {
                let val = line[i] * 2
                result.append(val)
                gained += val
                i += 2
            } else {
                result.append(line[i])
                i += 1
            }
        }
        while result.count < 4 { result.append(0) }
        return (result, gained)
    }

    mutating func move(_ direction: MoveDirection) {
        var moved = false
        var gained = 0

        switch direction {
        case .left:
            for r in 0..<4 {
                let (newRow, s) = slideLeft(grid[r])
                if newRow != grid[r] { moved = true }
                grid[r] = newRow; gained += s
            }
        case .right:
            for r in 0..<4 {
                let (newRow, s) = slideLeft(grid[r].reversed().map { $0 })
                let final = newRow.reversed().map { $0 }
                if final != grid[r] { moved = true }
                grid[r] = final; gained += s
            }
        case .up:
            for c in 0..<4 {
                let col = (0..<4).map { grid[$0][c] }
                let (newCol, s) = slideLeft(col)
                if newCol != col { moved = true }
                for r in 0..<4 { grid[r][c] = newCol[r] }
                gained += s
            }
        case .down:
            for c in 0..<4 {
                let col = (0..<4).map { grid[3 - $0][c] }
                let (newCol, s) = slideLeft(col)
                if newCol != col { moved = true }
                for r in 0..<4 { grid[3 - r][c] = newCol[r] }
                gained += s
            }
        }

        if moved {
            score += gained
            addRandomTile()
            updateStatus()
        }
    }

    mutating func addRandomTile() {
        var empty = [(Int, Int)]()
        for r in 0..<4 {
            for c in 0..<4 where grid[r][c] == 0 {
                empty.append((r, c))
            }
        }
        guard let (r, c) = empty.randomElement() else { return }
        grid[r][c] = Int.random(in: 1...10) <= 9 ? 2 : 4
    }

    mutating func updateStatus() {
        for r in 0..<4 {
            for c in 0..<4 where grid[r][c] >= 2048 && !hasWonOnce {
                status = .won
                hasWonOnce = true
                return
            }
        }
        status = canMove() ? .playing : .lost
    }

    func canMove() -> Bool {
        for r in 0..<4 {
            for c in 0..<4 {
                if grid[r][c] == 0 { return true }
                if c < 3 && grid[r][c] == grid[r][c + 1] { return true }
                if r < 3 && grid[r][c] == grid[r + 1][c] { return true }
            }
        }
        return false
    }
}
