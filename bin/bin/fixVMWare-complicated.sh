#! /usr/bin/bash
# This is the full fix if vmmon and vmnet aren't installed at all
#
sudo vmware-modconfig --console --install-all

# Generate keys
openssl req -new -x509 -newkey rsa:2048 -keyout VMWARE25.priv -outform DER -out VMWARE25.der -nodes -days 36500 -subj "/CN=VMWARE/"

# Sign the two kernel modules with the key we just created
sudo /usr/src/linux-headers-$(uname -r)/scripts/sign-file sha256 ./VMWARE25.priv ./VMWARE25.der $(modinfo -n vmmon)
sudo /usr/src/linux-headers-$(uname -r)/scripts/sign-file sha256 ./VMWARE25.priv ./VMWARE25.der $(modinfo -n vmnet)

# Check that the signatures were applied correctly
tail $(modinfo -n vmmon) | grep "Module signature appended"

# Import new key into MOK
echo "Signing new keys, enter password '2525vmware'"
sudo mokutil --import VMWARE25.der

echo "Modules signed successfully, reboot and enter the password again!"
