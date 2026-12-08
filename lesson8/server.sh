#!/bin/bash
set -e
DOMAIN=stepa.local
export DEBIAN_FRONTEND=noninteractive

apt-get update -y
apt-get install -y apache2 openssl

mkdir -p /var/www/$DOMAIN /vagrant/certs
cat > /var/www/$DOMAIN/index.html <<EOF
<!DOCTYPE html>
<html lang="ru">
<head><meta charset="UTF-8"><title>$DOMAIN</title></head>
<body><h1>HTTPS работает: $DOMAIN</h1></body>
</html>
EOF

if [ ! -f /etc/ssl/private/$DOMAIN.key ]; then
  openssl req -x509 -nodes -newkey rsa:2048 -days 365 \
    -keyout /etc/ssl/private/$DOMAIN.key \
    -out /etc/ssl/certs/$DOMAIN.crt \
    -subj "/CN=$DOMAIN" \
    -addext "subjectAltName=DNS:$DOMAIN,DNS:www.$DOMAIN"
fi
cp /etc/ssl/certs/$DOMAIN.crt /vagrant/certs/$DOMAIN.crt

cat > /etc/apache2/sites-available/$DOMAIN.conf <<EOF
<VirtualHost *:80>
    ServerName $DOMAIN
    ServerAlias www.$DOMAIN
    Redirect permanent / https://$DOMAIN/
</VirtualHost>

<VirtualHost *:443>
    ServerName $DOMAIN
    DocumentRoot /var/www/$DOMAIN
    SSLEngine on
    SSLCertificateFile /etc/ssl/certs/$DOMAIN.crt
    SSLCertificateKeyFile /etc/ssl/private/$DOMAIN.key
</VirtualHost>

<VirtualHost *:443>
    ServerName www.$DOMAIN
    SSLEngine on
    SSLCertificateFile /etc/ssl/certs/$DOMAIN.crt
    SSLCertificateKeyFile /etc/ssl/private/$DOMAIN.key
    Redirect permanent / https://$DOMAIN/
</VirtualHost>
EOF

a2enmod ssl rewrite
a2dissite 000-default.conf || true
a2ensite $DOMAIN.conf
apache2ctl configtest
systemctl enable apache2
systemctl restart apache2