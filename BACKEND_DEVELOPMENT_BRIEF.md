# PropertyPay 后端开发需求简报

本文档用于给后端项目做开发交接。当前仓库只保留 Qt 客户端代码；后端不放在本目录中开发。

## 1. 当前客户端状态

PropertyPay 当前客户端已经完成一个可运行的 Qt Quick / QML + C++ Demo。

已完成能力：

* 苹果风黑白 UI，支持浅色 / 深色模式。
* 左侧导航和页面切换。
* 首页 Dashboard。
* 账单缴费页。
* 历史缴费记录页。
* 报修提交页。
* 历史报修记录页。
* 我的房屋页。
* 设置页。
* 水 / 电 / 燃气本月用量展示。
* 水 / 电 / 燃气月度趋势柱状图。
* 多房屋展示和当前房屋切换。
* 当前房屋停车位展示。
* 历史缴费筛选和详情弹窗。
* 报修记录搜索和详情展示。

当前数据来源：

```text
QML Page
  ↓
BillStore.qml
  ↓
C++ BillManager / UserManager
  ↓
本地 Mock 数据
```

下一步客户端会需要：

```text
QML Page
  ↓
BillStore.qml
  ↓
C++ BillManager / UserManager
  ↓
C++ ApiClient
  ↓
HTTP API
  ↓
Node.js 后端
```

## 2. 当前客户端 C++ 接口

后端接口字段应尽量对齐当前 C++ Manager 返回的数据，降低客户端接入成本。

### 2.1 BillManager

当前客户端需要这些账单相关能力：

```cpp
QVariantList pendingBills() const;
QVariantList paidBills() const;
QVariantList utilityUsages() const;
QVariantList utilityTrends() const;
QVariantList announcements() const;
QVariantList repairTickets() const;
QVariantMap paidBillDetail(int index) const;
QVariantMap payPendingBill(int index);
QVariantMap createRepairTicket(const QString &category, const QString &content);
```

对应后端模块：

* 账单模块。
* 缴费记录模块。
* 用量模块。
* 公告模块。
* 报修模块。

### 2.2 UserManager

当前客户端需要这些用户 / 房屋相关能力：

```cpp
QVariantMap currentUser() const;
QVariantList houses() const;
QVariantList parkingSpaces() const;
QVariantMap setCurrentHouse(int index);
```

对应后端模块：

* 用户模块。
* 房屋模块。
* 停车位模块。
* 当前房屋上下文。

## 3. 后端第一阶段目标

第一阶段后端不需要直接做完整物业系统，但需要提供足够支撑当前客户端的 API。

目标：

* 提供 HTTP JSON API。
* 字段对齐当前客户端 Mock 数据。
* 支持登录态的后续扩展，但第一阶段可以先使用固定 mock 用户。
* 支持账单查询、缴费模拟、缴费记录查询。
* 支持房屋列表、切换当前房屋、停车位列表。
* 支持水 / 电 / 燃气用量和趋势。
* 支持公告列表。
* 支持报修提交、报修记录查询、报修图片上传的后续扩展。

建议技术栈：

```text
Node.js
TypeScript
Express 或 NestJS
MySQL
Redis
JWT / Session
对象存储或本地文件存储
```

## 4. 建议 API 列表

Base URL 示例：

```text
https://api.propertypay.example.com
```

本地开发可使用：

```text
http://localhost:4000
```

### 4.1 健康检查

```text
GET /api/health
```

返回：

```json
{
  "data": {
    "status": "ok",
    "service": "propertypay-api"
  }
}
```

### 4.2 当前用户

```text
GET /api/users/me
```

返回字段：

```json
{
  "data": {
    "userId": "U-001",
    "ownerName": "Jie",
    "ownerPhone": "138****1202",
    "currentHouseId": "H-001",
    "currentHouseIndex": 0,
    "community": "星河湾小区",
    "building": "3栋",
    "room": "1202",
    "areaText": "108㎡",
    "residentCount": "3人",
    "parkingSpace": "B2-128",
    "parkingStatus": "已绑定",
    "vehiclePlate": "沪A·8P120"
  }
}
```

