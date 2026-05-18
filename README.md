# PropertyPay

PropertyPay 是一个智慧物业缴费项目，目前包含 **Qt Quick / QML + C++ 客户端** 和 **Node.js + TypeScript 后端骨架**。项目目标是实现一个具有现代化 UI、苹果风圆角卡片风格、可跨 macOS / Linux / iOS 运行，并可逐步接入真实后端服务的物业缴费系统。

第一阶段以 **本地模拟数据 Demo** 为主，重点完成 UI、页面流转、账单展示、模拟缴费和项目工程结构搭建。后续阶段逐步接入 C++ 业务层、SQLite 本地数据库、HTTP API、真实后端服务和多平台发布流程。

需要注意：Qt 客户端和 Node.js 后端必须保持边界清晰。客户端当前使用 C++ Manager Mock 数据和模拟支付，不直接连接 MySQL / Redis，也不在客户端中保存数据库账号、支付密钥或后端私钥。后端代码放在 `server/` 目录，当前先提供 Express Mock API，后续再接入 MySQL、Redis、支付接口、React Admin、React Web 和小程序。

---

## 1. 项目目标

### 1.1 短期目标：V1 本地 Demo

V1 版本的目标是快速落地一个可运行、可展示、可扩展的 Qt Quick 物业缴费客户端。

核心目标包括：

* 使用 Qt Quick / QML 构建现代化桌面 UI。
* 实现苹果风格的浅色界面、圆角卡片、统一间距和简洁布局。
* 完成首页 Dashboard、账单缴费、缴费记录、房屋信息、设置等基础页面。
* 使用本地模拟数据展示账单和缴费记录。
* 支持点击“缴费”按钮后更新账单状态。
* 搭建清晰的 QML 页面、组件、状态管理结构。
* 为后续 C++ 业务逻辑、数据库和后端 API 接入预留接口。

### 1.2 中期目标：本地数据持久化

中期目标是将本地模拟数据迁移到真实数据层。

计划实现：

* C++ `BillManager` 管理账单业务。
* C++ `UserManager` 管理用户和房屋信息。
* SQLite 存储账单、房屋、缴费记录。
* QML 通过 C++ 暴露的对象获取数据和触发业务行为。
* 支持本地账单状态持久化。

### 1.3 长期目标：跨平台完整应用

长期目标是实现一个完整的跨平台物业缴费客户端。

计划支持：

* macOS 桌面端运行和打包。
* Linux 桌面端运行和打包。
* iOS 模拟器和真机适配。
* 登录 / 注册。
* 账单查询。
* 缴费模拟或真实支付接口对接。
* 缴费记录查询。
* 房屋绑定和用户信息管理。
* 后端 API 接入。
* 多平台 Release 构建流程。

---

## 2. 技术栈

| 模块     | 技术                        |
| ------ | ------------------------- |
| UI 层   | Qt Quick / QML            |
| 业务逻辑   | C++17                     |
| 构建系统   | CMake                     |
| 桌面平台   | macOS / Linux             |
| 移动平台   | iOS                       |
| V1 数据源 | C++ Client Manager Mock 数据 |
| 后端服务   | Node.js / TypeScript / Express |
| 后续数据源  | HTTP API / MySQL / Redis       |
| 开发工具   | Qt Creator                |

---

## 3. 项目结构

推荐项目结构如下：

```text
PropertyPay/
├── CMakeLists.txt
├── main.cpp
├── qml/
│   ├── Main.qml
│   ├── components/
│   │   ├── AppButton.qml
│   │   ├── AppCard.qml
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
│   ├── README.md
│   └── src/
│       ├── app.ts
│       ├── index.ts
│       ├── routes/
│       ├── services/
│       ├── data/
│       └── types/
├── docs/
│   ├── API_CONTRACT.md
│   ├── RELEASE.md
│   └── REVIEW_TEMPLATE.md
└── README.md
```

---

## 4. 目录说明

### 4.1 根目录

```text
PropertyPay/
├── CMakeLists.txt
├── main.cpp
└── README.md
```

根目录保存项目入口文件、构建配置和项目说明文档。

* `CMakeLists.txt`：Qt / C++ 项目的 CMake 构建配置。
* `main.cpp`：程序入口，负责创建 `QGuiApplication` 并加载 QML 模块。
* `README.md`：项目介绍、目标功能和目录结构说明。

---

### 4.2 qml 目录

```text
qml/
├── Main.qml
├── components/
├── pages/
└── stores/
```

`qml/` 是前端 UI 层目录，主要负责界面展示和交互。

* `Main.qml`：应用主入口，负责整体窗口、全局导航和页面切换。
* `components/`：可复用 UI 组件。
* `pages/`：独立业务页面。
* `stores/`：V1 阶段的本地模拟数据和简单状态管理。

