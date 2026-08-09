#!/bin/bash

# 设置URL和访问次数
url="https://blog.lidongshan.com"
num_requests=1000

# 循环访问URL
for ((i=1; i<=num_requests; i++)); do
    curl -s -o /dev/null "$url"
    echo "Request $i complete."
done
