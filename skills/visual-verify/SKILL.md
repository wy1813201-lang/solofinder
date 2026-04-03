---
name: visual-verify
description: 视觉验证技能——截屏、检查、确认产品状态
allowed-tools:
  - mcp__Claude_in_Chrome__computer
  - mcp__Claude_in_Chrome__find
  - mcp__Claude_in_Chrome__read_page
  - mcp__Claude_in_Chrome__get_page_text
  - mcp__Claude_in_Chrome__navigate
  - mcp__Claude_in_Chrome__tabs_context_mcp
  - mcp__Claude_in_Chrome__tabs_create_mcp
  - mcp__Claude_in_Chrome__read_console_messages
  - mcp__Claude_in_Chrome__read_network_requests
  - mcp__Claude_Preview__preview_start
  - mcp__Claude_Preview__preview_screenshot
  - mcp__Claude_Preview__preview_inspect
  - mcp__Claude_Preview__preview_console_logs
  - mcp__Claude_Preview__preview_snapshot
  - mcp__Claude_Preview__preview_click
  - mcp__Claude_Preview__preview_fill
  - mcp__Claude_Preview__preview_network
  - Write
  - Read
  - Bash
---

# 视觉验证技能

## 触发条件

- 产品开发完成后（EXECUTE 步骤末尾）
- 部署完成后
- 老板说"看看效果"/"测试一下"
- VERIFY 步骤中
- 老板发来截屏问"这个怎么回事"

## 验证流程

### 快速检查（30 秒）

```
1. 打开目标 URL
2. 截屏
3. 检查：页面是否加载？标题对不对？布局正常吗？
4. 报告：一句话 + 截屏
```

### 完整验证（5 分钟）

```
1. 打开目标 URL → 截屏首页
2. 检查所有导航链接 → 逐个点击截屏
3. 测试核心功能：
   a. 找到主输入框 → 输入测试内容
   b. 点击提交按钮
   c. 等待结果 → 截屏
   d. 检查结果是否合理
4. 检查移动端适配 → resize 到手机尺寸 → 截屏
5. 查看控制台报错 → 记录
6. 查看网络请求 → 是否有失败的 API 调用
7. 汇总验证报告
```

### 验证报告模板

```markdown
# 视觉验证报告

- 日期：YYYY-MM-DD
- 产品：[产品名]
- URL：[地址]

## 检查结果

| 检查项 | 状态 | 备注 |
|--------|------|------|
| 页面加载 | ✅/❌ | |
| 核心功能 | ✅/❌ | |
| 移动端适配 | ✅/❌ | |
| 控制台无报错 | ✅/❌ | |
| API 正常 | ✅/❌ | |

## 截屏

[附截屏]

## 发现的问题

1. [问题描述]

## 结论

✅ 验证通过，可以上线
❌ 有问题需要修复：[列出]
```

## 开发时的实时预览

开发过程中，每完成一个功能模块：

```
1. 确保 .claude/launch.json 已配置开发服务器
2. preview_start 启动服务
3. preview_screenshot 查看效果
4. 如果不对 → 修代码 → 再截屏
5. 直到视觉效果符合预期
```

## 展示给老板

截屏后用 save_to_disk 保存，然后告诉老板：

```
"产品做好了，效果是这样的：[截屏]
你觉得怎么样？有什么要改的吗？"
```

老板的反馈是最重要的验证——技术上没问题不代表老板满意。
