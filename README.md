# dong_blog

个人技术博客源码。基于 Hexo + stellar 主题。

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