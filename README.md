# SoloFinder — 让 Claude 变成你的技术合伙人

> 一个人也能开公司。你负责想法和决策，Claude 负责调研、开发、推广。

## 这是什么？

SoloFinder 是一个 Claude Code 插件。安装后，Claude 会变成一个懂技术的合伙人：

- **你说**"我想做一个 AI 工具" → Claude 帮你调研市场、写代码、做产品、写推广文案
- **你说**"看看效果" → Claude 打开浏览器截屏给你看
- **你说**"部署上线" → Claude 帮你部署，截屏确认成功
- **你说**"继续" → Claude 自动恢复上次的工作，继续推进

你不需要会写代码。你不需要懂技术。你只需要做两件事：**做决定** 和 **找客户**。

## 安装

```bash
claude plugin install https://github.com/solofinder/solofinder
```

或者手动克隆：

```bash
git clone https://github.com/solofinder/solofinder.git
cd solofinder
claude plugin install .
```

## 快速开始

安装完成后，在任意空目录下：

```
你：/sf-init

Claude：好的，我来帮你初始化项目。
        你想做什么产品？（一句话描述）

你：一个 AI 小红书文案生成器

Claude：了解。帮你初始化好了。说"继续"我就开始干活。

你：继续

Claude：【进度】项目初始化完成，进入市场调研阶段
       【下一步】我去调研一下小红书文案生成器的市场竞争情况
       【需要你】暂时不需要，我先干着

       ... (Claude 自动开始调研、写代码、测试) ...
```

## 命令一览

| 命令 | 说什么也行 | 干什么 |
|------|-----------|--------|
| `/sf-init` | "开始新项目" | 初始化一人公司项目 |
| `/sf-next` | "继续" | 自动推进到下一步 |
| `/sf-status` | "现在什么情况" | 看项目状态和进度 |
| `/sf-research` | "调研一下 XXX" | 市场调研，写报告 |
| `/sf-build` | "开始做产品" | 从零开始写代码 |
| `/sf-content` | "写推广内容" | 生成小红书/知乎文案 |
| `/sf-weekly` | "这周做了什么" | 生成周报 |

## 你和 Claude 的分工

| 事情 | 谁做 |
|------|------|
| 想做什么产品 | 你 |
| 市场调研 | Claude |
| 写代码 | Claude |
| 写推广文案 | Claude |
| 买域名/服务器（付钱） | 你 |
| 发小红书/知乎 | 你（Claude 帮你写好内容） |
| 找客户/谈合作 | 你 |
| 定价/涨价/降价 | 你决定 |
| 修 Bug | Claude |
| 数据分析 | Claude |
| 记账 | Claude 自动跟踪 |

## 花多少钱？

| 项目 | 月费 | 说明 |
|------|------|------|
| 域名 | ¥6/月 | .com 约 ¥69/年 |
| 服务器 | ¥0 | Vercel 免费起步 |
| 数据库 | ¥0 | Supabase 免费起步 |
| AI 接口 | ¥10-50 | DeepSeek，按用量计费 |
| **合计** | **¥16-56** | 一顿火锅钱 |

## 架构参考

SoloFinder 站在巨人肩上，融合了 9 个开源项目的最佳实践：

| 项目 | 借鉴了什么 |
|------|-----------|
| [GSD](https://github.com/gsd-build/get-shit-done) | 阶段制工作流 + 状态管理 |
| [Superpowers](https://github.com/obra/superpowers) | 反合理化机制 + 验证铁律 |
| [Claw-Code](https://github.com/instructkr/claw-code) | 指令预算 + 权限模型 |
| [ECC](https://github.com/affaan-m/everything-claude-code) | Rules/Skills/Agents 结构 |
| [DeerFlow](https://github.com/bytedance/deer-flow) | 中间件思想 |
| [SuperClaude](https://github.com/SuperClaude-Org/SuperClaude_Framework) | 信心检查 + 波次执行 |

## 目录结构

```
solofinder/
├── .claude-plugin/      插件元数据
├── hooks/               会话启动 Hook（自动恢复状态）
├── rules/               7 条行为规则
├── skills/              7 个工作技能
├── agents/              3 个子 Agent 角色
├── commands/            7 个 slash 命令
├── templates/           项目初始化模板
├── playbooks/           操作手册（注册公司/买域名/推广）
└── docs/                文档
```

## 贡献

欢迎 PR！特别欢迎：
- 新的行业模板（电商/教育/医美/餐饮/...）
- 新的技能（新的自动化流程）
- Bug 修复
- 文档翻译

## License

MIT
