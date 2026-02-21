import SwiftUI

// MARK: - 中国风颜色主题
extension Color {
    // 背景
    static let warmBackground = Color(red: 0.961, green: 0.902, blue: 0.784)   // 宣纸米色
    static let boardColor     = Color(red: 0.616, green: 0.490, blue: 0.353)   // 棕木色
    static let emptyCellColor = Color(red: 0.769, green: 0.659, blue: 0.478)   // 浅木色
    // 强调
    static let chinaRed  = Color(red: 0.753, green: 0.224, blue: 0.169)        // 中国红
    static let deepBrown = Color(red: 0.545, green: 0.271, blue: 0.075)        // 深棕
    static let textBrown = Color(red: 0.392, green: 0.173, blue: 0.063)        // 文字棕

    // 格子背景色
    static func tileBg(_ v: Int) -> Color {
        switch v {
        case    2: return Color(red: 0.929, green: 0.878, blue: 0.784)
        case    4: return Color(red: 0.929, green: 0.850, blue: 0.659)
        case    8: return Color(red: 0.949, green: 0.659, blue: 0.416)
        case   16: return Color(red: 0.910, green: 0.522, blue: 0.290)
        case   32: return Color(red: 0.831, green: 0.333, blue: 0.188)
        case   64: return Color(red: 0.753, green: 0.224, blue: 0.169)   // 中国红
        case  128: return Color(red: 0.941, green: 0.776, blue: 0.267)   // 金黄
        case  256: return Color(red: 0.855, green: 0.647, blue: 0.125)
        case  512: return Color(red: 0.804, green: 0.522, blue: 0.000)
        case 1024: return Color(red: 0.722, green: 0.447, blue: 0.039)
        case 2048: return Color(red: 0.545, green: 0.000, blue: 0.000)   // 胭脂红
        default:   return Color(red: 0.420, green: 0.176, blue: 0.157)
        }
    }

    // 格子文字色
    static func tileFg(_ v: Int) -> Color {
        switch v {
        case 2, 4:           return Color(red: 0.392, green: 0.173, blue: 0.063)
        case 128, 256, 512, 1024: return Color(red: 0.15, green: 0.07, blue: 0.00)
        case 2048:           return Color(red: 0.941, green: 0.776, blue: 0.267) // 金字
        default:             return .white
        }
    }
}

// MARK: - 主视图
struct ContentView: View {
    @StateObject private var vm = GameViewModel()

    var body: some View {
        ZStack {
            Color.warmBackground.ignoresSafeArea()

            VStack(spacing: 0) {
                // 顶部装饰红线
                Rectangle().fill(Color.chinaRed).frame(height: 5)

                ScrollView {
                    VStack(spacing: 18) {
                        TitleView()
                        ScoreView(score: vm.score, highScore: vm.highScore)
                        BoardView(grid: vm.grid)
                        NewGameButton { vm.newGame() }
                        InstructionView()
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 20)
                }
            }

            // 胜利 / 失败 覆盖层
            if vm.status != .playing {
                StatusOverlay(
                    status: vm.status,
                    score:  vm.score,
                    onContinue: { vm.continueGame() },
                    onRestart:  { vm.newGame() }
                )
            }
        }
        .gesture(
            DragGesture(minimumDistance: 30, coordinateSpace: .global)
                .onEnded { v in
                    let dx = v.translation.width, dy = v.translation.height
                    if abs(dx) > abs(dy) { vm.move(dx > 0 ? .right : .left) }
                    else                 { vm.move(dy > 0 ? .down  : .up)   }
                }
        )
    }
}

// MARK: - 标题
struct TitleView: View {
    var body: some View {
        VStack(spacing: 4) {
            Text("2048")
                .font(.system(size: 60, weight: .heavy, design: .rounded))
                .foregroundColor(.chinaRed)
            Text("华  韵")
                .font(.system(size: 20, weight: .semibold))
                .foregroundColor(.deepBrown)
                .tracking(6)
        }
        .padding(.top, 6)
    }
}

// MARK: - 分数区
struct ScoreView: View {
    let score: Int
    let highScore: Int
    var body: some View {
        HStack(spacing: 14) {
            ScoreCard(title: "当前分数", value: score)
            ScoreCard(title: "历史最高", value: highScore)
        }
    }
}

