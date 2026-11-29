# 小知投研 · 投融资公开信息站

投融资决策前的公开信息核查站。不做撮合、不卖数据、不承诺结果；只用公开可验证的信息。

> 本站与内网小知系统及知识库**完全隔离**：独立子域、独立仓库、独立部署、独立内容源。
> 不构成任何投资建议或募资要约。

## 站点结构

```
.
├── index.html                  首页（市场温度计 + 模块入口）
├── news.html                   动态消息（五栏目筛选）
├── community.html              社区讨论（六板块 + 回复楼层）
├── assets/common.css           共享样式
├── vendor/echarts.min.js       本地图表库（不依赖外网 CDN）
├── data/
│   ├── manifest.json           数据清单（大模型入口索引）
│   ├── market.json             市场温度计指标
│   ├── policies.json           政策时间线
│   ├── sources.json            数据来源与口径
│   ├── news.json               动态消息（五栏目）
│   └── community.json          社区讨论（六板块）
├── llms.txt                    给大模型的站点说明
├── docs/
│   ├── 域名隔离与网盘目录设计.md
│   └── 部署说明.md
└── LICENSE                     MIT
```

## 本地预览

```bash
python -m http.server 8080
# 打开 http://localhost:8080
```

## 数据调用

```bash
curl https://research.xiaozhi-axbs.cn/data/manifest.json
```

每条记录都带 `source` 与 `as_of`。不同机构口径不同，请勿跨口径直接比较。

## 部署

见 [docs/部署说明.md](docs/部署说明.md) 与 [docs/域名隔离与网盘目录设计.md](docs/域名隔离与网盘目录设计.md)。

## 分发与备份（GitHub 之外的两条渠道）

- **域名**：`research.xiaozhi-axbs.cn`，Cloudflare Pages 托管；裸域与 `www.` 的 Tunnel 记录不改动，与小知系统联合开发窗口零耦合。
- **百度网盘**：只做发布包分发和冷备，**不作为网站数据源**。六层目录为 `00_说明 / 01_发布包 / 02_数据快照 / 03_资料包 / 04_社区投稿 / 99_冷备份`；公开分享链接只指向 `01_发布包/` 与 `03_资料包/`。
- **数据调用**：始终走本站 `/data/*.json` 与 `/llms.txt`，不要从网盘直读。

## 许可

MIT License。数据来自公开披露信息，引用请标注来源。
