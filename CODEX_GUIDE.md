# CODEX_GUIDE.md

本文件用于约束 AI / Codex / ChatGPT 在 PropertyPay 项目中的开发行为。任何由 AI 生成、修改或重构的代码，都必须遵守本文档中的架构规范、UI 规范、代码规范和 Review 规范。

PropertyPay 当前包含两个可并行开发的部分：基于 **Qt Quick / QML + C++** 的跨平台客户端，以及位于 `server/` 目录下的 **Node.js + TypeScript** 后端服务骨架。项目强调现代化 UI、清晰分层、可维护代码和可持续迭代。

---

## 1. AI 开发总原则

AI 在本项目中不是简单生成代码，而是作为工程协作助手参与开发。

每次开发必须遵守以下原则：

* 不破坏现有可运行状态。
* 不随意重写整个项目。
* 不删除已有功能，除非明确说明原因。
* 不引入与当前任务无关的大量新依赖。
* 不把 UI、业务逻辑、数据库逻辑混在一起。
* 不生成无法编译、无法运行、无法解释的代码。
* 每次修改后必须说明修改目标、修改文件、验证方式和 Review 结果。

如果需求不明确，AI 应优先保持项目结构稳定，在最小范围内完成任务。

---

## 2. 项目技术栈约束

```text
UI 层：Qt Quick / QML
业务层：C++17
构建系统：CMake
开发工具：Qt Creator
目标平台：macOS / Linux / iOS
客户端数据：C++ Manager Mock / 后续 HTTP API
后端服务：Node.js + TypeScript + Express
后续数据：MySQL / Redis / 支付服务
```

AI 不应擅自切换技术栈，例如：

* 不应把 Qt Quick 改成 Qt Widgets。
* 不应把 CMake 改成 qmake。
* 不应把 C++ 业务层改成 Python / Node.js。
* 不应把本地客户端项目改成 Web 项目。
* Node.js 后端代码必须放在 `server/`，不能混入 `qml/` 或 `src/` 客户端目录。

除非用户明确要求，否则默认继续使用 Qt Quick / QML + C++ + CMake。

---

## 3. 项目结构规范

推荐项目结构：

```text
PropertyPay/
├── CMakeLists.txt
├── main.cpp
├── qml/
│   ├── Main.qml
│   ├── components/
│   │   ├── AppButton.qml
│   │   ├── AppCard.qml
│   │   ├── AppSwitch.qml
│   │   ├── BillItem.qml
│   │   ├── SideBar.qml
│   │   └── StatCard.qml
│   ├── pages/
│   │   ├── DashboardPage.qml
│   │   ├── BillPage.qml
│   │   ├── RecordPage.qml
│   │   ├── HousePage.qml
│   │   └── SettingsPage.qml
│   └── stores/
│       └── BillStore.qml
├── src/
│   ├── managers/
│   │   ├── BillManager.h
│   │   ├── BillManager.cpp
│   │   ├── UserManager.h
│   │   └── UserManager.cpp
│   └── models/
│       ├── Bill.h
│       └── User.h
├── server/
│   ├── package.json
│   ├── tsconfig.json
│   └── src/
│       ├── routes/
│       ├── services/
│       ├── data/
│       └── types/
└── docs/
    ├── CODEX_GUIDE.md
    ├── API_CONTRACT.md
    ├── RELEASE.md
    └── REVIEW_TEMPLATE.md
```

### 3.1 qml/components

用于存放可复用 UI 组件。

组件应尽量通用，不直接绑定具体业务。

例如：

* `AppCard.qml`：统一圆角卡片。
* `AppButton.qml`：统一按钮。
* `AppSwitch.qml`：统一开关。
* `BillItem.qml`：账单列表项。
* `SideBar.qml`：侧边导航栏。
* `StatCard.qml`：首页数据卡片。

### 3.2 qml/pages

用于存放页面级 QML 文件。

页面可以组合多个组件，但不应包含大量重复 UI 代码。

### 3.3 qml/stores

V1 阶段用于保存本地 mock 数据和轻量状态。

后续如果接入 C++ Manager，Store 应逐步变薄，只负责 QML 层状态适配。

### 3.4 src/managers

用于保存 C++ 业务逻辑管理类。

例如：

* 账单加载。
* 缴费状态更新。
* 用户登录状态。
* 房屋信息管理。
* 数据库访问。

### 3.5 src/models

用于保存 C++ 数据模型。

例如：

* `Bill`。
* `User`。
* `House`。
* `PaymentRecord`。

### 3.6 server

`server/` 用于 Node.js + TypeScript 后端开发。

后端代码必须保持分层：

