#!/bin/bash
if [ $# -ne 3 ]; then
    echo >&2 "usage: $0 <image> <drive> <hostname>"
    echo >&2 "example: $0 2026-12-04-raspios-trixie-arm64-lite.img /dev/sda raspberrypi5b-yellowstone"
    exit 1
fi

image_path=$1
drive_path=$2
hostname=$3

# https://docs.cloud-init.io/en/latest/reference/modules.html
# https://github.com/raspberrypi/rpi-imager/blob/main/src/customization_generator.cpp
userdata_path=$(mktemp)
tee "${userdata_path}" <<EOF
hostname: "${hostname}"
manage_etc_hosts: true
manage_resolv_conf: false
user:
  name: "${USER}"
  passwd: "$(pass hosts/${USER}@${hostname} | openssl passwd -6 -stdin)"
  lock_passwd: false
  sudo: ["ALL=(ALL) NOPASSWD:ALL"]
ssh_pwauth: true
runcmd:
  - [ systemctl, enable, --now, ssh ]
EOF

sudo rpi-imager --cli "${image_path}" "${drive_path}" --cloudinit-userdata "${userdata_path}"
