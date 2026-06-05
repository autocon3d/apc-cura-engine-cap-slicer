#!/usr/bin/env bash
set -e # Exit immediately if any command returns a non-zero status

# Force workspace directory context to the script's parent engine folder
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR/.."

ACTION=$1
VALUE=$2

# ANSI Color Escape Codes
CYAN='\033[0;36m'
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # No Color

if [ -z "$ACTION" ]; then
    echo -e "${RED}Error: Action required (start, save, or merge).${NC}"
    exit 1
fi

case "$ACTION" in
    start)
        if [ -z "$VALUE" ]; then
            echo -e "${RED}Error: Specify a branch name. Example: git space-start feature-mesh-parser${NC}"
            exit 1
        fi
        echo -e "${CYAN}Syncing develop trunk and spawning branch: $VALUE...${NC}"
        git checkout develop
        git pull origin develop
        git checkout -b "feature/spacepath-$VALUE"
        ;;

    save)
        MSG="${VALUE:-feat(spacepath): automated workspace snapshot}"
        echo -e "${CYAN}Executing local checkpoint: '$MSG'...${NC}"
        git add .
        git commit -m "$MSG"
        ;;

    merge)
        if [ -z "$VALUE" ]; then
            echo -e "${RED}Error: Specify the branch name to merge. Example: git space-merge feature-mesh-parser${NC}"
            exit 1
        fi
        echo -e "${CYAN}Executing rebase and merge pipeline for $VALUE...${NC}"
        git checkout develop
        git pull origin develop
        git rebase "feature/spacepath-$VALUE"
        git push origin develop
        git branch -d "feature/spacepath-$VALUE"
        echo -e "${GREEN}Branch feature/spacepath-$VALUE successfully integrated and cleared.${NC}"
        ;;

    *)
        echo -e "${RED}Error: Invalid action '$ACTION'. Valid choices: start, save, merge.${NC}"
        exit 1
        ;;
esac