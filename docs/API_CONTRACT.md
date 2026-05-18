# API Contract

本文档记录 Qt 客户端和 Node.js 后端之间的第一版接口契约。当前接口返回字段尽量对齐现有 QML / C++ Mock 数据，方便后续把 `BillManager` 从本地 Mock 切到 HTTP API。

Base URL:

```text
http://localhost:4000
```

## Health

```text
GET /api/health
```

## User

```text
GET /api/users/me
GET /api/users/me/houses
GET /api/users/me/parking-spaces
PATCH /api/users/me/current-house
```

`PATCH /api/users/me/current-house`

```json
{
  "index": 1
}
```

## Bills

```text
GET /api/bills/pending
POST /api/bills/pending/:index/pay
GET /api/bills/paid
GET /api/bills/paid/:index
```

账单字段：

```json
{
  "name": "水费",
  "month": "2026年5月",
  "monthKey": "2026-05",
  "amount": 48.6,
  "amountText": "￥48.60",
  "usageText": "12.4吨",
  "dueDate": "05-30",
  "status": "待缴"
}
```

## Usage

```text
GET /api/usage/current
GET /api/usage/trends
```

## Announcements

```text
GET /api/announcements
```

## Repairs

```text
GET /api/repairs
POST /api/repairs
```

`POST /api/repairs`

```json
{
  "category": "水管漏水",
  "content": "厨房水槽下方有轻微渗水",
  "imageNames": ["kitchen-leak.jpg"]
}
```

## Client Integration Plan

1. 当前 Qt 客户端继续使用 C++ `BillManager` / `UserManager` 的 Mock 数据。
2. 下一步在 C++ 增加 API Client 层，例如 `ApiClient`，负责 HTTP 请求、JSON 解析和错误处理。
3. `BillManager` / `UserManager` 只依赖 `ApiClient` 或本地 Mock Provider，不让 QML 直接发 HTTP。
4. 后端接入真实数据库后，保持接口字段兼容，减少客户端改动。
