#!/usr/bin/env bash
set -euo pipefail

# ==============================================================================
# Script: cleanup-azure-resources.sh
# Purpose: Deletes the lab Resource Group and all dependent resources (VM, Disks,
#          NIC, Public IP, NSG, VNet) to prevent ongoing Azure charges.
# ==============================================================================

RESOURCE_GROUP="${RESOURCE_GROUP:-rg-footcap-web-dev-01}"

echo "Initiating deletion of Resource Group: ${RESOURCE_GROUP}..."
az group delete \
  --name "${RESOURCE_GROUP}" \
  --yes \
  --no-wait

echo "Deletion request submitted for '${RESOURCE_GROUP}'. Verify status with: az group show -n ${RESOURCE_GROUP}"