### 4.3 房屋列表

```text
GET /api/users/me/houses
```

返回字段：

```json
{
  "data": [
    {
      "houseId": "H-001",
      "community": "星河湾小区",
      "building": "3栋",
      "room": "1202",
      "areaText": "108㎡",
      "ownerName": "Jie",
      "residentCount": "3人",
      "bindStatus": "当前居住",
      "isCurrent": true
    }
  ]
}
```

### 4.4 切换当前房屋

```text
PATCH /api/users/me/current-house
```

请求：

```json
{
  "houseId": "H-002"
}
```

返回：

```json
{
  "data": {
    "currentHouseId": "H-002",
    "community": "星河湾小区",
    "building": "8栋",
    "room": "0801",
    "areaText": "89㎡"
  }
}
```

### 4.5 当前房屋停车位

```text
GET /api/users/me/parking-spaces?houseId=H-001
```

返回字段：

```json
{
  "data": [
    {
      "parkingSpaceId": "P-001",
      "houseId": "H-001",
      "spaceNo": "B2-128",
      "vehiclePlate": "沪A·8P120",
      "bindStatus": "已绑定"
    }
  ]
}
```

### 4.6 待缴账单

```text
GET /api/bills/pending?houseId=H-001
```

返回字段：

```json
{
  "data": [
    {
      "billId": "B-202605-001",
      "houseId": "H-001",
      "name": "水费",
      "type": "water",
      "month": "2026年5月",
      "monthKey": "2026-05",
      "amount": 48.6,
      "amountText": "￥48.60",
      "usageText": "12.4吨",
      "dueDate": "05-30",
      "status": "待缴"
    }
  ]
}
```

客户端当前展示依赖字段：

* `name`
* `month`
* `monthKey`
* `amount`
* `amountText`
* `usageText`
* `dueDate`
* `status`

后端建议额外提供：

* `billId`
* `houseId`
* `type`
* `createdAt`
* `paidAt`

### 4.7 缴费

第一阶段可以做模拟缴费。

```text
POST /api/bills/:billId/pay
```

请求：

```json
{
  "paymentMethod": "mock"
}
```

返回：

```json
{
  "data": {
    "billId": "B-202605-001",
    "paymentId": "PAY-202605190001",
    "status": "已缴",
    "paidAt": "2026-05-19T10:00:00+08:00"
  }
}
```

真实支付阶段可以扩展：

* 创建支付订单。
* 返回二维码或支付参数。
* 支付回调。
* 支付状态轮询。
* 防重复支付。

### 4.8 历史缴费记录

```text
GET /api/bills/paid?houseId=H-001&type=water&monthKey=2026-05
```

查询参数：

* `houseId`
* `type`
* `monthKey`
* `page`
* `pageSize`

返回字段与待缴账单基本一致，`status` 为 `已缴`。

### 4.9 缴费详情

```text
GET /api/bills/paid/:paymentId
```

返回字段：

```json
{
  "data": {
    "paymentId": "PAY-202605190001",
    "billId": "B-202605-001",
    "orderNo": "PP-202605-1001",
    "name": "水费",
    "month": "2026年5月",
    "monthKey": "2026-05",
    "amount": 48.6,
    "amountText": "￥48.60",
    "usageText": "12.4吨",
    "status": "已缴",
    "paymentTime": "2026-05-19 10:00",
    "paymentMethod": "物业账户模拟支付",
    "houseText": "星河湾小区 3栋1202",
    "serviceProvider": "星河湾物业服务中心"
  }
}
```

### 4.10 当前水电气用量

```text
GET /api/usage/current?houseId=H-001&monthKey=2026-05
```

