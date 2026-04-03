---
name: operate-browser
description: 浏览器操作技能——登录、发布、管理、监控
allowed-tools:
  - mcp__Claude_in_Chrome__computer
  - mcp__Claude_in_Chrome__find
  - mcp__Claude_in_Chrome__read_page
  - mcp__Claude_in_Chrome__get_page_text
  - mcp__Claude_in_Chrome__navigate
  - mcp__Claude_in_Chrome__tabs_context_mcp
  - mcp__Claude_in_Chrome__tabs_create_mcp
  - mcp__Claude_in_Chrome__form_input
  - mcp__Claude_in_Chrome__javascript_tool
  - mcp__Claude_in_Chrome__read_console_messages
  - mcp__Claude_in_Chrome__read_network_requests
  - Write
  - Read
---

# 浏览器操作技能

## 触发条件

- 需要在网页上执行操作时
- 部署、发布、管理、监控相关任务
- 老板说"帮我在XX上做YY"

## 操作前的安全检查

每次操作浏览器前：

1. **权限检查**：这个操作需要老板同意吗？
   - 登录账号 → 需要
   - 发布内容 → 需要
   - 支付操作 → 禁止（老板自己来）
   - 纯浏览/调研 → 不需要

2. **状态检查**：当前浏览器是什么状态？
   - tabs_context_mcp → 获取标签页列表
   - 确认操作的标签页是对的

3. **截屏确认**：操作前看清楚当前页面

## 标准操作流程

### 导航到一个页面

```
1. tabs_context_mcp（获取标签页，如果没有则 createIfEmpty: true）
2. navigate 到目标 URL
3. 等待 1-2 秒
4. screenshot 确认页面加载完成
```

### 填写表单

```
1. screenshot 看清表单结构
2. find 定位输入框（用自然语言描述，如"搜索框"、"用户名输入框"）
3. left_click 点击输入框
4. type 输入内容
5. 如果有下拉选择 → find 定位选项 → left_click 选择
6. screenshot 确认填写正确
7. 如果需要提交 → 找到提交按钮 → 确认老板同意 → left_click
```

### 读取页面信息

```
1. get_page_text → 获取页面文字（快速）
2. 如果需要结构化信息 → read_page → 获取 DOM 树
3. 如果需要特定元素 → find "元素描述" → 获取引用
4. 如果需要视觉信息 → screenshot
```

### 处理弹窗/Cookie 通知

```
1. screenshot 识别弹窗类型
2. 如果是 Cookie 通知 → 找到"拒绝"或"仅必要" → 点击（隐私优先）
3. 如果是登录弹窗 → 让老板决定是否登录
4. 如果是广告 → 找到关闭按钮 → 点击
```

## 平台操作指南

### Vercel（部署管理）

```
URL: vercel.com/dashboard
可以做的：查看部署状态、查看日志、检查域名
不能做的：修改支付信息、删除项目（需要老板确认）
```

### GitHub（代码管理）

```
URL: github.com
可以做的：查看仓库、创建 PR、查看 Issues
不能做的：修改仓库设置、删除仓库
```

### 小红书创作者中心

```
URL: creator.xiaohongshu.com
前提：老板需要先登录
可以做的：帮老板编辑草稿
不能做的：发布（需要老板确认后点击）
```

## 错误处理

| 问题 | 处理 |
|------|------|
| 页面加载超时 | 等 5 秒重试 → 仍然失败则换网络方式确认 |
| 元素找不到 | screenshot 看实际页面 → 调整 find 描述 |
| 点击没反应 | zoom 确认按钮位置 → 调整坐标重试 |
| 需要验证码 | 截屏告诉老板"需要你手动过验证码" |
| 需要登录 | 截屏告诉老板"需要你先登录" |

## 性能优化

- 可预测的连续操作 → 用 computer_batch 打包
- 不需要看中间状态 → 跳过中间截屏
- 同一个页面多次操作 → 不需要重复 find，用之前的 ref
