# IMPORTANT_CHANGE.md

本文档记录 PropertyPay 项目的重要定位变更。

本次变更的核心目的是：明确项目可以并行开发 **Qt 客户端** 和 **Node.js 后端**，但二者必须保持清晰边界。Qt 客户端仍然不能直接连接 MySQL / Redis，也不能保存数据库账号、支付密钥或后端私钥。Node.js + TypeScript 后端应放在独立的 `server/` 目录中开发。

---

## 1. 重要变更概述

### 变更前理解

项目容易被理解为一个完整的物业缴费系统，包含：

```text
Qt 客户端
Node.js + TypeScript 后端
MySQL 数据库
Redis 缓存
React 管理后台
React Web 端
小程序端
```

这种理解虽然是未来完整形态，但不适合作为当前阶段的开发边界。

---

### 变更后定位

当前阶段，PropertyPay 包含两个并行部分：

```text
Qt Client：Qt Quick / QML + C++ 跨平台客户端
Node.js Server：TypeScript 后端服务骨架
```

Qt 客户端当前重点是：

```text
Qt Client
macOS / Linux / iOS
现代苹果风 UI
Mock 数据
模拟缴费流程
客户端页面结构
客户端工程化
```

Node.js 后端当前重点是：

```text
Node.js + TypeScript Server
Express API
Mock Data
API Contract
后续接入 MySQL / Redis / 支付接口
```

---

## 2. 当前项目边界

当前仓库包含 **Qt 客户端** 和 **Node.js 后端骨架**。

Qt 客户端当前阶段应该实现：

* Qt Quick / QML 界面。
* 现代苹果风 UI。
* 侧边栏导航。
* 首页 Dashboard。
* 账单缴费页。
* 缴费记录页。
* 房屋信息页。
* 设置页。
* Mock 账单数据。
* Mock 支付流程。
* 客户端组件拆分。
* 客户端状态管理。
* 为后续 HTTP API 接入预留接口。

Node.js 后端当前阶段可以实现：

* 独立 `server/` 目录。
* TypeScript + Express API。
* Mock 数据服务。
* 与 Qt 客户端字段对齐的 API Contract。
* 后续 MySQL / Redis / 支付接口的服务层边界。

当前阶段不应该实现：

* Qt 客户端直接连接 MySQL。
* Qt 客户端直接连接 Redis。
* Qt 客户端保存数据库账号密码。
* Qt 客户端保存支付平台密钥。
* 在 QML 中实现完整后端业务系统。
* 在 Qt 客户端目录中混入 Node.js 后端代码。
* 一开始就实现 React Admin / React Web / 小程序。

---

## 3. 推荐当前数据流

当前 Qt 客户端阶段：

```text
QML Page
  ↓
QML Component
  ↓
QML Store / C++ Client Manager
  ↓
Mock Data / Mock API
```

说明：

* QML 页面负责展示。
* QML 组件负责复用 UI。
* Store 或 C++ Client Manager 负责提供客户端数据。
* 当前数据可以是 Mock，不连接真实数据库。

并行后端开发阶段：

```text
Qt Client
  ↓ HTTP API
Node.js + TypeScript Server
  ↓
Mock Data / Future Database
```

说明：

* 当前 Node.js 后端先返回 Mock 数据。
* Qt 客户端后续通过 C++ API Client 接入 HTTP。
* 数据库、Redis、支付接口只允许出现在服务端或设计文档中。

---

## 4. 未来完整数据流

后续完整系统阶段：

```text
Qt Client / React Web / React Admin / 小程序
  ↓ HTTP API
Node.js + TypeScript Server
  ↓
MySQL + Redis
```

说明：

* Qt 客户端通过 HTTP API 请求后端。
* MySQL 是主数据库。
* Redis 用于验证码、支付二维码过期、防重复支付、缓存、限流。
* React Admin 用于物业管理后台。
* React Web 和小程序作为其他业主端入口。

---

## 5. 对 README.md 的影响

README.md 中需要明确：

```text
PropertyPay 当前阶段是 Qt 客户端项目，不是完整后端系统。
```

建议 README.md 开头加入：

```md
PropertyPay 当前阶段是一个基于 Qt Quick / QML + C++ 的跨平台物业缴费客户端项目。

当前项目重点是实现业主侧客户端，包括 macOS / Linux / iOS 跨平台 UI、物业账单展示、模拟缴费流程、房屋信息展示、缴费记录展示，以及水、电、燃气、停车位等业务数据的前端展示结构。

需要注意：当前仓库的核心是 Qt 客户端，并不是完整后端系统。

后续规划中，PropertyPay 会扩展为多端物业缴费系统，包括 Node.js + TypeScript 后端、MySQL、Redis、React Admin、React Web 和小程序。
```

README.md 的技术栈也需要分成两部分：

```text
当前已实现 / 当前重点
后续规划
```

---

## 6. 对 CODEX_GUIDE.md 的影响

CODEX_GUIDE.md 需要增加“当前项目边界”。

AI / Codex 在当前阶段必须遵守：

