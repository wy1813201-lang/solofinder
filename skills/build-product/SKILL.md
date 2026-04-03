---
name: build-product
description: 产品开发技能——从设计到代码到部署
allowed-tools:
  - Write
  - Edit
  - Read
  - Bash
  - Glob
  - Grep
  - Agent
---

# 产品开发技能

## 触发条件

当进入 PHASE-1（MVP 开发）或老板说：
- "开始做 XXX"
- "写代码"
- "搭建 XXX"

## 执行流程

### 1. 设计（30 分钟）
- 写产品设计文档到 `.planning/phases/`
- 包含：用户流程、数据模型、页面列表、API 列表

### 2. 搭建（按设计文档执行）
- 初始化项目到 `products/[产品名]/`
- 按模块顺序开发
- 每完成一个模块，更新 STATE.md

### 3. 测试
- 本地运行确认基本功能正常
- 写部署文档（老板能看懂的版本）

### 4. 交付
- 更新 STATE.md
- 告诉老板：做好了，接下来需要你做 XXX（买域名/部署等）

## 技术栈默认选择

```
前端框架：Next.js 14 (App Router)
UI 库：Tailwind CSS + shadcn/ui
数据库：Supabase (PostgreSQL)
ORM：Prisma
LLM：DeepSeek API
部署：Vercel
支付：Lemon Squeezy
```

## 代码规范

- 文件不超过 400 行
- 函数不超过 50 行
- 中文注释（方便老板看懂）
- 不做过度设计，MVP 优先
