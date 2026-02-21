# 2048 华韵 🀄

> 温暖中国风 · 适老化设计 · iPhone 原生应用

一款基于经典 [2048](https://github.com/gabrielecirulli/2048) 玩法，采用 SwiftUI 开发的 iPhone 游戏。以温暖的中国传统色彩为主题，专为适老化场景设计，界面全程中文。

---

## 截图预览

| 游戏主界面 | 胜利提示 |
|:---:|:---:|
| 宣纸米色背景 · 棕木棋盘 | 恭喜您赢了！ |

---

## 功能特性

- **经典 2048 玩法** — 上下左右滑动合并相同数字，凑出 2048 即可获胜
- **温暖中国风配色** — 宣纸米色背景、中国红标题、金黄高值格子、胭脂红 2048 格
- **适老化设计**
  - 标题字号 60pt，分数字号 32pt，格子数字自适应大字
  - 高对比度配色，深棕文字搭配暖色背景
  - 大触控面积按钮（高度 ≥ 56pt）
  - 中文游戏说明，清晰直观
- **分数持久化** — 历史最高分本地保存，重启不丢失
- **胜利/失败弹窗** — 提供"继续挑战"与"重新开始"两种选项
- **全程中文界面** — 标题、按钮、提示、说明一律使用简体中文

---

## 技术栈

| 项目 | 版本 |
|------|------|
| 语言 | Swift 6.2.3 |
| UI 框架 | SwiftUI |
| 开发工具 | Xcode 26.2 (Build 17C52) |
| 最低部署版本 | iOS 18.0 |
| 目标平台 | iPhone（竖屏） |
| 架构模式 | MVVM（ObservableObject + @MainActor） |

---

## 项目结构

```
Game2048/
├── Game2048.xcodeproj/             # Xcode 工程配置
│   └── project.pbxproj
└── Game2048/                       # 源码目录
    ├── Game2048App.swift            # App 入口（@main）
    ├── GameModel.swift              # 2048 核心逻辑（纯值类型）
    ├── GameViewModel.swift          # 状态管理（@MainActor ObservableObject）
    ├── ContentView.swift            # 全部 SwiftUI 视图
    ├── Info.plist                   # 应用配置
    └── Assets.xcassets/            # 资源文件（图标、主题色）
```

### 核心模块说明

| 文件 | 职责 |
|------|------|
| `GameModel.swift` | 4×4 网格状态、四向滑动合并算法、胜负判断、随机新格生成 |
| `GameViewModel.swift` | 连接 Model 与 View，分数持久化，游戏流程控制 |
| `ContentView.swift` | 标题、分数卡、棋盘网格、格子视图、说明区、胜负覆盖层 |

---

## 主题配色

| 色彩 | 用途 | Hex |
|------|------|-----|
| 宣纸米色 | 页面背景 | `#F5E6C8` |
| 棕木色 | 棋盘背景 | `#9D7D5A` |
| 中国红 | 标题 / 按钮 | `#C0392B` |
| 深棕红 | 分数卡背景 | `#8B4513` |
| 金黄 | 128 格子 | `#F0C644` |
| 胭脂红 | 2048 格子 | `#8B0000` |

---

## 快速开始

### 环境要求

- macOS 15 或更高版本
- Xcode 16 或更高版本（已在 Xcode 26.2 验证）
- iPhone 模拟器或真机（iOS 18.0+）

### 构建与运行

```bash
# 克隆仓库
git clone https://github.com/tusinami/Game2048.git
cd Game2048

# 在 iPhone 17 模拟器上构建并运行
xcodebuild \
  -project Game2048.xcodeproj \
  -scheme Game2048 \
  -destination 'platform=iOS Simulator,name=iPhone 17' \
  -configuration Debug \
  build

# 安装到模拟器（替换为您的模拟器 UDID）
xcrun simctl install booted \
  ~/Library/Developer/Xcode/DerivedData/Game2048-*/Build/Products/Debug-iphonesimulator/Game2048.app

# 启动应用
xcrun simctl launch booted com.wangxiong.game2048
```

或直接用 Xcode 打开 `Game2048.xcodeproj`，选择目标设备后按 `⌘ + R` 运行。

---

## 游戏玩法

1. 启动游戏后，棋盘上随机出现两个数字格子（2 或 4）
2. 向上 / 下 / 左 / 右滑动屏幕，所有格子朝该方向移动
3. 两个相同数字的格子相撞时自动合并，分值翻倍
4. 每次移动后，棋盘空白处随机生成一个新格子
5. 当棋盘出现 **2048** 时，游戏胜利；棋盘填满且无法合并时，游戏结束

---

## 致谢

本项目游戏机制参考自 [gabrielecirulli/2048](https://github.com/gabrielecirulli/2048)（MIT License），在此基础上进行了以下改造：

- 原版为 Web（HTML/CSS/JS），本版本改为 **Swift / SwiftUI 原生 iOS 应用**
- 新增**温暖中国风**视觉主题
- 针对**老年用户**进行适老化交互优化
- 界面语言全部改为**简体中文**

---

## 版本历史

| 版本 | 日期 | 说明 |
|------|------|------|
| v1.0.0 | 2026-02-21 | 初始版本：SwiftUI 重写，中国风主题，适老化设计 |

---

## License

MIT License — 详见 [LICENSE](LICENSE) 文件。
