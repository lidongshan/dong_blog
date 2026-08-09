---
title: Docker安装一键脚本
date: 2018-09-10 15:21:32
tags: [linux,kubernetes,系统运维,Docker]
categories: [系统运维,kubernetes]
comments: false # 设置 false 禁止评论
---
Docker 和 Docker Compose 安装脚本
```bash
#!/bin/bash

# 确保脚本以 root 用户运行
if [ "$(id -u)" -ne 0 ]; then
echo "此脚本需要 root 权限，请以 root 用户运行。"
exit 1
fi

# 安装必要的依赖
echo "安装必要的依赖..."
yum install -y yum-utils device-mapper-persistent-data lvm2

# 添加 Docker 官方 Yum 仓库
echo "添加 Docker 官方 Yum 仓库..."
yum-config-manager \
--add-repo \
https://download.docker.com/linux/centos/docker-ce.repo

# 安装 Docker CE
echo "安装 Docker CE..."
yum install -y docker-ce docker-ce-cli containerd.io

# 启用并启动 Docker 服务
echo "启用并启动 Docker 服务..."
systemctl enable docker
systemctl start docker

# 检查 Docker 是否安装成功
if [ "$(docker --version)" ]; then
echo "Docker 安装成功！"
else
echo "Docker 安装失败，请检查日志或重新运行脚本。"
exit 1
fi

# 安装 Docker Compose
echo "安装 Docker Compose..."
curl -L "https://github.com/docker/compose/releases/download/1.23.1/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose

# 赋予执行权限
chmod +x /usr/local/bin/docker-compose

# 检查 Docker Compose 是否安装成功
if [ "$(docker-compose --version)" ]; then
echo "Docker Compose 安装成功！"
else
echo "Docker Compose 安装失败，请检查网络连接或脚本中的链接是否正确。"
exit 1
fi

echo "Docker 和 Docker Compose 安装完成！"
```
使用说明
将上述脚本保存为文件，例如 install_docker.sh。
赋予脚本执行权限：
```bash
chmod +x install_docker.sh
```
以 root 用户运行脚本：
```bash
sudo ./install_docker.sh
```