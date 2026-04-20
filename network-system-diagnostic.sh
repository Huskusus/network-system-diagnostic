#!/bin/bash
# ===============================
# Цвета
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}=== Network + System Diagnostic Tool (2026) ===${NC}"
echo -e "Запуск диагностики: $(date '+%Y-%m-%d %H:%M:%S')"

echo -e "\n${YELLOW}1. СЕТЕВАЯ ДИАГНОСТИКА${NC}"

# IP-адреса
echo -e "${BLUE}• Локальные IP:${NC}"
ip addr show | grep -E "inet " | awk '{print "  " $2 " → " $NF}'

# Default gateway
echo -e "\n${BLUE}• Шлюз по умолчанию:${NC}"
ip route | grep default

# Пинг Google DNS
echo -e "\n${BLUE}• Пинг 8.8.8.8 (интернет):${NC}"
ping -c 3 8.8.8.8 > /dev/null && echo -e "${GREEN}Интернет есть${NC}" || echo -e "${RED}Нет интернета${NC}"

# DNS
echo -e "\n${BLUE}• Проверка DNS:${NC}"
nslookup google.com 2>/dev/null | head -n 5 || echo -e "${RED}Проблема с DNS${NC}"

if command -v speedtest-cli &> /dev/null; then
    echo -e "\n${BLUE}• Скорость интернета:${NC}"
    speedtest-cli --simple 2>/dev/null || echo "Скорость не удалось измерить"
else
    echo -e "${YELLOW}• speedtest-cli не установлен (можно поставить: sudo apt install speedtest-cli)${NC}"
fi

# 2. СИСТЕМНАЯ ДИАГНОСТИКА
echo -e "\n${YELLOW}2. СИСТЕМНАЯ ДИАГНОСТИКА${NC}"

# CPU и Load
echo -e "${BLUE}• Загрузка CPU и Load Average:${NC}"
uptime

# RAM
echo -e "\n${BLUE}• Оперативная память:${NC}"
free -h

# Диск
echo -e "\n${BLUE}• Свободное место на дисках:${NC}"
df -h 

echo -e "\n${GREEN}Диагностика завершена!${NC}"
echo "=================================================="

# Сохранение отчёта
REPORT="diagnostic-report-$(date '+%Y%m%d-%H%M').txt"
{
    echo "=== Network + System Diagnostic Tool ==="
    echo "Дата: $(date)"
    echo "Hostname: $(hostname)"
    echo "=================================================="
    ip addr
    ip route
    ping -c 3 8.8.8.8
    nslookup google.com
    uptime
    free -h
    df -h
} > "$REPORT"

echo -e "${GREEN} Отчёт сохранён в файл: ${REPORT}${NC}"
