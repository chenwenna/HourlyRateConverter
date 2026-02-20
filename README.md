# 时薪转换器 (HourlyRateConverter)

> 万物皆有价，时间不例外

一款将时间转化为金钱的iOS应用，通过时薪设置、时间追踪、成本计算三大核心能力，帮助用户量化任何行为的时间成本。

---

## 📱 功能特性

### 核心能力
- **时间追踪** - 支持实时计时和手动输入
- **成本计算** - 将时间换算为金钱成本
- **场景自定义** - 用户可创建任意场景模板
- **智能提醒** - 定时提醒，避免不知不觉浪费时间
- **统计分析** - 查看历史记录，分析时间分布

### 主要场景
- 刷短视频、等人、购物比价
- 工作、学习、运动
- 以及任何你可以自定义的场景

---

## 🏗️ 项目结构

```
HourlyRateConverter/
├── HourlyRateConverterApp.swift              # App入口
├── ContentView.swift                        # 主Tab视图
│
├── Core/                                     # 核心层
│   ├── Models/                               # 数据模型
│   │   ├── UserSettings.swift                # 用户设置
│   │   ├── SceneTemplate.swift               # 场景模板
│   │   └── TimeRecord.swift                 # 时间记录
│   │
│   ├── Data/                                 # 数据层
│   │   └── Repositories/                    # 仓库
│   │       ├── SettingsRepository.swift      # 设置仓库
│   │       ├── SceneRepository.swift         # 场景仓库
│   │       └── TimeRecordRepository.swift     # 记录仓库
│   │
│   ├── Services/                             # 服务层
│   │   ├── TimerService.swift                # 计时服务
│   │   ├── CostCalculatorService.swift       # 成本计算服务
│   │   └── NotificationService.swift          # 通知服务
│   │
│   └── Utilities/                            # 工具类
│       ├── Helpers/
│       │   ├── TimeFormatter.swift           # 时间格式化
│       │   ├── CurrencyFormatter.swift       # 货币格式化
│       │   └── PresetScenes.swift            # 预设场景
│       │
│       └── Constants/
│           └── AppConstants.swift            # 应用常量
│
├── Features/                                 # 功能模块
│   │
│   ├── Timer/                               # 计时功能
│   │   ├── Views/
│   │   │   ├── TimerView.swift               # 计时主页
│   │   │   ├── SceneSelectionView.swift       # 场景选择
│   │   │   ├── TimerRunningView.swift         # 计时进行中
│   │   │   └── CostComparisonView.swift       # 成本对比
│   │   │
│   │   ├── ViewModels/
│   │   │   └── TimerViewModel.swift          # 计时视图模型
│   │   │
│   │   └── Components/
│   │       └── SceneCard.swift               # 场景卡片
│   │
│   ├── Statistics/                          # 统计功能
│   │   └── Views/
│   │       └── StatisticsView.swift          # 统计页
│   │
│   └── Settings/                            # 设置功能
│       ├── Views/
│       │   ├── SettingsView.swift             # 设置主页
│       │   ├── HourlyRateView.swift          # 时薪设置
│       │   ├── SceneManagementView.swift      # 场景管理
│       │   ├── SceneConfigView.swift          # 场景配置
│       │   ├── ReminderSettingsView.swift     # 提醒设置
│       │   ├── AppearanceSettingsView.swift   # 外观设置
│       │   ├── DataManagementView.swift       # 数据管理
│       │   └── AboutView.swift                # 关于
│       │
│       └── Components/
│           └── SceneRow.swift                # 场景行
│
└── Supporting Files/                         # 支持文件
    ├── Info.plist                           # App配置
    └── Entitlements.plist                   # 权限配置
```

---

## 🛠️ 技术栈

- **SwiftUI** - 声明式UI框架
- **SwiftData** - 苹果官方持久化框架
- **UserNotifications** - 本地推送通知
- **MVVM + Repository** - 架构模式

---

## 📦 数据模型

### UserSettings（用户设置）
- 时薪设置（支持分段时薪）
- 提醒配置
- 主题设置

### SceneTemplate（场景模板）
- 场景名称和图标
- 计时模式（实时/手动）
- 成本计算选项
- 提醒配置

### TimeRecord（时间记录）
- 场景信息快照
- 开始/结束时间
- 时间成本
- 节省金额
- 建议文案

---

## 🚀 快速开始

### 环境要求
- macOS 14.0+
- Xcode 15.0+
- iOS 17.0+

### 安装步骤

1. **克隆项目到Mac电脑**

2. **使用Xcode打开项目**
   ```bash
   open HourlyRateConverter/HourlyRateConverter.xcodeproj
   ```
   或者在Xcode中直接打开 `HourlyRateConverter` 文件夹

3. **选择目标设备**
   - iOS Simulator（推荐）
   - 真机（需要开发者账号）

4. **运行项目**
   - 点击 Xcode 的 Run 按钮（⌘R）
   - 或者使用快捷键 `⌘ + R`

---

## 📖 使用指南

### 首次使用

1. **设置时薪**
   - 打开应用 → 设置 → 时薪设置
   - 输入你的时薪，或使用薪资反推计算器

2. **创建场景**
   - 设置 → 场景管理 → 添加新场景
   - 输入场景名称，选择图标

3. **开始计时**
   - 首页 → 选择场景 → 开始计时
   - 实时查看时间成本

### 核心功能

#### 计时功能
- 选择场景 → 开始计时 → 暂停/继续 → 停止 → 查看成本对比

#### 成本对比
- 输入节省金额（如购物省下的钱）
- 查看时间成本 vs 节省金额
- 获得智能建议

#### 统计分析
- 查看今日/本周/本月/本年数据
- 查看历史记录
- 分析时间分布

---

## 🎯 开发计划

### 已完成
- ✅ 产品规划和设计
- ✅ 技术架构设计
- ✅ 核心数据模型
- ✅ 计时功能
- ✅ 成本计算
- ✅ 场景管理
- ✅ 设置页面
- ✅ 统计页面基础

### 待完成
- 🔄 统计图表（Charts）
- 🔄 数据导出功能
- 🔄 Widget小组件
- 🔄 Live Activity
- 🔄 手动输入时间
- 🔄 历史记录详情页
- 🔄 多语言支持
- 🔄 性能优化
- 🔄 测试和修复

---

## 📝 注意事项

1. **iOS开发环境**
   - 此项目需要在Mac电脑上开发
   - 需要安装Xcode
   - 需要有效的Apple Developer账号用于真机调试

2. **权限配置**
   - 通知权限：用于发送计时提醒
   - 后台运行：用于后台计时

3. **数据迁移**
   - SwiftData会自动处理模型版本迁移

---

## 📄 开源协议

本项目仅供学习和个人使用。

---

## 👥 联系我们

如有问题或建议，欢迎反馈！

---

**时薪转换器 - 让每一分钟都有价值** 🕒💰
