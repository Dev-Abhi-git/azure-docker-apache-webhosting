# Deployment Runbook: Containerized Apache Web Hosting on Azure

Step-by-step guide to provisioning an Ubuntu Linux VM on Microsoft Azure, configuring NSG rules, running Docker containers (`c01`, `c04`, and `mongo:6.0`), and serving the `Footcap` storefront on port `8084`.

---

## 1. Prerequisites

* Active Microsoft Azure subscription
* Azure CLI installed locally or Azure Cloud Shell
* OpenSSH client and SSH key pair (`.pem`)
* Basic Linux shell and `systemd` familiarity

---

## 2. Step 1 — Provision VM & NSG Rules

```bash
chmod +x scripts/provision-azure-vm.sh scripts/cleanup-azure-resources.sh
./scripts/provision-azure-vm.sh
```

Connect to the VM over SSH and install Docker:

```bash
ssh <admin-username>@<vm-public-ip>
sudo apt update -y && sudo apt upgrade -y
sudo apt install docker.io -y
sudo systemctl start docker
sudo systemctl enable docker
```

---

## 3. Step 2 — Container Lifecycle & Image Lab

```bash
sudo docker images
sudo docker pull mongo:6.0

# Create and test interactive container c01
sudo docker run -it --name c01 ubuntu /bin/bash
apt update -y && apt install apache2 -y
touch file1 file2 file3
exit

# Inspect, restart, attach, and commit snapshot image
sudo docker ps -a
sudo docker start c01
sudo docker attach c01
sudo docker commit c01 testimage:v1.0
```

---

## 4. Step 3 — Deploy Apache2 & Footcap (`c04`)

```bash
sudo docker run -it -p 8084:80 --name c04 ubuntu /bin/bash
apt update -y
DEBIAN_FRONTEND=noninteractive apt install -y apache2 git
which apache2
service apache2 start
rm -rf /var/www/html/*
git clone https://github.com/codewithsadee/footcap.git /var/www/html
```

---

## 5. Step 4 — Verify & Clean Up

```bash
sudo docker ps --filter "name=c04"
curl -I http://localhost:8084
```

Open `http://<vm-public-ip>:8084` in a browser to verify the site, then clean up resources when finished:

```bash
./scripts/cleanup-azure-resources.sh
```
