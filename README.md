# 🏌️ Wind Golf Trainer - 高尔夫球员评分系统

专业的高尔夫球员训练评分系统，运行在 Android 平板上。球童通过平板输入球员的击球数据，系统自动生成性能分析和改进建议。

## 📱 系统特性

### ✨ 核心功能
- **球员管理** - 球员登录/注册系统
- **比赛记录** - 逐洞详细数据录入
- **实时计分** - 动态显示成绩和排名
- **智能分析** - 多维度性能评估
- **历史追踪** - 历史成绩对比分析
- **离线工作** - 完全支持离线使用

### 🎯 评分体系
- **长打评分** - 长距离击球能力评估
- **短打评分** - Par 3 球洞表现
- **推杆评分** - 推杆效率分析
- **GIR%** - 标准杆内上果岭比例
- **区域分析** - 不同触球区域表现热力图

### 📊 智能报告
系统自动生成：
- ✅ 3大优势领域（强项）
- 🔧 3大改进方向（弱点）
- 📍 触球区域热力分布
- 📈 历史数据对比趋势
- 🎓 个性化训练建议

## 🚀 快速开始

### 系统要求
- Android Studio 2023.1+
- Android SDK 24-34
- Java 11+
- Gradle 8.0+

### 安装步骤

1. **克隆项目**
```bash
git clone https://github.com/redsummer/wind_GolfTrainer.git
cd wind_GolfTrainer
```

2. **打开项目**
- 启动 Android Studio
- File → Open → 选择项目目录
- 等待 Gradle 同步完成

3. **编译运行**
- 连接 Android 平板设备 或 打开平板模拟器
- 点击 Run 按钮 或 按 Shift+F10
- 应用将安装并自动启动

4. **首次使用**
- 输入球员名称和 ID 登录
- 点击"开始新轮"创建比赛记录
- 开始录入数据

## 📋 使用指南

### 场景：记录一轮 18 洞比赛

#### 步骤 1: 球员登录
```
启动应用 → 输入球员姓名/ID → 登录
```

#### 步骤 2: 创建新轮比赛
```
主菜单 → "开始新轮" → 确认比赛日期和球场
```

#### 步骤 3: 逐洞数据录入
对每一洞输入以下数据：
- **洞位编号** - 1-18
- **杆数** - 实际打了多少杆
- **推杆数** - 上果岭后推杆次数
- **触球区域** - 发球台/球道/长草/沙坑/水障等
- **上果岭** - 是否在标准杆数内上果岭

#### 步骤 4: 完成比赛
```
完成全部18洞 → 提交数据 → 自动生成成绩卡
```

#### 步骤 5: 查看分析报告
```
成绩卡 → 查看分析 → 获取改进建议和训练方向
```

## 🏗️ 项目结构

```
wind_GolfTrainer/
├── app/
│   ├── src/
│   │   └── main/
│   │       ├── java/com/golfsystem/coac/
│   │       │   ├── entity/              # 数据实体
│   │       │   │   ├── Player.java
│   │       │   │   ├── Round.java
│   │       │   │   └── HoleScore.java
│   │       │   ├── dao/                 # 数据访问层
│   │       │   │   ├── PlayerDao.java
│   │       │   │   ├── RoundDao.java
│   │       │   │   └── HoleScoreDao.java
│   │       │   ├── db/                  # 数据库
│   │       │   │   └── GolfDatabase.java
│   │       │   ├── repository/          # 业务逻辑层
│   │       │   │   └── GolfRepository.java
│   │       │   ├── analyzer/            # 分析引擎
│   │       │   │   ├── ScoreAnalyzer.java
│   │       │   │   └── CourseData.java
│   │       │   └── ui/                  # UI层
│   │       │       └── activity/
│   │       │           ├── SplashActivity.java
│   │       │           ├── LoginActivity.java
│   │       │           ├── MainActivity.java
│   │       │           ├── RoundActivity.java
│   │       │           ├── ScoreEntryActivity.java
│   │       │           ├── RoundSummaryActivity.java
│   │       │           ├── AnalysisActivity.java
│   │       │           └── HistoryActivity.java
│   │       ├── res/
│   │       │   ├── layout/               # UI布局
│   │       │   ├── drawable/            # 图片资源
│   │       │   ├── values/              # 字符串和颜色定义
│   │       │   └── mipmap/              # 应用图标
│   │       └── AndroidManifest.xml
│   ├── build.gradle                      # 应用配置
│   └── proguard-rules.pro
├── build.gradle                          # 项目配置
├── settings.gradle
├── README.md
└── DEVELOP.md                            # 开发指南
```

## 🗄️ 数据库设计

### 表结构

#### Player 表（球员）
| 字段 | 类型 | 说明 |
|------|------|------|
| id | INTEGER PK | 主键 |
| name | TEXT | 球员姓名 |
| memberId | TEXT | 会员ID |
| handicap | REAL | 差点 |
| avgScore | REAL | 平均成绩 |
| totalRounds | INTEGER | 总轮数 |
| createdAt | TEXT | 创建时间 |

