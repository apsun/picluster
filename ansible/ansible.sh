#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")"

# install host dependencies and ansible collections
ansible-galaxy collection install --upgrade git+https://github.com/k3s-io/k3s-ansible.git
sudo pacman -S --needed python-kubernetes python-yaml python-jsonpatch python-netaddr  # required by kubernetes.core
ansible-galaxy collection install --upgrade kubernetes.core

ansible-playbook -i inventory.yaml "${1:-ansible.yaml}" "${@:2}"
