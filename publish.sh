#!/bin/bash
# 把 Obsidian Posts 同步到 Quartz 并发布

POSTS="/Users/chandlerbong/Documents/ChanchanLab/Posts"
CONTENT="/Users/chandlerbong/quartz/content"

echo "同步文章..."
rsync -av --delete "$POSTS/" "$CONTENT/"

echo "推送到 GitHub..."
cd /Users/chandlerbong/quartz
git add -A
git commit -m "publish: $(date '+%Y-%m-%d %H:%M')"
git push

echo "完成！Cloudflare 开始自动部署，约 1 分钟后上线。"
