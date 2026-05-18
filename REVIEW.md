## 修改目标

回答当前项目阶段，并让项目支持 Node.js 后端并行开发：新增独立 `server/` TypeScript + Express 后端骨架、API Contract 文档，并更新项目边界说明，保证 Qt 客户端和后端可以并行推进。

## 修改文件

- `.gitignore`
- `CMakeLists.txt`
- `CODEX_GUIDE.md`
- `IMPORTANT_CHANGE.md`
- `README.md`
- `REVIEW.md`
- `docs/API_CONTRACT.md`
- `server/.env.example`
- `server/README.md`
- `server/package.json`
- `server/package-lock.json`
- `server/tsconfig.json`
- `server/src/app.ts`
- `server/src/index.ts`
- `server/src/config/env.ts`
- `server/src/data/mockData.ts`
- `server/src/middleware/errorHandler.ts`
- `server/src/middleware/notFoundHandler.ts`
- `server/src/routes/announcement.routes.ts`
- `server/src/routes/bill.routes.ts`
- `server/src/routes/health.routes.ts`
- `server/src/routes/repair.routes.ts`
- `server/src/routes/usage.routes.ts`
- `server/src/routes/user.routes.ts`
- `server/src/services/announcementService.ts`
- `server/src/services/billService.ts`
- `server/src/services/repairService.ts`
- `server/src/services/usageService.ts`
- `server/src/services/userService.ts`
- `server/src/types/domain.ts`
- `server/src/utils/http.ts`

## 关键设计

- Qt 客户端仍保持现有 CMake / QML / C++ 结构，继续可独立构建运行。
- Node.js 后端全部放入 `server/`，不混入 `qml/` 或 `src/` 客户端目录。
- 后端当前使用 Express + TypeScript + Zod + 内存 Mock 数据，先对齐 Qt 客户端已有字段。
- 后端分层为 `routes/`、`services/`、`data/`、`types/`，后续可以把 `data/` 替换为 Repository / MySQL / Redis。
- `docs/API_CONTRACT.md` 记录第一版客户端-后端接口契约，方便后续 C++ `ApiClient` 接入。

## 运行方式

Qt 客户端：

```bash
cmake --build build/Qt_6_11_1_for_macOS-Debug
```

Node.js 后端：

```bash
cd server
npm install
npm run dev
```

## Review

### 修改内容

- [x] 本次修改目标明确
- [x] 修改文件列表完整
- [x] 没有把后端代码混入 Qt 客户端目录

### 架构检查

- [x] Qt 客户端仍保持现有结构
- [x] Node.js 后端位于独立 `server/` 目录
- [x] API 字段对齐当前 QML / C++ Mock 数据
- [x] 后端有路由层、服务层、Mock 数据层和领域类型
- [x] 未在客户端保存数据库账号、支付密钥或后端私钥

### API 检查

- [x] `GET /api/health`
- [x] `GET /api/users/me`
- [x] `GET /api/users/me/houses`
- [x] `GET /api/users/me/parking-spaces`
- [x] `PATCH /api/users/me/current-house`
- [x] `GET /api/bills/pending`
- [x] `POST /api/bills/pending/:index/pay`
- [x] `GET /api/bills/paid`
- [x] `GET /api/bills/paid/:index`
- [x] `GET /api/usage/current`
- [x] `GET /api/usage/trends`
- [x] `GET /api/announcements`
- [x] `GET /api/repairs`
- [x] `POST /api/repairs`

### 编译运行

- [x] Node.js 后端 `npm run build` 通过
- [x] 后端短时启动并成功访问健康检查、待缴账单、切换房屋接口
- [x] Qt 客户端 macOS 构建通过
- [ ] Linux 可编译

## 验证结果

- `npm install` 通过，未发现依赖漏洞。
- `npm run build` 通过。
- `PORT=4050 npm start` 后访问 `/api/health`、`/api/bills/pending`、`PATCH /api/users/me/current-house` 成功。
- `cmake --build build/Qt_6_11_1_for_macOS-Debug` 通过。
