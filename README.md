# dong_blog

个人技术博客源码。基于 Hexo + stellar 主题，部署在阿里云 ECS 上跑 Nginx。

## 内容范围

博客长期沉淀运维、云原生、AI 编程相关的实战笔记，主要分类：

| 分类 | 主题 |
|---|---|
| AI 原生基础设施 | LLM 工程化、AI 网关、可观测性、MLOps |
| agent-skills | 给 AI 编码代理用的工程技能系列 |
| Kubernetes | 开发、源码、云计算实战 |
| Docker 容器实战部署 | Dockerfile、镜像优化、容器运行时 |
| Ansible 自动化运维平台 | 模块、Playbook、Role |
| 云原生基础架构 | IaC、Terraform |
| LangChain | 大模型应用开发 |
| 企业级监控系统 | Zabbix、Prometheus |
| 常用设计模式 | Go/Java 设计模式 |
| 运维知识沉淀 | 系统监控、SRE 实践 |
| 面向面试系列 | 八股文与高频考点 |

具体文章列表见 [Hexo 博客](https://blog.lidongshan.com/archives)。

## 技术栈

- **Hexo** 7.x —— 静态站点生成器
- **stellar** 主题 —— 详见 [hexo-theme-stellar](https://github.com/cnfeat/hexo-theme-stellar)
- **mermaid** —— 文章内的流程图、时序图、状态图渲染
- **Node.js** —— 构建与依赖管理

## 本地开发

### 1. 安装依赖

```bash
npm install
```

### 2. 写新文章

```bash
npx hexo new "文章标题"
```

或在 `source/_posts/<分类>/` 下手动创建 Markdown 文件。

### 3. 本地预览

```bash
npx hexo server
```

默认监听 `http://localhost:4000`，文件改动会自动热更新。

### 4. 构建

```bash
npx hexo clean && npx hexo generate
```

输出在 `public/` 目录。

## 写作约定

### 文件命名

新文章使用 `YYYY-MM-DD-title.md` 格式（Hexo 默认约定），便于按时间归档。

### Frontmatter

```yaml
---
title: 文章标题
date: 2026-08-01 09:00:00
tags: [标签1, 标签2]
categories: [分类名]
comments: false
---
```

### 摘要

文章开头紧跟 `<!--more-->`，作为首页列表的摘要分隔。

### 配图

文章里的示意图统一用 mermaid 代码块，hexo-filter-mermaid-diagrams 会在构建时渲染：

````
```mermaid
flowchart LR
    A --> B
```
````

## 部署

仓库根目录的 `deploy.sh` 是部署入口。脚本流程：

1. `git pull` 拉取最新源码
2. `npm install` 同步依赖（如有变化）
3. `hexo clean && hexo generate` 构建站点
4. 拷贝 `public/` 到 nginx 静态文件目录

部署脚本设计为在服务器端运行（仓库 clone 在 `/root/blog`），而不是本地 rsync 推送。本地开发流程是：写文章 → `git push` 到 GitHub → 服务器跑 `deploy.sh` 拉取并重新部署。

## 目录结构

```
.
├── _config.yml             # Hexo 主配置
├── _config.stellar.yml     # stellar 主题配置
├── _config.landscape.yml   # landscape 备用主题配置
├── deploy.sh               # 服务器端部署脚本
├── source/
│   ├── _posts/             # 文章源文件
│   │   ├── agent-skills/   # agent-skills 系列
│   │   ├── AI原生基础设施/
│   │   ├── Kubernetes-开发/
│   │   └── ...
│   └── assets/             # 站点资源
├── themes/
│   └── stellar/            # 主题源码（submodule）
├── public/                 # 构建产物（gitignored）
└── scaffolds/              # 文章模板
```

## 贡献

仓库是个人博客，但欢迎：

- 提 Issue 指出文章里的错误或过时信息
- Fork 后修改成你自己的博客（MIT 协议，保留原作者署名）

---

最后更新于 2026 年 8 月。