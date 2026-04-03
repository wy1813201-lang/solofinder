---
name: sf-research
description: "Research a market, competitor, or business opportunity. Outputs structured report."
allowed-tools:
  - WebSearch
  - WebFetch
  - Write
  - Read
  - Agent
---

# /sf-research — Market Research

## What This Does

Invokes the market-research skill to investigate a topic.

## Usage

```
/sf-research 小红书文案生成器市场
/sf-research 竞品分析 Copy.ai
/sf-research AI客服行业规模
```

## Behavior

1. Search in both Chinese and English
2. Find at least 3 competitors with pricing
3. Find hard data (market size, growth rate, revenue)
4. Output structured report to `research/` directory
5. Give a clear DO / DON'T DO recommendation
