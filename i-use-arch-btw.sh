#!/bin/bash

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

if ! command -v toilet &> /dev/null; then
    echo -e "${YELLOW}⚠ toilet not found in system${NC}"
    echo ""
    
    while true; do
        echo -n "Do you want to install? [Y/n]: "
        read -r yn
        
        case $yn in
            [Yy]* | "" )
                echo -e "${GREEN}Installing toilet...${NC}"
                sudo pacman -S --noconfirm toilet
                
                if [ $? -eq 0 ]; then
                    echo -e "${GREEN}✓ Installation successful!${NC}"
                    break
                else
                    echo -e "${RED}❌ Installation failed${NC}"
                    exit 1
                fi
                ;;
            [Nn]* )
                echo -e "${RED}Installation cancelled${NC}"
                exit 0
                ;;
            * )
                echo "Please answer y or n"
                ;;
        esac
    done
fi

clear
toilet -t -f mono12 "I use Arch btw"