struct ScoreCard: View {
    let title: String
    let value: Int
    var body: some View {
        VStack(spacing: 6) {
            Text(title)
                .font(.system(size: 15, weight: .medium))
                .foregroundColor(Color(red: 0.93, green: 0.82, blue: 0.70))
            Text("\(value)")
                .font(.system(size: 32, weight: .bold, design: .rounded))
                .foregroundColor(.white)
                .contentTransition(.numericText())
                .animation(.spring(response: 0.3), value: value)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .background(Color.deepBrown)
        .cornerRadius(14)
    }
}

// MARK: - 棋盘
struct BoardView: View {
    let grid: [[Int]]
    var body: some View {
        GeometryReader { geo in
            let gap: CGFloat  = 8
            let side          = geo.size.width
            let cell          = (side - gap * 5) / 4
            ZStack {
                RoundedRectangle(cornerRadius: 14).fill(Color.boardColor)
                // 空格底板
                VStack(spacing: gap) {
                    ForEach(0..<4, id: \.self) { _ in
                        HStack(spacing: gap) {
                            ForEach(0..<4, id: \.self) { _ in
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(Color.emptyCellColor)
                                    .frame(width: cell, height: cell)
                            }
                        }
                    }
                }.padding(gap)
                // 数字格子
                VStack(spacing: gap) {
                    ForEach(0..<4, id: \.self) { r in
                        HStack(spacing: gap) {
                            ForEach(0..<4, id: \.self) { c in
                                TileView(value: grid[r][c], size: cell)
                            }
                        }
                    }
                }.padding(gap)
            }
        }
        .aspectRatio(1, contentMode: .fit)
    }
}

// MARK: - 数字格子
struct TileView: View {
    let value: Int
    let size: CGFloat

    var body: some View {
        ZStack {
            if value > 0 {
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.tileBg(value))
                    .frame(width: size, height: size)
                    .shadow(color: .black.opacity(0.18), radius: 3, x: 0, y: 2)
                Text(label)
                    .font(.system(size: fontSize, weight: .heavy, design: .rounded))
                    .foregroundColor(Color.tileFg(value))
                    .minimumScaleFactor(0.4)
                    .lineLimit(1)
                    .transition(.scale(scale: 0.5).combined(with: .opacity))
            } else {
                Color.clear.frame(width: size, height: size)
            }
        }
        .animation(.spring(response: 0.18, dampingFraction: 0.65), value: value)
    }

    var label: String {
        value >= 10000 ? "\(value / 1000)K" : "\(value)"
    }
    var fontSize: CGFloat {
        switch value {
        case ..<100:   return size * 0.44
        case ..<1000:  return size * 0.36
        case ..<10000: return size * 0.28
        default:       return size * 0.22
        }
    }
}

// MARK: - 新游戏按钮
struct NewGameButton: View {
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                Image(systemName: "arrow.clockwise.circle.fill").font(.system(size: 22))
                Text("新游戏").font(.system(size: 22, weight: .bold))
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 17)
            .background(Color.chinaRed)
            .cornerRadius(14)
        }
    }
}

// MARK: - 游戏说明
struct InstructionView: View {
    var body: some View {
        VStack(spacing: 8) {
            HStack(spacing: 6) {
                Image(systemName: "hand.draw.fill")
                    .foregroundColor(.chinaRed).font(.system(size: 16))
                Text("游戏说明")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.deepBrown)
            }
            Text("上下左右滑动屏幕，让相同数字的方块合并在一起。\n当出现\u{00a0}2048\u{00a0}时，您就赢啦！")
                .font(.system(size: 15))
                .foregroundColor(.textBrown)
                .multilineTextAlignment(.center)
                .lineSpacing(5)
        }
        .padding(.vertical, 14).padding(.horizontal, 16)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(red: 0.929, green: 0.878, blue: 0.784).opacity(0.9))
        )
        .padding(.bottom, 24)
    }
}

// MARK: - 胜利 / 失败 覆盖层
struct StatusOverlay: View {
    let status: GameStatus
    let score:  Int
    let onContinue: () -> Void
    let onRestart:  () -> Void

    var isWon: Bool { status == .won }

    var body: some View {
        ZStack {
            Color.black.opacity(0.68).ignoresSafeArea()
            VStack(spacing: 22) {
                Text(isWon ? "🏆" : "🌸").font(.system(size: 64))

                Text(isWon ? "恭喜！您赢了！" : "游戏结束")
                    .font(.system(size: 32, weight: .heavy))
                    .foregroundColor(isWon
                        ? Color(red: 0.941, green: 0.776, blue: 0.267)
                        : .white)

                Text(isWon ? "您凑出了 2048！太厉害了！" : "本局得分：\(score) 分")
                    .font(.system(size: 19))
                    .foregroundColor(.white.opacity(0.9))
                    .multilineTextAlignment(.center)

                VStack(spacing: 14) {
                    if isWon {
                        Button(action: onContinue) {
                            Text("继续挑战更高分")
                                .font(.system(size: 19, weight: .bold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 15)
                                .background(Color(red: 0.616, green: 0.490, blue: 0.353))
                                .cornerRadius(13)
                        }
                    }
                    Button(action: onRestart) {
                        Text("重新开始")
                            .font(.system(size: 19, weight: .bold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 15)
                            .background(Color.chinaRed)
                            .cornerRadius(13)
                    }
                }
                .padding(.horizontal, 28)
            }
            .padding(36)
            .background(
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color(red: 0.18, green: 0.09, blue: 0.04))
            )
            .padding(.horizontal, 26)
        }
    }
}

#Preview { ContentView() }