* `routes/`：HTTP 路由和请求参数校验。
* `services/`：业务逻辑。
* `data/`：当前阶段的 Mock 数据，后续可替换为数据库访问。
* `types/`：领域类型和接口字段。

后端可以引入 Express、Zod、数据库驱动、Redis 客户端等服务端依赖，但不能把这些依赖引入 Qt 客户端。

---

## 4. 分层开发规范

项目必须保持 UI 层和业务层分离。

### 4.1 QML 层允许做什么

QML 可以负责：

* 页面布局。
* 组件组合。
* 动画。
* 页面切换。
* 简单点击事件。
* 简单状态展示。
* 简单金额、日期格式化。
* 调用 C++ 暴露的方法。

### 4.2 QML 层不应该做什么

QML 不应该负责：

* 数据库读写。
* 复杂账单计算。
* 网络请求重试。
* 文件导出。
* 多线程任务。
* 支付流程核心状态机。
* 大量业务规则判断。

### 4.3 C++ 层应该做什么

C++ 负责：

* 业务逻辑。
* 数据模型。
* 数据持久化。
* 网络请求。
* 文件读写。
* 多线程。
* 跨平台系统能力封装。

### 4.4 推荐调用方式

推荐结构：

```text
QML Page
  ↓
QML Component
  ↓
QML Store / C++ Manager
  ↓
SQLite / HTTP API / Local File
```

QML 页面不直接访问数据库，必须通过 Manager 或 Store。

后端推荐结构：

```text
HTTP Route
  ↓
Service
  ↓
Mock Data / Repository
  ↓
Future MySQL / Redis / Payment Provider
```

Qt 客户端接入后端时，应通过 C++ API Client 调用 HTTP，再由 Manager 暴露给 QML。QML 不直接拼接后端 URL。

---

## 5. UI 风格规范

PropertyPay 的 UI 风格应尽量接近现代苹果风格。

关键词：

```text
简约
干净
浅色
圆角
卡片
柔和阴影
黑白灰为主
蓝色作为强调色
少量状态色
统一间距
大面积留白
```

---

## 6. 颜色规范

整体以黑、白、灰等简约色调为主，减少高饱和杂色。

### 6.1 基础颜色

```text
页面背景：#F5F5F7
主卡片色：#FFFFFF
一级文字：#111827
二级文字：#6B7280
三级文字：#8E8E93
弱提示文字：#A1A1AA
边框颜色：#E5E7EB
浅边框：#ECECEF
分割线：#F0F0F2
```

### 6.2 强调色

```text
主蓝色：#007AFF
蓝色浅背景：#EAF3FF
成功色：#16A34A
成功浅背景：#E8F8EF
警告色：#D97706
警告浅背景：#FFF3D9
危险色：#EF4444
危险浅背景：#FEE2E2
```

### 6.3 使用原则

* 主界面尽量使用黑、白、灰。
* 蓝色只用于主要按钮、选中态、重要链接。
* 绿色只用于已缴、成功。
* 橙色只用于待缴、提醒、即将截止。
* 红色只用于逾期、失败、删除等危险操作。
* 不允许在同一页面使用过多强色块。

---

## 7. 圆角规范

项目 UI 必须统一使用圆角风格。

推荐值：

```text
小按钮：12
普通按钮：14-16
输入框：14-16
导航项：16
普通卡片：20
大卡片：24
弹窗：24-28
头像：圆形或 18-22
```

QML 示例：

```qml
Rectangle {
    radius: 20
    color: "#FFFFFF"
}
```

如果一个页面里出现多个卡片，圆角应保持统一，不要一个 8、一个 17、一个 30 随意混用。

---

## 8. 阴影规范

Qt Quick 原生阴影实现相对麻烦，可以根据项目阶段采用两种方式。

### 8.1 V1 阶段

V1 阶段优先使用：

* 浅灰背景。
* 白色卡片。
* 细边框。
* 轻微层级差。

示例：

```qml
Rectangle {
    radius: 24
    color: "#FFFFFF"
    border.color: "#ECECEF"
    border.width: 1
}
```

### 8.2 后续阶段

后续可以使用 `MultiEffect` 或单独阴影组件实现柔和阴影。

原则：

* 阴影要轻，不要厚重。
* 不要使用强黑色阴影。
* 阴影只用于浮层、弹窗、重点卡片。

推荐视觉：

```text
轻阴影
低透明度
大模糊半径
小偏移
```

---

## 9. 按钮规范

项目应统一使用 `AppButton.qml`，避免每个页面重复写按钮样式。

### 9.1 主按钮

主按钮用于主要操作，例如：

* 立即缴费。
* 确认支付。
* 保存。

