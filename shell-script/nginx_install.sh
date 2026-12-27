#!/bin/bash


port=$(ss -Htuln 'sport=:80')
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
    echo "link created"
fi
fi
