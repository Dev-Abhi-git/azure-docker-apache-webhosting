# azure-docker-apache-webhosting
Containerized web hosting on Microsoft Azure using Ubuntu Linux, Docker, and Apache2 — complete with deployment runbooks, Azure CLI provisioning/cleanup scripts, and compute/storage engineering notes.
# Application of Docker and Apache for Web-Hosting using the Microsoft Azure Platform

A containerized web-hosting project built on **Microsoft Azure**, demonstrating how to provision an Ubuntu Linux virtual machine, enforce Network Security Group (NSG) rules, containerize an Apache2 web server with Docker, and serve the responsive `Footcap` e-commerce frontend on host port `8084`.

* **Program:** Cloud Computing with Microsoft Azure — Globsyn Finishing School
* **Mentor:** Bidhan Acharjee
* **Team Lead:** Abhijit Gope (Cloud Architecture, Container Lifecycle Setup, Bash Automation & Verification)
* **Team Members:** Soupayan Ghosh, Soham Hait, Yachana Tamang, Mamoni Hembram

---

## Architecture Overview

* **Cloud Platform:** Microsoft Azure (Resource Groups, Virtual Networks, Network Security Groups, Standard SSD Managed Disks, Storage Accounts)
* **OS & Web Server:** Ubuntu Linux 22.04 LTS, Apache HTTP Server (`apache2`)
* **Container Runtime:** Docker Engine (`docker.io`), Docker Hub (`ubuntu`, `mongo:6.0`)
* **Application Source:** [Footcap E-Commerce Responsive UI](https://github.com/codewithsadee/footcap)

```text
Public Internet (:8084)
        │
        ▼
Azure Virtual Network + NSG (Inbound TCP 22 & TCP 8084)
        │
        ▼
Azure Ubuntu Linux VM (Standard_B1s)
        │
        └──► Docker Engine
                 ├──► Container `c04` (Ubuntu + Apache2 + Footcap UI) [Host :8084 -> Container :80]
                 └──► Image Testing (`mongo:6.0` & container state snapshots)
```

---

## Repository Structure

```text
azure-docker-apache-webhosting/
├── README.md
├── .gitignore
├── docker/
│   └── Dockerfile
├── scripts/
│   ├── provision-azure-vm.sh
│   └── cleanup-azure-resources.sh
├── docs/
│   ├── deployment-runbook.md
│   ├── azure-storage-and-disks.md
│   └── architecture-improvements.md
└── assets/
    └── deployed-website-preview.png
```

---

## Quick Start

```bash
# 1. Provision the Azure Resource Group, Ubuntu VM, and NSG rules
chmod +x scripts/provision-azure-vm.sh scripts/cleanup-azure-resources.sh
./scripts/provision-azure-vm.sh

# 2. Build and run the Apache web container
docker build -t footcap-apache:v1 ./docker
docker run -d --name c04 -p 8084:80 footcap-apache:v1

# 3. Clean up all Azure resources after testing
./scripts/cleanup-azure-resources.sh
```

---

## Documentation

* [Deployment Runbook](docs/deployment-runbook.md)
* [Azure Compute, Storage & Disk Engineering Notes](docs/azure-storage-and-disks.md)
* [Production & Scalability Roadmap](docs/architecture-improvements.md)
## Live Deployment Preview

![Deployed Footcap Storefront on Azure Apache Container](assets/deployed-website-preview.jpg)
