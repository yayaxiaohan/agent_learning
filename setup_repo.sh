#!/bin/bash

# 1. 定义变量
REPO_URL="https://github.com/yayaxiaohan/agent_learning"
FOLDER_NAME="agent_learning"

echo "🚀 开始配置 GitHub 仓库..."

# 2. 检查是否安装了 Git
if ! command -v git &> /dev/null; then
    echo "❌ 未检测到 Git，请先安装 (brew install git)"
    exit
fi

# 3. 克隆仓库 (如果文件夹不存在)
if [ ! -d "$FOLDER_NAME" ]; then
    echo "📥 正在克隆仓库..."
    git clone $REPO_URL
    cd $FOLDER_NAME
else
    echo "📂 文件夹已存在，正在进入..."
    cd $FOLDER_NAME
    git pull origin main
fi

# 4. 初始化基础文件 (如果仓库是空的)
if [ ! -f "README.md" ]; then
    echo "# Agent Learning" > README.md
    echo "这是一个关于 Agent 学习的项目。" >> README.md
fi

# 5. 创建常用的 Python 虚拟环境 (可选)
if [ ! -d "venv" ]; then
    echo "🐍 正在创建 Python 虚拟环境..."
    python3 -m venv venv
    echo "venv/" >> .gitignore
fi

echo "✅ 配置完成！"
echo "👉 输入 'cd $FOLDER_NAME' 进入目录"
echo "👉 输入 'source venv/bin/activate' 激活虚拟环境"