---

### 4.3 components 目录

```text
components/
├── AppButton.qml
├── AppCard.qml
├── BillItem.qml
├── SideBar.qml
└── StatCard.qml
```

该目录保存可复用 UI 组件。

| 文件              | 作用                    |
| --------------- | --------------------- |
| `AppButton.qml` | 统一按钮样式，例如蓝色主按钮、圆角、点击态 |
| `AppCard.qml`   | 统一白色圆角卡片样式            |
| `BillItem.qml`  | 单条账单展示组件              |
| `SideBar.qml`   | 左侧导航栏组件               |
| `StatCard.qml`  | 首页统计卡片组件              |

组件层只负责 UI 结构、样式和局部交互，不应该包含复杂业务逻辑。

---

### 4.4 pages 目录

```text
pages/
├── DashboardPage.qml
├── BillPage.qml
├── RecordPage.qml
├── HousePage.qml
└── SettingsPage.qml
```

该目录保存独立页面。

| 页面                  | 功能                               |
| ------------------- | -------------------------------- |
| `DashboardPage.qml` | 首页 Dashboard，展示待缴金额、已缴记录、房屋摘要和公告 |
| `BillPage.qml`      | 账单缴费页，展示待缴账单并支持模拟缴费              |
| `RecordPage.qml`    | 缴费记录页，展示历史缴费记录                   |
| `HousePage.qml`     | 我的房屋页，展示小区、楼栋、房号、面积等信息           |
| `SettingsPage.qml`  | 设置页，展示版本、主题、数据模式等信息              |

页面层负责组织组件和展示业务数据，但不直接处理数据库、网络、多线程等复杂逻辑。

---

### 4.5 stores 目录

```text
stores/
└── BillStore.qml
```

V1 阶段使用 `BillStore.qml` 作为 QML 状态入口，并从 C++ Client Manager 加载 Mock 数据，例如：

* 待缴账单列表。
* 已缴账单列表。
* 房屋信息。
* 用户信息。
* 模拟缴费方法。

当前 `BillStore.qml` 与 C++ `BillManager` / `UserManager` 配合使用：页面仍绑定 QML Store，账单、报修、房屋和停车位数据由 C++ 对象提供。后续可以在 C++ Manager 内部替换为 SQLite 或 HTTP API。

---

### 4.6 src 目录

```text
src/
├── managers/
└── models/
```

`src/` 是 C++ 业务层目录。

#### managers

```text
managers/
├── BillManager.h
├── BillManager.cpp
├── UserManager.h
└── UserManager.cpp
```

该目录保存业务管理类。

| 类             | 作用                  |
| ------------- | ------------------- |
| `BillManager` | 管理账单加载、缴费、状态更新、记录查询 |
| `UserManager` | 管理用户信息、登录状态、房屋信息    |

#### models

```text
models/
├── Bill.h
└── User.h
```

该目录保存基础数据模型。

| 模型     | 作用        |
| ------ | --------- |
| `Bill` | 表示一条账单数据  |
| `User` | 表示用户和业主信息 |

---

### 4.7 docs 目录

```text
docs/
├── API_CONTRACT.md
├── RELEASE.md
└── REVIEW_TEMPLATE.md
```

`docs/` 用于保存项目开发文档。

| 文档                        | 作用                                |
| ------------------------- | --------------------------------- |
| `API_CONTRACT.md`         | 记录 Qt 客户端和 Node.js 后端之间的接口契约 |
| `RELEASE.md`              | 记录版本规划、发布流程和 Release Checklist    |
| `REVIEW_TEMPLATE.md`      | 每次代码修改后的 Review 模板                |

---

### 4.8 server 目录

```text
server/
├── package.json
├── tsconfig.json
├── README.md
└── src/
    ├── app.ts
    ├── index.ts
    ├── routes/
    ├── services/
    ├── data/
    └── types/
```

`server/` 是 Node.js + TypeScript 后端目录，当前使用 Express + 内存 Mock 数据，提供与 Qt 客户端字段对齐的 API。

当前后端目标：

* 提供健康检查、用户、房屋、停车位、账单、缴费记录、水电气用量、公告和报修接口。
* 保持 API Contract 稳定，方便后续 Qt 客户端通过 C++ HTTP Client 接入。
* 在 `services/` 层预留后续 MySQL / Redis / 支付接口接入位置。

---

## 5. 目标功能

### 5.1 首页 Dashboard

首页用于展示用户当前最重要的物业缴费信息。

计划功能：

* 展示本月待缴金额。
* 展示已缴账单数量。
* 展示房屋面积和房屋摘要。
* 展示最近待缴账单。
* 展示小区公告。

