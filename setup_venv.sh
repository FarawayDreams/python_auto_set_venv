#!/bin/bash

# 一键更新项目venv环境脚本

# 适用于 Unix/Linux/macOS 系统

set -e # 遇到错误时退出

# 颜色定义

RED='\033[0;31m'

GREEN='\033[0;32m'

YELLOW='\033[1;33m'

BLUE='\033[0;34m'

NC='\033[0m' # No Color

# 项目配置

PROJECT_NAME="logistics-document-ai"

VENV_NAME="venv"

REQUIREMENTS_FILE="conf/requirements.txt"

PYTHON_VERSION="python3"

echo -e "${BLUE}=== ${PROJECT_NAME} 虚拟环境更新脚本 ===${NC}"

# 检查Python是否安装

if ! command -v $PYTHON_VERSION &> /dev/null; then

echo -e "${RED}错误: 未找到 $PYTHON_VERSION，请先安装Python${NC}"

exit 1

fi

echo -e "${GREEN}✓ 找到Python: $(which $PYTHON_VERSION)${NC}"

echo -e "${GREEN}✓ Python版本: $($PYTHON_VERSION --version)${NC}"

# 检查requirements.txt是否存在

if [ ! -f "$REQUIREMENTS_FILE" ]; then

echo -e "${RED}错误: 未找到 $REQUIREMENTS_FILE 文件${NC}"

exit 1

fi

echo -e "${GREEN}✓ 找到依赖文件: $REQUIREMENTS_FILE${NC}"

# 检查虚拟环境是否存在

if [ -d "$VENV_NAME" ]; then

echo -e "${YELLOW}! 虚拟环境已存在，将进行更新${NC}"

else

echo -e "${BLUE}→ 创建新的虚拟环境...${NC}"

$PYTHON_VERSION -m venv $VENV_NAME

echo -e "${GREEN}✓ 虚拟环境创建完成${NC}"

fi

# 激活虚拟环境

echo -e "${BLUE}→ 激活虚拟环境...${NC}"

source $VENV_NAME/bin/activate

# 检查激活是否成功

if [[ "$VIRTUAL_ENV" != "" ]]; then

echo -e "${GREEN}✓ 虚拟环境激活成功: $VIRTUAL_ENV${NC}"

else

echo -e "${RED}错误: 虚拟环境激活失败${NC}"

exit 1

fi

# 更新pip

echo -e "${BLUE}→ 更新pip到最新版本...${NC}"

pip install --upgrade pip

# 安装/更新依赖

echo -e "${BLUE}→ 安装/更新项目依赖...${NC}"

pip install -r $REQUIREMENTS_FILE

# 显示已安装的包

echo -e "${BLUE}→ 当前已安装的包:${NC}"

pip list

echo -e "${GREEN}"

echo "=========================================="

echo "✓ 虚拟环境更新完成！"

echo "=========================================="

echo -e "${NC}"

echo -e "${YELLOW}使用说明:${NC}"

echo -e "1. 激活虚拟环境: ${BLUE}source $VENV_NAME/bin/activate${NC}"

echo -e "2. 退出虚拟环境: ${BLUE}deactivate${NC}"

echo -e "3. 运行项目: ${BLUE}cd src && python app.py${NC}"

echo -e "${GREEN}环境准备就绪，可以开始开发了！${NC}"
