---
name: sf-build
description: "Build a product from scratch. Handles design, code, test, and deployment docs."
allowed-tools:
  - Write
  - Edit
  - Read
  - Bash
  - Glob
  - Grep
  - Agent
---

# /sf-build — Build a Product

## What This Does

Invokes the build-product skill to create a complete product.

## Usage

```
/sf-build 小红书文案生成器
/sf-build AI周报生成器
```

## Behavior

1. Create product directory in `products/[name]/`
2. Design: user flow, data model, page list
3. Build: write code following the tech stack in PROJECT.md
4. Test: use visual-verify skill to screenshot and confirm
5. Document: write DEPLOY.md the owner can follow
6. Update STATE.md when done
