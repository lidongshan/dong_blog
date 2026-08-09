---
title: 数据库审核工具SQLE部署及使用
date: 2019-07-10 15:21:32
tags: [linux,Mysql,Database]
categories: [系统运维,Database]
comments: false # 设置 false 禁止评论
---
# 数据库审核工具SQLE部署及使用
# **1\. 部署SQLE**

**下载地址**：https://github.com/actiontech/sqle/releases

**安装**：

```
mkdir  /opt/sqle
```

**创建SQLE元数据存储库（mysql中）：** create database  sqle

**修改配置**：修改配置文件名，并按需修改端口、元数据数据库信息

**启动sqle:** systemctl  start sqled

#  **2. SQLE使用**

功能列表如下：

![图片](https://dongshan-blog.oss-cn-guangzhou.aliyuncs.com/454122031919069.png)

已有的审核规则 如下，大家可以部署后自行查看  

![图片](https://dongshan-blog.oss-cn-guangzhou.aliyuncs.com/451091098940868.png)

![图片](https://dongshan-blog.oss-cn-guangzhou.aliyuncs.com/448062785775706.png)

  

配置数据源：需配置具体实例、用户信息、审核规则模板、开启审核等

![图片](https://dongshan-blog.oss-cn-guangzhou.aliyuncs.com/441512783853176.png)

![图片](https://dongshan-blog.oss-cn-guangzhou.aliyuncs.com/437481976305682.png)

创建审核任务：

![图片](https://dongshan-blog.oss-cn-guangzhou.aliyuncs.com/425451376367323.png)

点击下方审核  

![图片](https://dongshan-blog.oss-cn-guangzhou.aliyuncs.com/422432054620016.png)

审核结果如下

![图片](https://dongshan-blog.oss-cn-guangzhou.aliyuncs.com/419411509432764.png)

# **3\. 调用审核接口**

审核接口：http://ip：port/v1/tasks/audits

先获取token

![图片](https://dongshan-blog.oss-cn-guangzhou.aliyuncs.com/415392051063727.png)

使用postman调用接口进行审核：需输入token 、instance\_name、instance\_schema 、sql

**输入token:**

![图片](https://dongshan-blog.oss-cn-guangzhou.aliyuncs.com/413371194590616.png)

**提交待审核SQL**

![图片](https://dongshan-blog.oss-cn-guangzhou.aliyuncs.com/410352093632288.png)

**查看审核结果** ：

http://ip:10000/v1/tasks/audits/9/sqls?page\_index=1&page\_size=10&no\_duplicate=false

![图片](https://dongshan-blog.oss-cn-guangzhou.aliyuncs.com/407331483408051.png)

注：

数据库SQL脚本的审核是相当重要的一项工作，建议使用SQL审核工具进行审核，提升SQL质量。下一篇将通过代码来调用对应的接口并获得审核结果。

再为大家推荐一个优秀的公众号，需要的同学可以关注
