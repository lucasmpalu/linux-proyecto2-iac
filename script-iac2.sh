#!/bin/bash

echo "Actualizando el servidor..."

apt-get update
apt-get upgrade -y

apt-get install apache2 -y
apt-get install unzip -y

cd /tmp

#wget para BAJAR EL REPO y unzip para DESCOMPRIMIR el repo
wget https://github.com/denilsonbonatti/linux-site-dio/archive/refs/heads/main.zip
unzip main.zip
cd linux-site-dio-main

#Todos los archivos del directorio actual los copio en el html de APACHE
cp -R * /var/www/html