样式：

```text
背景：#007AFF
文字：#FFFFFF
圆角：14-16
高度：40-48
```

### 9.2 次按钮

次按钮用于辅助操作，例如：

* 取消。
* 查看详情。
* 返回。

样式：

```text
背景：#F2F2F7 或 #FFFFFF
文字：#111827
边框：#E5E7EB
圆角：14-16
```

### 9.3 危险按钮

危险按钮用于删除、解绑、退出等操作。

样式：

```text
背景：#FEE2E2
文字：#EF4444
圆角：14-16
```

### 9.4 按钮交互

按钮至少应有：

* 默认态。
* 按下态。
* 禁用态。

不要求 V1 做复杂动画，但不能完全没有反馈。

---

## 10. 开关规范

设置页中的开关应使用统一组件 `AppSwitch.qml`。

开关风格应接近 iOS：

```text
开启：蓝色背景 + 白色圆形滑块在右侧
关闭：浅灰背景 + 白色圆形滑块在左侧
圆角：高度的一半
动画：滑块平滑移动
```

示例视觉：

```text
关闭：[  ○   ]  #E5E5EA
开启：[   ○  ]  #007AFF
```

开关适合用于：

* 自动提醒。
* 深色模式。
* 启用通知。
* 使用本地缓存。

不应把开关用于一次性动作，例如“立即缴费”。

---

## 11. 字体与排版规范

### 11.1 字体原则

优先使用系统默认字体。

```text
macOS / iOS：San Francisco 系统字体
Linux：系统默认 Sans 字体
```

不要强制引入复杂字体文件，除非后续确实需要统一品牌字体。

### 11.2 字号建议

```text
页面标题：28-34
卡片标题：20-24
正文：15-17
辅助文字：12-14
金额大数字：30-38
按钮文字：14-16
```

### 11.3 字重建议

* 页面标题：Bold。
* 卡片标题：Bold 或 DemiBold。
* 正文：Normal。
* 辅助文字：Normal。
* 金额：Bold。

---

## 12. 间距规范

推荐间距：

```text
页面外边距：32
卡片内边距：20 / 24 / 28
组件间距：12 / 16 / 18 / 24
列表项高度：76-92
侧边栏宽度：220-260
```

不得在同一页面中随意使用大量不规则间距，例如 7、13、19、23 等。

---

## 13. QML 代码规范

### 13.1 命名

```text
组件文件：AppCard.qml、BillItem.qml
页面文件：DashboardPage.qml、BillPage.qml
属性：camelCase
信号：camelCase
id：camelCase
```

### 13.2 组件设计

组件应通过 property 暴露配置，例如：

```qml
property string title: ""
property string amount: ""
property bool selected: false
signal clicked()
```

不推荐组件内部硬编码业务数据。

### 13.3 避免重复

如果两个页面出现三次以上相似 UI，应抽成组件。

例如：

* 圆角卡片。
* 蓝色按钮。
* 账单项。
* 状态标签。
* 统计卡片。

### 13.4 禁止过度复杂的 QML

单个 QML 文件过长时应拆分。

建议：

```text
Main.qml：负责整体框架和页面切换
pages/*.qml：负责页面结构
components/*.qml：负责可复用组件
stores/*.qml：负责 mock 数据和轻量状态
```

---

## 14. C++ 代码规范

### 14.1 命名

```text
类名：PascalCase，例如 BillManager
函数名：camelCase，例如 payBill
成员变量：m_ 前缀，例如 m_bills
文件名：类名一致，例如 BillManager.cpp
```

### 14.2 QObject 规范

需要暴露给 QML 的 C++ 类应继承 QObject。

示例：

```cpp
class BillManager : public QObject {
    Q_OBJECT
public:
    explicit BillManager(QObject *parent = nullptr);

    Q_INVOKABLE bool payBill(int billId);
};
```

### 14.3 QML 暴露规范

暴露给 QML 的方法必须清晰、稳定。

不应暴露过多底层细节，例如数据库连接对象、文件路径操作等。

推荐暴露：

```text
getBills()
payBill(id)
getPaymentRecords()
getCurrentUser()
```

不推荐暴露：

```text
executeSql(sql)
openRawFile(path)
modifyInternalStateDirectly()
```

---

## 15. CMake 规范

项目使用 CMake，不使用 qmake。

新增 QML 文件后，必须加入 `qt_add_qml_module`。

示例：

```cmake
qt_add_qml_module(PropertyPay
    URI PropertyPay
    VERSION 1.0
    QML_FILES
        qml/Main.qml
        qml/components/AppCard.qml
        qml/components/AppButton.qml
        qml/pages/DashboardPage.qml
)
```

