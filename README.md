# alpine-on-webOS
Run an Alpine Linux userspace on a rooted webOS TV using chroot. Access it via SSH and run Alpine packages.

Alpine Linux on WebOS.

<img width="1246" height="722" alt="fastfetch_on_alpine-webos" src="https://github.com/user-attachments/assets/f3d0df30-064c-4302-9729-0535489de50e" />



## What does this actually do?
Following these steps you can actually get Alpine Linux on an USB drive using the resources of your webOS TV, so yes, it runs in your TV, but it doesn't replace or displays anything in screen.

## Tested device

- **TV:** LG 28MT49S-PZS
- **webOS:** 3.9.3-63015
- **Architecture:** ARMv7 (32-bit)
- **Platform:** MStar Mustang
- **Kernel:** Linux 4.4.3-78.drd4tv.2

## Requirements
- A Linux computer.
- A USB drive, recommended 8GB of space or more.
- A rooted webOS TV. (In my case with DejaVuln).
- A Linux/macOS computer with ssh installed or an Android phone with Termux and ssh installed (To access Alpine).
- Some patience, and be bored.


## Preparation
1. Power On your TV (you can imagine it if you want).
2. Install homebrew channel and root it.
3. Reboot your TV.
4. Open homebrew channel app.
5. Go to settings and activate SSH Server and deactivate Telnet.
6. Reboot your TV.
7. Access your TV via SSH (You can find your TV IP in configuration -> network -> Advanced Wi-Fi configuration).
8. It will ask you the fingerprint, put yes.
9. The password is alpine.
10. Once inside, check your device info with uname -a. The important here is to know the CPU architecture (armv7l or aarch64).

## Preparing the USB drive
1. Format the drive and make a ext4 partition (obviously this will erase all data in the USB drive, be careful).
2. Start preparing the drive, do: sudo mkdir -p /mnt/lg-alpine
3. Mount the drive with: sudo mount /dev/sdb1 /mnt/lg-alpine (sdb is an example, you can see which is the USB drive with lsblk)
4. Go to https://alpinelinux.org/downloads/ and download the mini root filesystem (here you have to choose depending of the CPU architecture).
5. Extract the tar.gz file in the USB drive with: sudo tar -xpf alpine-minirootfs-x.xx.x-armv7.tar.gz -C /mnt/lg-alpine
6. Later write "sync" in the terminal and press enter (it will take some time).
7. And finally umount with: sudo umount /mnt/lg-alpine

## Starting the party in the TV.
1. Connect the USB drive, ignore the TV flags saying it's uncompatible.
2. Go to your ssh and find the usb drive with: cat /proc/partitions (it has to be a sda (or sdb/sdc) partition, not mmblk).
3. Make the mount point with mkdir -p /tmp/alpine
4. Mount the ext4 partition with mount -t ext4 /dev/sda1 /tmp/alpine
5. Now you should have mounted the Alpine's folder, do: ls -la /tmp/alpine, you should find the alpine root filesystem.
6. And now do: chroot /tmp/alpine /bin/sh
7. Now you should be in Alpine Linux, to verify it, do cat /etc/os-release. If it's all correct, you should see Alpine Linux.
8. Exit from Alpine with "exit" command.
9. Now give Alpine some partitions and devices with: mount --bind /dev /tmp/alpine/dev, mount -t proc proc /tmp/alpine/proc, mount -t sysfs sysfs /tmp/alpine/sys
10. Configure the DNS to access the internet with: cp /etc/resolv.conf /tmp/alpine/etc/resolv.conf
11. And you can enter with: chroot /tmp/alpine /bin/sh.

## Recommended tools
- fastfetch (to larp)
- htop
- w3m (to access the internet through the terminal)
- cmatrix (to larp even harder)

## Usage
- You can use it as a server (when TV powered on) or to install some Linux programs.

## Notes
- You can use the uploaded script to acces more easily to alpine. You can install it to the TV filesystem with wget.
- This may not work in all TVs and all webOS versions.
- This is my first project, so there may be mistakes. If you find one, please open an issue.
- I used AI as a learning and troubleshooting tool for some things.
- I'm not english native, don't expect very good english level here.
- I'm not responsible if you nuke random files or if you don't follow the steps.

## Recommendations
- Be really bored.
- Have friends to larp that you have Linux in your TV.







