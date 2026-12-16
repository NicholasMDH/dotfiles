#! /usr/bin/bash
# This is the simple way to fix VMWare if vmmon and vmnet are already installed
DIR_NAME="/home/nicholas/Documents/VMWare/vmware-host-modules-workstation-17.5.1"

if [ -d $DIR_NAME ]; then
  echo "Modules already installed, skipping download"
else
  mkdir /home/nicholas/Documents/VMWare
  cd /home/nicholas/Documents/VMWare
  wget https://github.com/mkubecek/vmware-host-modules/archive/workstation-17.5.1.tar.gz
  tar -xzf workstation-17.5.1.tar.gz
fi

cd /home/nicholas/Documents/VMWare/vmware-host-modules-workstation-17.5.1
make
sudo vmware-modconfig --console --install-all