示例信息：

```text
本月待缴：￥426.80
已缴账单：18 笔
房屋面积：108㎡
小区公告：电梯维保、车库清洁等
```

---

### 5.2 账单缴费

账单缴费页用于展示当前待缴费用。

计划支持费用类型：

* 物业费。
* 水费。
* 电费。
* 停车费。
* 燃气费。
* 维修基金。

每条账单包含：

```text
账单名称
账单月份
金额
截止日期
缴费状态
操作按钮
```

V1 阶段点击“缴费”后直接将状态从 `待缴` 改为 `已缴`。

---

### 5.3 缴费记录

缴费记录页用于展示历史缴费数据。

计划功能：

* 展示已缴账单。
* 按月份筛选。
* 按费用类型筛选。
* 查看缴费详情。
* 后续支持导出缴费记录。

V1 阶段先展示静态模拟记录。

---

### 5.4 我的房屋

我的房屋页展示用户绑定的房屋信息。

计划字段：

```text
小区名称
楼栋号
房间号
建筑面积
业主姓名
绑定状态
```

后续可扩展：

* 多套房屋切换。
* 房屋绑定。
* 家庭成员管理。

---

### 5.5 设置

设置页用于展示应用信息和基础配置。

计划功能：

* 当前版本。
* 当前数据模式：Mock / SQLite / API。
* 主题设置。
* 缓存清理。
* 关于应用。

---

## 6. UI 风格目标

项目 UI 目标是：

```text
现代
精美
苹果风
统一圆角
卡片式布局
浅色背景
低饱和度色彩
大面积留白
清晰层级
```

### 6.1 设计关键词

* Light Mode。
* Rounded Card。
* Soft Border。
* Clean Layout。
* Minimal Navigation。
* Dashboard First。

### 6.2 基础视觉规范

```text
背景色：#F5F5F7
卡片色：#FFFFFF
主色：#007AFF
正文色：#111827
次级文字：#8E8E93
边框色：#ECECEF
成功色：#16A34A
警告色：#D97706
```

### 6.3 圆角规范

```text
按钮圆角：14-16
普通卡片圆角：20-24
头像圆角：圆形或 14-22
导航项圆角：16
```

---

## 7. 开发阶段规划

### v0.1.0：UI Demo

目标：完成基础页面和本地模拟交互。

任务：

* 搭建 Qt Quick 项目。
* 完成 Main.qml。
* 完成侧边导航。
* 完成首页 Dashboard。
* 完成账单页。
* 完成缴费记录页。
* 完成房屋信息页。
* 完成设置页。

---

### v0.2.0：组件拆分

目标：整理工程结构，提升可维护性。

任务：

* 拆分 `AppCard.qml`。
* 拆分 `AppButton.qml`。
* 拆分 `BillItem.qml`。
* 拆分 `SideBar.qml`。
* 拆分页面到 `qml/pages/`。
* 添加 `BillStore.qml`。

---

### v0.3.0：C++ 业务层

目标：让 QML 调用 C++ 管理业务数据。

任务：

* 添加 `BillManager`。
* 添加 `UserManager`。
* 将 C++ 对象暴露给 QML。
* 将账单状态更新迁移到 C++。

---

### v0.4.0：SQLite 本地数据库

目标：实现账单数据持久化。

任务：

* 添加 SQLite 数据库。
* 创建账单表。
* 创建缴费记录表。
* 创建房屋信息表。
* 实现账单读取和更新。

---

### v0.4.5：Node.js 后端骨架

目标：支持客户端和后端并行开发。

任务：

* 添加 `server/` 独立后端目录。
* 使用 TypeScript + Express 搭建 API 服务。
* 提供与当前 Qt Mock 数据一致的 API。
* 编写 `docs/API_CONTRACT.md`。
* 保持 Qt 客户端可继续独立构建和运行。

---

### v1.0.0：跨平台发布版

目标：形成完整可展示项目。

任务：

* macOS Release 构建。
* Linux Release 构建。
* iOS Simulator 适配。
* README 完善。
* Release 文档完善。
* 项目截图和演示视频。

---

## 8. 构建与运行

### 8.1 Qt Creator 运行

使用 Qt Creator 打开项目后：

```text
Configure Project
选择 Desktop Qt 6.x Kit
Run CMake
Build
Run
```

### 8.2 命令行构建

```bash
cmake -S . -B build -DCMAKE_BUILD_TYPE=Debug
cmake --build build
```

运行程序：

```bash
./build/PropertyPay
```

macOS 下如果生成 `.app`：

```bash
open build/PropertyPay.app
```

### 8.3 后端运行

```bash
cd server
npm install
npm run dev
```

默认地址：

```text
http://localhost:4000
```

后端构建：

