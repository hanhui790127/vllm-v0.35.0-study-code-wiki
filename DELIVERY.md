# vLLM v0.35.0 Study DeepWiki 归档 — 交付确认

**完成时间**：2026-12-17
**来源**：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study

## 交付物（两版均已就绪）

| 版本 | 路径 | 用途 |
|---|---|---|
| 本地显示版 | `C:\Users\huihan\Desktop\vllm\deepwiki\local\vllm-v0.35.0-study` | 双击 index.html 离线浏览 |
| GitHub 推送版 | `C:\Users\huihan\Desktop\vllm\deepwiki\github\vllm-v0.35.0-study` | 推送到 GitHub Pages，含全文搜索 |

## 最终统计

- **页面**：58 / 58（1 首页 + 57 主题页），0 失败，覆盖率 100%
- **体积**：本地版 69.12 MB（366 文件）；GitHub 版 70.11 MB（377 文件）
- **正文**：480,874 字符；代码块 2,449 处 + pre 块 187 个；表格 12 个
- **GitHub 源码引用**：5,053 处（commit 8046d172，路径与行号完整）
- **流程图/架构图 SVG**：102 个（逐图导出到各页 figures/）
- **静态资源**：CSS 2（字体已 base64 内联）、字体 11、脚本资源随 HTML

## 质量检查（全部通过）

| 检查项 | 结果 |
|---|---|
| 两版 page set 一致性 | ✅ 完全一致（58 页） |
| content.md / meta.json 一致性 | ✅ 零差异 |
| 站内链接（本地版） | ✅ 3,383 条，0 死链 |
| 站内链接（GitHub 版） | ✅ 3,441 条，0 死链 |
| 搜索索引 | ✅ 58 页、13 主题，路径全部可达 |
| 字体/JS 外链残留 | ✅ 已移除 preload 与失效 webpack 引用，字体内联 |
| 离线渲染（Chromium 断网实测） | ✅ 正文/SVG/导航/主题色正常，0 控制台错误 |
| GitHub Pages 配置 | ✅ .nojekyll、pages.yml、根 index.html、推送脚本齐全 |

## 修复记录

1. **冒号 slug 死链**：`5-model-executor:-...` 统一为清洗后目录名（40 处）
2. **6 处源码引用**：被误写成相对路径，改为完整 GitHub URL
3. **字体 preload**：移除 232 个 `as=font` preload 标签（字体内联，避免 file:// CORS 报错）
4. **失效 webpack js**：移除 116 个指向不存在 js 的引用标签

## GitHub 推送

见 `github/vllm-v0.35.0-study/PUSH_INSTRUCTIONS.md`。简要步骤：

1. GitHub 新建空仓库（Public，main 分支）
2. WSL 中进入 github 版目录，`git init -b main` + `git remote add origin git@github.com:hanhui790127/<仓库名>.git`
3. `git add -A && git commit` 后执行 `_upload.sh` / `_push2.sh`
4. 仓库 Settings → Pages → Source 选 GitHub Actions，push 后自动部署
