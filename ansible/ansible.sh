#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"

sudo pacman -S --needed python-kubernetes python-yaml python-jsonpatch python-netaddr
ansible-galaxy collection install --upgrade git+https://github.com/k3s-io/k3s-ansible.git kubernetes.core
ansible-playbook -i inventory.yaml "${1:-ansible.yaml}" "${@:2}"
