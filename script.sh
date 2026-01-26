#!/bin/bash

set -euo pipefail    # stop script if any command fails

# defining variables
git_url="xyz"

#defining globle function
to_print() {
    echo "==== $1 ===="
}

# update and upgrade system
to_print "update and upgrade system......"
sudo apt update && sudo apt upgrade -y

# installation of apache2
to_print "Installation of Apache Server......"
if ! command -v apache2 >/dev/null 2>&1; then
  sudo apt install -y apache2
fi
# command -v apache2 >/dev/null || (sudo apt update && sudo apt install -y apache2)

# start+enable of Apache
to_print "Enable Apache...."

sudo systemctl enable apache2
sudo systemctl start apache2

if systemctl is-active --quiet apache2; then
  echo "Apache is running. Moving forward..."
else
  echo "Apache is NOT running. Stopping..."
  exit 1
fi

# installation of Git
to_print "Installation of Git......"
if ! command -v git >/dev/null 2>&1; then
  sudo apt install -y git
  echo "Git Installed successfully...."
fi

# cloning of code from git
to_print "Cloning of Code....."
git clone "$git_url" bash-project

# configure Apache
to_print "Configuration setup of Apache Server....."
sudo rm -rf /var/www/html/*
cd bash-project
sudo cp -r "$PWD"/* /var/www/html/

# Configuring SSL Certification 
to_print "Configure SSL Certification..."
  
sudo openssl req -x509 -nodes -days 365 \
-newkey rsa:2048 \
-keyout /etc/ssl/private/apache.key \
-out /etc/ssl/certs/apache.crt \
-subj "/C=IN/ST=State/L=City/O=DevOps/CN=localhost"

sudo a2enmod ssl
sudo a2enmod rewrite
sudo a2ensite default-ssl

sudo tee /etc/apache2/sites-available/default-ssl.conf > /dev/null <<EOF
<VirtualHost *:443>
    DocumentRoot /var/www/html

    SSLEngine on
    SSLCertificateFile /etc/ssl/certs/apache.crt
    SSLCertificateKeyFile /etc/ssl/private/apache.key
</VirtualHost>
EOF

# restart/reload apache
sudo systemctl restart apache2
if systemctl is-active --quiet apache2; then
  echo "Apache is running. Moving forward..."
else
  echo "Apache is NOT running. Stopping..."
  exit 1
fi

to_print "Deployment successful"
to_print "Website is running on https://localhost> or https://<EC2-Ip>"

to_print "A minor Bash Script Project...."