```bash
cd server
npm run build
npm start
```

---

## 9. 当前状态

当前项目已经完成：

* Qt Quick 项目创建。
* `qml/Main.qml` 页面加载成功。
* 首页和基础页面 Demo 可运行。
* macOS 下项目可启动。
* 已完成 v0.2.0 组件拆分基础结构。
* 已建立 `qml/components`、`qml/pages`、`qml/stores`。
* 已添加 `BillStore.qml`，用于 V1 mock 账单状态管理。
* 已添加燃气费账单类型。
* 已添加报修提交和历史报修记录页面。
* 已扩展历史缴费记录数据。
* 已支持设置页切换深色模式 / 浅色模式。
* 已为历史缴费记录添加月份和费用类型筛选。
* 已为历史报修记录添加状态筛选和详情查看。
* 已修复浅色模式下主按钮文字对比度问题。
* 已添加水、电、燃气本月用量展示。
* 已在账单行中展示水电气用量 / 停车位信息。
* 已在房屋信息页补充住户联系电话、常住人数、停车位、车牌号和绑定状态。
* 首页已将待缴账单替换为水 / 电 / 燃气使用趋势图。
* 趋势图使用柱状图，支持切换水 / 电 / 燃气，X 轴为月份，Y 轴为当前指标单位。
* 趋势图坐标轴固定，柱子区域可左右滑动，默认展示最近 5 个月。
* 趋势图柱子使用圆角。
* 我的房屋页已改为紧凑列表，支持多套房屋和多个停车位展示。
* 已修复本月水电气用量卡片中的数字 / 单位对齐与溢出问题。
* 账单缴费页和历史缴费页改为明细列表内部上下滑动，账单列表底部边界更低。
* 历史缴费页支持点击“选择时间”打开半透明年份 / 月份选择面板，并按费用类型筛选。
* 月份选择面板覆盖在列表上方，不推动下方内容；年份可用左右箭头切换。
* 已删除所有页面右上角全局搜索框。
* 报修记录页已增加“搜索报修记录”输入框。
* 所有筛选选项选中态改为文字加粗和按钮下沉，不再改变宽度。
* 缴费记录的“选择时间”按钮会直接替换为已选月份，避免旁边漂浮日期，也避免文字超出边界。
* 报修页已增加图片上传入口和本地缩略图占位展示。
* 已添加 C++ `BillManager`，提供待缴账单、历史缴费、水电气用量趋势、公告和报修记录 Mock 数据。
* 已添加 C++ `UserManager`，提供当前用户、多房屋和多停车位 Mock 数据。
* 已将 `BillManager` / `UserManager` 暴露给 QML，`BillStore.qml` 启动时从 C++ Manager 加载数据。
* 模拟缴费和报修提交已转发到 C++ Manager，同时同步更新 QML 列表。
* 已在 C++ `UserManager` 中加入当前房屋状态，房屋页点击房屋后会刷新首页标题、房屋面积和当前房屋停车位列表。
* 历史缴费记录已支持详情弹窗，详情数据通过 C++ `BillManager::paidBillDetail()` 提供，并在 QML 中补充当前房屋上下文。
* 已添加 `server/` Node.js + TypeScript + Express 后端骨架。
* 后端已提供健康检查、用户、房屋、停车位、账单、缴费记录、水电气用量、公告和报修 Mock API。
* 已添加 `docs/API_CONTRACT.md`，记录 Qt 客户端和 Node.js 后端的第一版接口契约。

下一步计划：

* 为 Qt C++ 层增加 `ApiClient`，让 `BillManager` / `UserManager` 可以在 Mock 和 HTTP API 之间切换。
* 为 Node.js 后端补充数据库设计和 Repository 层。
* 将报修图片上传从 Mock 占位升级为系统文件选择。
* 在 C++ Manager 内部继续拆分账单、报修、用量趋势等领域模型。
* 编写 Release 文档。

### 控制台提示说明

Debug 运行时可能出现：

```text
QML debugging is enabled. Only use this in a safe environment.
```

这是 Qt Debug / QML 调试服务提示，不是应用逻辑错误。发布或演示时可使用 Release 构建，或在 Qt Creator 中关闭 QML debugging 参数。

Debug 运行时也可能出现字体别名提示：

```text
qt.qpa.fonts: Populating font family aliases took ... Replace uses of missing font family "Sans Serif" ...
```

这是 Qt 字体回退性能提示，不影响页面加载。后续可以统一指定 macOS / Linux 可用字体族来消除该提示。

macOS 上可能出现：

```text
error messaging the mach port for IMKCFRunLoopWakeUpReliable
```

这是 macOS 输入法框架 IMK 的系统日志，通常不影响 Qt 应用运行。
