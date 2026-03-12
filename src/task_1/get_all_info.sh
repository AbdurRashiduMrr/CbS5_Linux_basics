#!/bin/bash

apt update
apt install -y cowsay sl

echo "--- Версия ядра и ОС ---" > info
uname -a >> info
cat /etc/os-release >> info

echo -e "\n--- Установленные пакеты ---" >> info
dpkg -l >> info

echo -e "\n--- Запущенные процессы ---" >> info
ps aux >> info

echo -e "\n--- Открытые порты ---" >> info
ss -tuln >> info

tar -cf OS_RESULT.tar info

