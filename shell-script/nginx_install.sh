#!/bin/bash

if [ $# -ne 3 ]; then
    echo "Usage: $0 <site_one> <site_two> <site_three>"
    exit 1
fi

SITE_ONE=$1
SITE_TWO=$2
SITE_THREE=$3


port=$(ss -Htuln sport = :80)
echo "port is $port"

if [ -z "$port" ] && [ -z "$(which nginx)" ];
then echo "nginx is not installed"
sudo apt-get install -y nginx
if [ $? -ne 0 ];
then echo "nginx installation failed"
else echo "nginx installed successfully"
fi
else echo "nginx is installed"
if [ -L /etc/nginx/conf.d/http.conf ]; then
    echo "link exist"
else
    sudo ln -s "$(pwd)/learning-project/shell-script/nginx/conf.d/http.conf" /etc/nginx/conf.d/http.conf
    sudo ln -s "$(pwd)/learning-project/shell-script/nginx/sites-available/v-hosts" /etc/nginx/sites-available/v-hosts
    sudo ln -s /etc/nginx/sites-available/v-hosts /etc/nginx/sites-enabled/v-hosts
    echo "link created"
    sudo systemctl reload nginx
    curl -I "$SITE_ONE"
    curl -I "$SITE_TWO"
    curl -I "$SITE_THREE"
fi
fi