新增 C++ 文件后，必须加入目标源文件。

示例：

```cmake
qt_add_executable(PropertyPay
    main.cpp
    src/managers/BillManager.cpp
    src/managers/BillManager.h
)
```

修改 CMake 后必须重新 Run CMake。

---

## 16. 平台兼容规范

目标平台包括 macOS、Linux、iOS。

AI 不应随意写死平台专属路径。

禁止：

```text
/Users/jie/xxx
/home/jie/xxx
C:\\Users\\xxx
```

推荐使用 Qt API：

```cpp
QStandardPaths::writableLocation(QStandardPaths::AppDataLocation)
QDir::homePath()
QFileInfo
QDir
```

如果必须写平台相关代码，应使用条件编译并说明原因。

---

## 17. AI 每次输出格式

每次 AI 修改项目，必须按以下结构输出：

```md
## 修改目标

说明这次要解决什么问题。

## 修改文件

- `path/to/file1`
- `path/to/file2`

## 关键设计

解释为什么这样改。

## 代码

给出完整代码或明确 patch。

## 运行方式

说明如何运行、是否需要 Run CMake。

## Review

按照 Review 清单检查。
```

如果只是解释问题，也应说明：

* 当前问题是什么。
* 原因是什么。
* 推荐解决方案是什么。
* 操作步骤是什么。

---

## 18. Review 要求

每次代码修改后必须附带 Review。

Review 不是可选项，是本项目 AI 开发的硬性要求。

### 18.1 Review 模板

```md
## Review

### 修改内容
- [ ] 本次修改目标明确
- [ ] 修改文件列表完整
- [ ] 没有无关改动

### 架构检查
- [ ] UI 逻辑仍在 QML 层
- [ ] 业务逻辑没有塞进页面 QML
- [ ] 可复用 UI 已抽成组件
- [ ] 没有破坏项目目录结构

### UI 检查
- [ ] 使用苹果风简约风格
- [ ] 圆角统一
- [ ] 颜色以黑白灰为主
- [ ] 强调色使用克制
- [ ] 按钮、开关、卡片风格统一
- [ ] 页面间距一致

### 跨平台检查
- [ ] 没有硬编码 macOS / Linux 绝对路径
- [ ] 没有引入单平台 API
- [ ] macOS 可编译
- [ ] Linux 可编译
- [ ] iOS 没有明显不兼容写法

### 编译运行
- [ ] 修改 CMake 后已提醒 Run CMake
- [ ] QML 文件已加入 qml module
- [ ] 无 QML load error
- [ ] 无明显控制台错误

### 风险
- [ ] 是否有未完成 TODO
- [ ] 是否可能引入状态不同步
- [ ] 是否需要后续接 C++ / SQLite
```

---

## 19. Commit 规范

提交信息推荐格式：

```text
feat: add dashboard page
feat: add bill payment page
fix: resolve qml module loading path
refactor: split app card component
style: refine apple-like ui tokens
docs: add codex guide
```

类型说明：

```text
feat：新增功能
fix：修复问题
refactor：重构
style：UI 或格式调整
docs：文档
chore：工程配置
```

---

## 20. 当前阶段开发重点

当前阶段为 V1 / V2 之间。

优先任务：

```text
1. 拆分 Main.qml 中的内联组件
2. 创建 qml/components
3. 创建 qml/pages
4. 创建 qml/stores
5. 保持页面可运行
6. 保持苹果风 UI 统一
7. 每次修改后写 Review
```

暂不优先做：

```text
真实支付接口
复杂登录系统
后端服务
MySQL
iOS 真机发布
App Store 打包
```

---

## 21. AI 禁止事项

AI 不允许：

* 未说明原因直接大规模重写。
* 把项目改成 Web / Electron / React Native。
* 把 Qt Quick 改成 Qt Widgets。
* 在 QML 里写复杂数据库逻辑。
* 在页面文件里重复写大量相同按钮样式。
* 使用过多鲜艳颜色破坏苹果风格。
* 使用不统一的圆角、间距和字体大小。
* 忽略 CMake 中新增 QML 文件。
* 修改后不写 Review。
* 生成只适合 macOS、无法在 Linux/iOS 运行的代码。

---

## 22. 总结

PropertyPay 的 AI 开发核心目标是：

```text
稳定可运行
结构清晰
UI 精美
风格统一
跨平台友好
每次修改可审查
```

AI 每次参与开发时，应先保护现有工程，再做最小必要修改，最后给出 Review。项目 UI 应始终保持苹果风格：黑白灰为主、圆角卡片、轻边框、柔和阴影、克制强调色、统一按钮和开关。
