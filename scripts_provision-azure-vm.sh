#!/usr/bin/env bash
set -euo pipefail

# ==============================================================================
# Script: provision-azure-vm.sh
# Purpose: Provisions a tagged Azure Resource Group, an Ubuntu 22.04 LTS VM with
#          SSH key authentication, and Network Security Group (NSG) rules for
#          SSH (22) and the containerized Apache web server (8084).
# ==============================================================================

RESOURCE_GROUP="${RESOURCE_GROUP:-rg-footcap-web-dev-01}"
LOCATION="${LOCATION:-centralindia}"
VM_NAME="${VM_NAME:-vm-ubuntu-docker-01}"
VM_IMAGE="${VM_IMAGE:-Ubuntu2204}"
VM_SIZE="${VM_SIZE:-Standard_B1s}"
ADMIN_USERNAME="${ADMIN_USERNAME:-azureuser}"

TAGS=(
  "Environment=Dev"
  "Owner=AbhijitGope"
  "Project=DockerApacheWebHosting"
)

echo "=== [1/4] Creating tagged Azure Resource Group: ${RESOURCE_GROUP} ==="
az group create \
  --name "${RESOURCE_GROUP}" \
  --location "${LOCATION}" \
  --tags "${TAGS[@]}"

echo "=== [2/4] Provisioning Ubuntu Virtual Machine: ${VM_NAME} ==="
az vm create \
  --resource-group "${RESOURCE_GROUP}" \
  --name "${VM_NAME}" \
  --image "${VM_IMAGE}" \
  --size "${VM_SIZE}" \
  --admin-username "${ADMIN_USERNAME}" \
  --generate-ssh-keys \
  --public-ip-sku Standard \
  --tags "${TAGS[@]}"

echo "=== [3/4] Configuring NSG Inbound Rules (SSH: 22, Web App: 8084) ==="
az vm open-port \
  --resource-group "${RESOURCE_GROUP}" \
  --name "${VM_NAME}" \
  --port 22 \
  --priority 1001

az vm open-port \
  --resource-group "${RESOURCE_GROUP}" \
  --name "${VM_NAME}" \
  --port 8084 \
  --priority 1010

echo "=== [4/4] Fetching Public IP & Connection Details ==="
PUBLIC_IP=$(az vm show -d -g "${RESOURCE_GROUP}" -n "${VM_NAME}" --query publicIps -o tsv)

echo "Provisioning complete!"
echo "SSH Command : ssh ${ADMIN_USERNAME}@${PUBLIC_IP}"
echo "Web Endpoint: http://${PUBLIC_IP}:8084"
