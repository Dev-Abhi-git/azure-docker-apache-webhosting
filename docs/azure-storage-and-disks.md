# Azure Compute, Storage & Disk Engineering Notes

Concise reference notes covering Azure governance hierarchy, VM disks, Managed vs. Unmanaged disks, performance tiers, replication, and storage security.

---

## 1. Azure Governance Hierarchy

* **Management Group:** Enterprise-level policy and compliance scope above subscriptions
* **Subscription:** Billing and quota boundary
* **Resource Group:** Logical lifecycle and RBAC grouping for related resources
* **Resource:** Individual service instance (VM, NIC, NSG, Disk, Storage Account)

---

## 2. Virtual Machine Disks & Tiers

* **OS Disk:** Persistent boot volume (`/dev/sda` on Linux)
* **Temporary Disk:** Ephemeral host scratch storage (`/dev/sdb` / `/mnt`); not persistent across resize or relocation
* **Data Disk:** Persistent disk attached via LUN for application data or databases
* **Performance Tiers:** Standard HDD, Standard SSD, Premium SSD, and Ultra Disk

### Managed vs. Unmanaged Disks

| Feature | Managed Disks | Unmanaged Disks |
| :--- | :--- | :--- |
| **Storage Account Management** | Managed automatically by Azure | Manually created and managed in a storage account |
| **Scalability Limits** | Scales without manual storage account IOPS tracking | Bounded by storage account scalability limits (~20,000 IOPS) |
| **Availability & RBAC** | Aligned with VM fault domains and native Azure RBAC | Requires manual placement and account key/SAS handling |

---

## 3. Snapshots, Images, Replication & Security

* **Snapshot vs. VM Image:** A snapshot is a point-in-time read-only copy of a single disk; a generalized VM image captures OS and disk setup to create new VMs.
* **Encryption at Rest & in Transit:** Storage Service Encryption (SSE) encrypts data at rest by default, Azure Disk Encryption (ADE) uses DM-Crypt (Linux) or BitLocker (Windows), and HTTPS / SMB 3.0 protect data in transit.
* **Storage Replication:** LRS, ZRS, GRS, and RA-GRS across Hot, Cool, and Archive tiers.
