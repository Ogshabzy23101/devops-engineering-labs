#!/bin/bash
set -e 
# inspect the ubuntu UID GID 
id ubuntu
# create person user "engineer01"
sudo adduser engineer01
# add dami to the developer group
sudo usermod -aG developers
#change directory to /home
cd ..
# configyre ssh key for engineer01
## create directory for the key
echo "creating .ssh directory"
sudo mkdir -p home/engineer01/.ssh
## copy key file
sudo cp ubuntu/.ssh/authorize_keys engineer01/.ssh/
## create webapp service user
sudo useradd --system --shell /usr/sbin/nologin webapp
## change directory to /
cd ..
## create /apt/webapp
sudo mkdir -p apt/webapp
## change ownership of apt/webapp
sudo chown -R webapp:webapp /apt/webapp
## change permission
sudo chmod 700 /apt/webapp