返回字段：

```json
{
  "data": [
    {
      "name": "水",
      "type": "water",
      "value": "12.4",
      "unit": "吨",
      "period": "2026年5月",
      "trend": "较上月 -0.7吨"
    }
  ]
}
```

### 4.11 水电气趋势

```text
GET /api/usage/trends?houseId=H-001&type=water&months=12
```

当前客户端趋势图可直接接受逗号字符串：

```json
{
  "data": [
    {
      "name": "水",
      "type": "water",
      "unit": "吨",
      "months": "2025-10,2025-11,2025-12,2026-01,2026-02,2026-03,2026-04,2026-05",
      "values": "9.6,10.4,10.9,10.2,11.0,9.8,13.1,12.4"
    }
  ]
}
```

后端更推荐内部使用数组结构，接口也可以未来升级为：

```json
{
  "data": [
    {
      "type": "water",
      "name": "水",
      "unit": "吨",
      "points": [
        { "monthKey": "2026-04", "value": 13.1 },
        { "monthKey": "2026-05", "value": 12.4 }
      ]
    }
  ]
}
```

如果升级为数组，客户端 `UtilityTrendChart.qml` 需要同步适配。

### 4.12 小区公告

```text
GET /api/announcements?communityId=C-001
```

返回字段：

```json
{
  "data": [
    {
      "announcementId": "A-001",
      "title": "电梯维保",
      "content": "5月25日小区将进行电梯例行维保，请业主合理安排出行时间。",
      "publishedAt": "2026-05-18T09:00:00+08:00"
    }
  ]
}
```

### 4.13 报修提交

```text
POST /api/repairs
```

请求：

```json
{
  "houseId": "H-001",
  "category": "水管漏水",
  "content": "厨房水槽下方有轻微渗水，需要检查阀门。",
  "imageIds": ["IMG-001", "IMG-002"]
}
```

返回：

```json
{
  "data": {
    "ticketNo": "RP-20260519-001",
    "houseId": "H-001",
    "category": "水管漏水",
    "content": "厨房水槽下方有轻微渗水，需要检查阀门。",
    "createdAt": "2026-05-19 10:00",
    "status": "已提交",
    "imageIds": ["IMG-001", "IMG-002"]
  }
}
```

### 4.14 报修记录

```text
GET /api/repairs?houseId=H-001&status=处理中&keyword=门禁
```

查询参数：

* `houseId`
* `status`
* `keyword`
* `page`
* `pageSize`

返回字段：

```json
{
  "data": [
    {
      "ticketNo": "RP-20260516-003",
      "houseId": "H-001",
      "category": "水管漏水",
      "content": "厨房水槽下方有轻微渗水，需要检查阀门。",
      "createdAt": "2026-05-16 09:20",
      "status": "处理中"
    }
  ]
}
```

### 4.15 报修图片上传

当前客户端已有“上传图片”入口，但只是本地占位。后端需要预留图片能力。

建议接口：

```text
POST /api/uploads/repair-images
```

请求类型：

```text
multipart/form-data
```

返回：

```json
{
  "data": {
    "imageId": "IMG-001",
    "url": "https://cdn.example.com/repairs/IMG-001.jpg"
  }
}
```

## 5. 数据模型建议

第一阶段至少需要这些表或集合。

### 5.1 users

用户 / 业主基础信息。

建议字段：

* `id`
* `name`
* `phone`
* `password_hash`
* `status`
* `created_at`
* `updated_at`

### 5.2 communities

小区信息。

建议字段：

* `id`
* `name`
* `address`
* `property_company_name`

### 5.3 houses

房屋信息。

建议字段：

* `id`
* `community_id`
* `building`
* `room`
* `area`
* `resident_count`
* `owner_user_id`
* `bind_status`

### 5.4 parking_spaces

停车位信息。

建议字段：

* `id`
* `house_id`
* `space_no`
* `vehicle_plate`
* `bind_status`

