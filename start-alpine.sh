#!/bin/sh

ALPINE="/tmp/alpine"
DEVICE="/dev/sda1"

echo "[+] Starting the party"

# Check USB drive
if [ ! -b "$DEVICE" ]; then
    echo "[-] Can't find $DEVICE"
    echo "    Make sure the USB drive is connected."
    exit 1
fi

# Create mount point
mkdir -p "$ALPINE"

# Mount Alpine
if ! grep -q " $ALPINE " /proc/mounts; then
    echo "[+] Mounting $DEVICE..."
    mount -t ext4 "$DEVICE" "$ALPINE" || exit 1
fi

# /dev
if ! grep -q " $ALPINE/dev " /proc/mounts; then
    echo "[+] Mounting /dev..."
    mount --bind /dev "$ALPINE/dev" || exit 1
fi

# /proc
if ! grep -q " $ALPINE/proc " /proc/mounts; then
    echo "[+] Mounting /proc..."
    mount -t proc proc "$ALPINE/proc" || exit 1
fi

# /sys
if ! grep -q " $ALPINE/sys " /proc/mounts; then
    echo "[+] Mounting /sys..."
    mount -t sysfs sysfs "$ALPINE/sys" || exit 1
fi

# Copy webOS DNS configuration into Alpine
if [ -f /etc/resolv.conf ]; then
    cp /etc/resolv.conf "$ALPINE/etc/resolv.conf"
fi

echo "[+] Entering Alpine"
echo

exec chroot "$ALPINE" /bin/sh
