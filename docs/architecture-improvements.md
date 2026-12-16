# Production & Scalability Roadmap

How this single-VM Docker and Apache lab deployment scales into a resilient, observable Azure production environment.

---

## 1. Compute Sizing & Auto-Scaling

* Right-size VM families to workload profiles (such as General Purpose, Compute Optimized, Memory Optimized, or Storage Optimized).
* Use **Virtual Machine Scale Sets (VMSS)** with metric-based auto-scaling rules behind a load balancer instead of a single VM instance.

---

## 2. High Availability & Resilience

* Use **Availability Sets** (Fault Domains and Update Domains) or **Availability Zones** (physically separate zones with independent power, cooling, and networking) to protect against hardware faults and maintenance reboots.
* Align storage redundancy (**LRS**, **ZRS**, **GRS**, **RA-GRS**) with recovery objectives.

---

## 3. Backup, IaC & Monitoring

* Schedule VM backups into a **Recovery Services Vault** alongside disk snapshots.
* Replace manual steps and interactive container commits with version-controlled `Dockerfile` builds and Infrastructure-as-Code templates.
* Monitor metrics, Activity Logs, diagnostics, and alerts through **Azure Monitor** and **Log Analytics**.