### 5.5 bills

账单信息。

建议字段：

* `id`
* `house_id`
* `type`
* `name`
* `month_key`
* `amount`
* `usage_value`
* `usage_unit`
* `due_date`
* `status`
* `created_at`
* `paid_at`

账单类型建议：

```text
property
water
electricity
gas
parking
repair_fund
other
```

### 5.6 payments

支付记录。

建议字段：

* `id`
* `bill_id`
* `user_id`
* `order_no`
* `amount`
* `payment_method`
* `payment_status`
* `paid_at`
* `provider_trade_no`

### 5.7 utility_readings

水电气用量。

建议字段：

* `id`
* `house_id`
* `type`
* `month_key`
* `value`
* `unit`

### 5.8 announcements

公告。

建议字段：

* `id`
* `community_id`
* `title`
* `content`
* `published_at`
* `status`

### 5.9 repair_tickets

报修工单。

建议字段：

* `id`
* `ticket_no`
* `house_id`
* `user_id`
* `category`
* `content`
* `status`
* `created_at`
* `updated_at`
* `completed_at`

### 5.10 repair_images

报修图片。

建议字段：

* `id`
* `ticket_id`
* `url`
* `storage_key`
* `created_at`

## 6. 权限和登录建议

当前客户端还没有登录页，但后端最好从第一阶段就预留认证。

建议后端支持：

* 手机号 + 验证码登录。
* 手机号 + 密码登录。
* JWT access token。
* refresh token。
* 当前用户只能访问自己绑定的房屋、账单、报修记录。

第一阶段可以先用 mock token 或固定用户，避免阻塞客户端接 API。

## 7. 返回格式约定

成功：

```json
{
  "data": {}
}
```

分页：

```json
{
  "data": [],
  "page": {
    "page": 1,
    "pageSize": 20,
    "total": 100
  }
}
```

失败：

```json
{
  "error": {
    "code": "BILL_NOT_FOUND",
    "message": "账单不存在"
  }
}
```

## 8. 后端开发优先级

### P0：客户端接入必需

* 当前用户信息。
* 房屋列表。
* 当前房屋切换。
* 停车位列表。
* 待缴账单列表。
* 历史缴费列表。
* 缴费详情。
* 水电气当前用量。
* 水电气趋势。
* 公告列表。
* 报修提交。
* 报修记录列表。

### P1：真实业务闭环

* 登录 / 注册。
* 账单分页和筛选。
* 支付订单创建。
* 支付状态查询。
* 报修图片上传。
* 报修状态流转。

### P2：运营和管理

* 物业后台账号。
* 账单批量生成。
* 抄表录入。
* 公告发布。
* 报修派单。
* 数据统计。

## 9. 客户端接入注意事项

后端开发时请尽量保持字段稳定。

当前客户端直接使用的关键字段包括：

* `name`
* `month`
* `monthKey`
* `amount`
* `amountText`
* `usageText`
* `dueDate`
* `status`
* `community`
* `building`
* `room`
* `areaText`
* `residentCount`
* `spaceNo`
* `vehiclePlate`
* `bindStatus`
* `ticketNo`
* `category`
* `content`
* `createdAt`
* `unit`
* `months`
* `values`

如果后端字段改名，客户端 C++ `ApiClient` 或 Manager 层需要做字段映射，尽量不要让 QML 页面跟着改。

## 10. 当前不在本客户端仓库处理的事项

这些内容应该放在独立后端项目中：

* Node.js 服务端源码。
* MySQL / Redis 配置。
* 数据库迁移脚本。
* 支付平台密钥。
* JWT 私钥。
* 文件存储凭证。
* 后端 Docker / 部署脚本。
* React Admin / Web / 小程序源码。

当前客户端仓库只保留：

* Qt / QML / C++ 客户端。
* 客户端开发说明。
* 后端接口需求文档。
