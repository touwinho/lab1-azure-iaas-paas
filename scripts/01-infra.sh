#!/usr/bin/env bash
# Tworzenie infrastruktury IaaS w Azure (uruchamiane w Azure Cloud Shell)
set -euo pipefail
RG=rg-zad1-tolwinski; LOC=austriaeast; SUF=zad1-tolwinski
TAGS="projekt=uslugi-chmurowe student=tolwinski zadanie=lab1"
MYIP=${MYIP:?ustaw MYIP=<twoj publiczny IP>}            # adres, z ktorego wolno SSH
SHELLIP=$(curl -s https://api.ipify.org)                 # adres Cloud Shell (do testow SSH)

az group create -n $RG -l $LOC --tags $TAGS
az network vnet create -g $RG -n vnet-$SUF --address-prefixes 10.10.0.0/16 \
  --subnet-name snet-web --subnet-prefixes 10.10.1.0/24 --tags $TAGS
az network nsg create -g $RG -n nsg-$SUF --tags $TAGS
az network nsg rule create -g $RG --nsg-name nsg-$SUF -n Allow-SSH-MyIP --priority 100 \
  --protocol Tcp --destination-port-ranges 22 --source-address-prefixes $MYIP/32 $SHELLIP/32 --access Allow
az network nsg rule create -g $RG --nsg-name nsg-$SUF -n Allow-HTTP-HTTPS --priority 110 \
  --protocol Tcp --destination-port-ranges 80 443 --source-address-prefixes Internet --access Allow
az network vnet subnet update -g $RG --vnet-name vnet-$SUF -n snet-web --network-security-group nsg-$SUF
az network public-ip create -g $RG -n pip-$SUF --sku Standard --allocation-method Static --tags $TAGS
az vm create -g $RG -n vm-$SUF --image Ubuntu2404 --size Standard_B2ats_v2 \
  --vnet-name vnet-$SUF --subnet snet-web --public-ip-address pip-$SUF --nsg "" \
  --admin-username azureuser --generate-ssh-keys --authentication-type ssh \
  --storage-sku Premium_LRS --os-disk-size-gb 64 --tags $TAGS