* 不要在 Qt 客户端中直接连接 MySQL。
* 不要在 Qt 客户端中直接连接 Redis。
* 不要把支付密钥、数据库账号、后端私钥写入客户端。
* 不要把 Node.js 后端代码混进 Qt 客户端目录。
* 不要在 QML 中模拟完整后端业务系统。
* 当前 Qt 客户端可以使用 Mock 数据、Mock API、Mock Payment。
* 后端相关内容应放在 `docs/` 中作为设计文档，或后续单独放入 `server/` 目录。

AI 修改代码时，必须优先保护 Qt 客户端的可运行状态。

---

## 7. 对 DATABASE_DESIGN.md 的影响

DATABASE_DESIGN.md 的定位需要调整为：

```text
未来后端数据设计文档
```

也就是说：

* 文档中的 MySQL 表结构是未来 Node.js + TypeScript 后端使用的。
* 文档中的 Redis 设计是未来后端阶段使用的。
* 当前 Qt 客户端不直接操作这些数据库。
* 当前 Qt 客户端只根据这些数据模型设计页面字段和 Mock 数据。

建议 DATABASE_DESIGN.md 开头加入：

```md
本文档定义 PropertyPay 后续服务端的数据模型和数据库设计。

需要注意：当前 PropertyPay 仓库的主要实现是 Qt 客户端。本文档中的 MySQL 表结构、Redis 设计、支付订单模型等内容，属于未来 Node.js + TypeScript 后端服务的设计依据。

当前 Qt 客户端不会直接连接 MySQL，也不会直接操作 Redis。
```

---

## 8. 对 RELEASE.md 的影响

RELEASE.md 的版本规划需要调整为：

```text
v0.1.0：Qt 客户端 UI Demo
v0.2.0：Qt 客户端工程化
v0.3.0：Mock API / Client Manager
v0.4.0：接入真实 Node.js + TypeScript 后端
v0.5.0：加入 Redis
v1.0.0：完整多端系统
```

### v0.1.0

目标：

* 跑通 Qt Quick / QML 项目。
* 完成苹果风 UI。
* 完成首页、账单页、缴费记录页、房屋信息页、设置页。
* 使用 Mock 数据。
* 实现模拟缴费状态变化。

不包含：

* 真实 MySQL。
* 真实 Redis。
* 真实 Node.js 后端。
* 真实微信 / 支付宝支付。

### v0.2.0

目标：

* 拆分 QML components。
* 拆分 pages。
* 增加 stores。
* 增加 C++ Client Manager。
* 统一 UI 风格。
* 规范客户端数据模型。

### v0.3.0

目标：

* 在客户端侧模拟后端 API。
* 设计 BillManager、UserManager、PaymentManager。
* 让 QML 不再直接写死大量账单数据。
* 为后续 HTTP API 接入做准备。

### v0.4.0

目标：

* 新增 `server/`。
* 后端连接 MySQL。
* 后端提供账单、房屋、支付订单接口。
* Qt 客户端通过 HTTP 请求后端。

### v0.5.0

目标：

* 加入 Redis。
* 实现验证码缓存。
* 实现支付二维码过期。
* 实现防重复支付。
* 实现 Dashboard 缓存。
* 实现接口限流。

### v1.0.0

目标：

* Qt Client。
* Node.js + TypeScript Server。
* MySQL。
* Redis。
* React Admin。
* React Web。
* 后续小程序。

---

## 9. 当前推荐目录结构

当前阶段建议保持简单：

```text
PropertyPay/
├── CMakeLists.txt
├── main.cpp
├── Main.qml
├── README.md
└── docs/
    ├── CODEX_GUIDE.md
    ├── DATABASE_DESIGN.md
    ├── RELEASE.md
    └── IMPORTANT_CHANGE.md
```

等 Qt 客户端稳定后，再拆分为：

```text
PropertyPay/
├── client-qt/
├── server/
├── web-admin/
├── web-user/
├── miniapp/
├── database/
├── docker-compose.yml
└── docs/
```

当前不建议过早拆成完整 monorepo，避免影响 Qt 客户端开发节奏。

---

## 10. 当前开发优先级

当前优先做：

```text
1. 稳定 Qt 客户端运行。
2. 拆分 QML 组件。
3. 拆分 pages。
4. 增加 stores。
5. 做 Mock 账单数据。
6. 做 Mock 支付流程。
7. 统一苹果风 UI。
8. 为未来 HTTP API 预留接口。
```

暂时不优先做：

```text
1. MySQL 实际连接。
2. Redis 实际连接。
3. Node.js 后端代码。
4. React Admin。
5. React Web。
6. 小程序。
7. 真实微信 / 支付宝支付。
```

---

## 11. 统一项目描述

后续所有文档、README、AI 规范和 Release 规划中，应统一使用以下描述：

```text
PropertyPay 当前是 Qt 跨平台客户端项目，后端、MySQL、Redis、React Admin、React Web 和小程序是后续扩展方向。当前客户端使用 Mock 数据和模拟支付，不直接连接数据库或支付平台。
```

---

## 12. 结论

本次重要变更不是否定后端规划，而是明确阶段边界。

当前阶段的正确目标是：

```text
先把 Qt 客户端做稳、做漂亮、做成可展示 Demo。
```

后续再逐步扩展为：

```text
Qt Client + Node.js Server + MySQL + Redis + React Admin + React Web + 小程序
```

这样可以避免项目一开始过度膨胀，也能保证每个阶段都有可运行、可展示、可迭代的成果。
