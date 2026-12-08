#!/bin/bash
set -e
DOMAIN=stepa.local
SERVER_IP=192.168.56.21

apt-get update -y
apt-get install -y ca-certificates curl

sed -i "/$DOMAIN/d" /etc/hosts
echo "$SERVER_IP $DOMAIN www.$DOMAIN" >> /etc/hosts

cp /vagrant/certs/$DOMAIN.crt /usr/local/share/ca-certificates/$DOMAIN.crt
update-ca-certificates