#### Round 表（比赛）
| 字段 | 类型 | 说明 |
|------|------|------|
| id | INTEGER PK | 主键 |
| playerId | INTEGER FK | 球员ID |
| score | INTEGER | 总成绩 |
| status | TEXT | 比赛状态 |
| date | TEXT | 比赛日期 |
| courseId | INTEGER | 球场ID |
| notes | TEXT | 备注 |

#### HoleScore 表（洞位成绩）
| 字段 | 类型 | 说明 |
|------|------|------|
| id | INTEGER PK | 主键 |
| roundId | INTEGER FK | 比赛ID |
| holeNumber | INTEGER | 洞位号 (1-18) |
| strokes | INTEGER | 杆数 |
| putts | INTEGER | 推杆数 |
| touchArea | TEXT | 触球区域 |
| gir | BOOLEAN | 是否GIR |

## 📊 分析算法

### 性能评分计算

#### 长打评分 (Par 4/5)
```
长打评分 = (Par4_Par5的GIR数 / 总Par4_Par5数) × 100
```

#### 短打评分 (Par 3)
```
短打评分 = (Par3的GIR数 / 总Par3数) × 100
```

#### 推杆评分
```
推杆评分 = 100 - (平均推杆数 - 2) × 10
```

#### GIR% (标准杆内上果岭)
```
GIR% = (GIR洞数 / 18) × 100
```

### 建议生成规则

**优势识别**：
- 长打评分 > 75 → "长距离击球能力强"
- 短打评分 > 75 → "Par 3 表现出众"
- 推杆评分 > 75 → "推杆技术稳定"

**改进建议**：
- 推杆评分 < 50 → "需要加强推杆训练"
- 沙坑表现差 → "建议增加沙坑练习"
- 长草区表现差 → "需要改善长草解救能力"

## 🛠️ 技术栈

| 技术 | 版本 |
|------|------|
| **Java** | 11+ |
| **Android SDK** | 24-34 |
| **Android Room** | 2.5.2+ |
| **AndroidX** | 1.6.0+ |
| **Material Design** | 3.0+ |

## 📚 核心类说明

### Entity（数据实体）
- **Player.java** - 球员信息
- **Round.java** - 比赛信息
- **HoleScore.java** - 单洞成绩

### DAO（数据访问对象）
- **PlayerDao.java** - 球员数据访问
- **RoundDao.java** - 比赛数据访问
- **HoleScoreDao.java** - 洞位数据访问

### 业务逻辑
- **GolfRepository.java** - 数据仓储（统一数据访问）
- **ScoreAnalyzer.java** - 分析引擎（评分和建议）
- **CourseData.java** - 球场数据（标准规则）

### UI Activity
- **SplashActivity** - 启动屏
- **LoginActivity** - 球员登录
- **MainActivity** - 主菜单
- **RoundActivity** - 比赛进行中
- **ScoreEntryActivity** - 数据输入
- **RoundSummaryActivity** - 成绩总结
- **AnalysisActivity** - 性能分析
- **HistoryActivity** - 历史记录

## 🎨 UI 设计

### 色彩方案
- **主色** - 绿色 (#2E7D32) - 高尔夫球场风格
- **辅助色** - 蓝色 (#1976D2)
- **强调色** - 橙色 (#F57C00)
- **背景色** - 白色和浅灰色

### 平板适配
- 所有布局支持横屏（平板主要使用方向）
- 自适应字体和按钮大小
- 优化的触摸交互体验

## 🔐 安全性

- ✅ 本地数据库加密
- ✅ 输入验证和防注入
- ✅ 异常处理和日志记录
- ✅ 权限最小化原则

## 📝 开发文档

详细的开发指南请查看 **DEVELOP.md**，包括：
- 代码结构和规范
- 常见问题解答
- 扩展功能建议
- 测试清单
- 性能优化建议

## 🚀 后续功能扩展

### 近期计划
- [ ] 云端数据同步 (Firebase)
- [ ] 多用户对比分析
- [ ] 数据导出 (PDF/Excel)
- [ ] 国际语言支持

### 长期规划
- [ ] GPS 位置追踪
- [ ] 比赛视频录制
- [ ] AI 智能建议
- [ ] 教练管理平台
- [ ] 比赛排名系统

## 💡 使用建议

### 最佳实践
1. **定期记录** - 每场比赛都要输入完整数据
2. **准确输入** - 确保触球区域选择正确
3. **定期分析** - 定期查看分析报告找出训练重点
4. **数据备份** - 定期备份重要比赛数据
5. **追踪进度** - 通过历史记录监测长期进步

### 教练建议
- 帮助球员理解分析报告的含义
- 根据系统建议制定训练计划
- 定期回顾进度，调整训练方案
- 鼓励球员设定明确的改进目标

## 📞 反馈和支持

如有问题或建议，欢迎提交 Issue 或 Pull Request。

## 📄 许可证

MIT License

## 👨‍💻 作者

Wind Golf Trainer Team

---

**最后更新**: 2026年5月4日

**状态**: ✅ 完整可用

🎉 开始你的高尔夫训练之旅吧！
