# Azure Enterprise BCDR & Disaster Recovery Engineering

<p align="center">
  <img src="https://img.shields.io/badge/Azure%20Site%20Recovery-BCDR-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white" />
  <img src="https://img.shields.io/badge/Terraform-Recovery%20Vault-7B42BC?style=for-the-badge&logo=terraform&logoColor=white" />
  <img src="https://img.shields.io/badge/RTO%20%2F%20RPO-Validated-10B981?style=for-the-badge" />
</p>

Enterprise **Backup & Disaster Recovery (BCDR)** architecture using Azure Site Recovery (ASR), Azure Backup, Recovery Services Vault (GRS), cross-region replication, automated failover/failback runbooks, and RTO/RPO DR drill validation.

## BCDR Replication & Failover Flow

```mermaid
flowchart LR
    Primary["Primary Region (East US 2)"] -->|Continuous Replication| ASR["Azure Site Recovery"]
    Primary -->|Daily Snapshot| RSV["Recovery Services Vault (GRS)"]
    ASR -->|Automated Failover| Secondary["DR Region (Central US)"]
    RSV -->|Cross-Region Restore| Secondary
    Secondary -->|DR Drill Validation| Report["RTO / RPO Compliance Report"]
```

## Repository Structure

```text
azure-enterprise-bcdr-dr/
├── main.tf
├── variables.tf
├── terraform.tfvars.example
├── .gitignore
├── runbooks/dr-failover-validation.ps1
└── README.md
```

## Quick Start

```bash
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan -out=tfplan
```
