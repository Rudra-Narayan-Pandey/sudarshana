#!/usr/bin/env bash
# SUDARSHANA — Start Script
set -e
YELLOW='\033[1;33m'; GREEN='\033[0;32m'; CYAN='\033[0;36m'; RED='\033[0;31m'; NC='\033[0m'
echo -e "${CYAN}[1/3] Checking Node.js...${NC}"
if ! command -v node &> /dev/null; then echo -e "${RED}Node.js not found.${NC}"; exit 1; fi
echo -e "${GREEN}✓ Node.js $(node --version)${NC}"
echo -e "${CYAN}[2/3] Installing dependencies...${NC}"
cd "$(dirname "$0")/backend" && npm install
echo -e "${GREEN}✓ Dependencies ready${NC}"
echo -e "${CYAN}[3/3] Launching SUDARSHANA...${NC}"
echo -e "${GREEN}Dashboard: http://localhost:3001${NC}"
node server.js
