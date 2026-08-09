#!/bin/bash

# 检查参数数量
if [ $# -ne 2 ]; then
    echo "Usage: $0 <directory> <mtime>"
    exit 1
fi

# 获取参数
dir="$1"
mtime="$2"

# 检查目录是否存在
if [ ! -d "$dir" ]; then
    echo "Error: Directory '$dir' does not exist."
    exit 1
fi

# 更新目录下所有文件的mtime
find "$dir" -type f -exec touch -t "$mtime" {} \;

echo "mtime for all files in '$dir' has been set to '$mtime'"

#./mfile.sh source/_posts/Ansible自动化运维平台 "201606151430"
