#!/bin/bash

groupadd -f default_users
id -u user &>/dev/null || useradd -m -g default_users user

groupadd -f secret_users

for u in secret_agent secret_spy secret_boss; do
    id -u "$u" &>/dev/null || useradd -m -g secret_users "$u"
done

# === Доступ пользователей secret_users к домашним директориям друг друга ===
# Убираем запрет доступа к домашним папкам (по умолчанию они 700)
for u in secret_agent secret_spy secret_boss; do
    chmod 770 /home/$u
    chgrp secret_users /home/$u
done

chmod 777 /var

apt update -y
apt install -y apache2
systemctl enable apache2
systemctl start apache2
systemctl status apache2 --no-pager

# === Разрешаем пользователям default_users выполнять sudo без пароля ===
echo "%default_users ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/default_users
chmod 440 /etc/sudoers.d/default_users

echo "=== Настройка завершена успешно! ==="

