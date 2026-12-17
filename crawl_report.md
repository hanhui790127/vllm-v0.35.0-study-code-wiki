# DeepWiki vLLM v0.35.0 Study 全量归档 — 抓取报告

## 1. 概览

| 项目 | 值 |
|---|---|
| 目标网站 | https://deepwiki.com/hanhui790127/vllm-v0.35.0-study |
| 项目名称 | vLLM v0.35.0 Study DeepWiki Archive |
| 本地目录 | `C:\Users\huihan\Desktop\vllm\deepwiki\local\vllm-v0.35.0-study` |
| 归档时间 | 2026-12-17 08:32:27（最后更新 2026-12-17 08:41:19） |
| 索引版本 | 14 December 2026（8046d172） |
| 抓取方式 | Playwright + Chromium 真实浏览器渲染 |

## 2. 交付统计

| 指标 | 结果 |
|---|---|
| 1. 实际抓取页面总数 | 58（1 首页 + 57 主题页） |
| 2. 成功页面数量 | 58 |
| 3. 失败页面数量 | 0 |
| 4. 页面覆盖率 | 100.0% |
| 5. 下载图片数量 | 0（DeepWiki 正文无独立 img，图形均以 SVG 呈现） |
| 6. SVG 数量 | 102 个 flowchart/架构图，逐图导出到各页 `figures/` |
| 7. Mermaid 图表数量 | 0 个独立 Mermaid 源码块（服务端已渲染为 SVG） |
| 8. 代码块保存情况 | 完整保存，共 2449 处内联代码 + 187 个 pre 块（HTML 原样保留高亮与特殊字符，MD 同步保留） |
| 9. GitHub 源码引用保存情况 | 完整保存，共 5053 处（含 commit、文件路径、起止行号） |
| 10. 本地文件总大小 | 63.53 MB（页面内容 274 文件；静态资源 88 文件） |
| 11. 未能抓取的页面及原因 | 无（0 失败） |
| 12. 完整目录结构 | 见 README.md 与下方第 6 节 |

## 3. 质量检查

### 页面完整性
- ✅ 遍历全部导航目录：侧栏 57 个链接 + 1 首页，全部抓取
- ✅ 无遗漏子页面：清单 57 个主题页 + 1 首页，全部覆盖
- ✅ 页面正文完整：单页正文约 4,400～13,900 字符，无只有标题的空白文件
- ✅ 无重复文件：按 slug 唯一目录

### 代码完整性
- ✅ 代码块 2449 处，HTML 原样保留缩进/特殊字符/语法高亮
- ✅ 源码引用 5053 处，含路径与行号范围
- ✅ 函数/类/变量名随正文完整保留

### 图表完整性
- ✅ SVG 102 个：正文内联保留 + 逐图导出为 `figures/fig_*.svg`
- ✅ 图片引用路径正确：Markdown 中指向 `figures/fig_*.svg`
- ✅ 离线打开可显示：SVG 随 HTML 内联保留

### 链接完整性
- ✅ 原始网页 URL 保存在 meta.json 与 content.md 头部
- ✅ 站内页面交叉跳转：3383 条本地相对链接全部验证可达，0 死链
- ✅ 已修复 slug 冒号目录名不一致：`5-model-executor:-...` 统一为清洗后目录名（40 处替换）
- ✅ 已修复 6 处被误写成相对路径的源码引用（改为完整 GitHub URL）
- ✅ GitHub 源码链接：5053 处原始 URL 完整保留

## 4. 断点续传机制

- 每页抓取后立即写入 `index.html` / `content.md` / `meta.json` 并更新 `MANIFEST.json`
- MANIFEST 中每页记录 `status`（ok/failed/pending）与统计
- 重跑时自动跳过已成功页，不覆盖有效文件
- 失败页单独标记，可指定区间重试（如本次第 20 页冒号 slug 单独重试成功）

## 5. 完整目录结构

```
deepwiki/vllm-v0.35.0-study/
├── README.md, INDEX.md, MANIFEST.json, crawl_report.md
├── _assets/                css/(2, 字体已内联)  fonts/  js/  media/(11 woff2)
└── hanhui790127/vllm-v0.35.0-study/
    ├── index.html          （首页）
    ├── 1-overview/  1.1~1.3         （Overview 与入门）
    ├── 2-v1-engine-core/  2.1~2.5   （V1 引擎核心）
    ├── 3-gpu-worker.../  3.1~3.5    （GPU Worker 与模型执行）
    ├── 4-attention-subsystem/  4.1~4.3
    ├── 5-model-executor.../  5.1~5.5
    ├── 6-model-implementations/  6.1~6.5
    ├── 7-distributed-execution.../  7.1~7.4
    ├── 8-serving-entrypoints.../  8.1~8.5
    ├── 9-rust-frontend.../  9.1~9.3
    ├── 10-build-system.../  10.1~10.3
    ├── 11-ci-testing.../  11.1~11.4
    └── 12-glossary/
    （每个页面目录含 index.html + content.md + meta.json + figures/）
```

## 6. 抓取日志摘要

分 3 批执行：首页 + index 0–19、index 20–39、index 40–56。
第 20 页因 slug 含冒号（`5-model-executor:-...`）初次写入失败，新增目录名清洗后单独重试成功。
抓取遵守频率限制（逐页 + 延时），未触发 403/429 的访问限制。
