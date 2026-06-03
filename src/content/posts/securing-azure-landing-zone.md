---
title: "Securing Your Azure Landing Zone: A Practical Guide"
description: "Build a secure foundation for your Azure environment with these essential security controls and best practices for landing zones."
pubDate: 2026-05-25
category: "Security"
tags: ["azure", "security", "landing-zone", "compliance", "governance"]
author: "Azure Migrate Team"
image: "/images/azure-security.jpg"
---

An Azure Landing Zone is your secure, scalable foundation for cloud adoption. Getting security right from the start prevents costly refactoring later. Here's your practical guide to securing your Azure Landing Zone.

## What is an Azure Landing Zone?

An Azure Landing Zone is a pre-configured environment that provides:
- Identity and access management
- Network topology and connectivity
- Security and compliance controls
- Resource organization and governance
- Operational management

Think of it as the blueprint for all future Azure deployments.

## Core Security Pillars

### 1. Identity and Access Management

**Implement Azure AD with Zero Trust:**

```bash
# Enable Azure AD Conditional Access
# Require MFA for all administrators
az ad policy create \
  --display-name "Require MFA for Admins" \
  --conditions @conditions.json \
  --grant-controls @grant-controls.json
```

**Key configurations:**
- ✅ Enforce Multi-Factor Authentication (MFA) for all users
- ✅ Use Azure AD Privileged Identity Management (PIM) for admin access
- ✅ Implement Conditional Access policies
- ✅ Enable Azure AD Identity Protection
- ✅ Use managed identities instead of service principals where possible

**Best Practice:** Never use permanent admin privileges. Use PIM for just-in-time elevation.

### 2. Network Security

Implement a hub-and-spoke network topology:

```
Hub VNet (Central)
  ├── Azure Firewall
  ├── VPN Gateway
  └── Azure Bastion

Spoke VNets (Workloads)
  ├── Production Spoke
  ├── Development Spoke
  └── DMZ Spoke
```

**Essential controls:**
- Network Security Groups (NSGs) on every subnet
- Azure Firewall for centralized traffic inspection
- Azure DDoS Protection Standard for internet-facing resources
- Azure Bastion for secure VM access (no public IPs)
- Private Endpoints for PaaS services

**NSG Best Practices:**

```bash
# Create NSG with deny-all default
az network nsg create \
  --name web-tier-nsg \
  --resource-group prod-rg

# Allow only HTTPS from Application Gateway
az network nsg rule create \
  --name Allow-HTTPS-from-AppGW \
  --nsg-name web-tier-nsg \
  --resource-group prod-rg \
  --priority 100 \
  --source-address-prefixes "10.0.1.0/24" \
  --destination-port-ranges 443 \
  --access Allow \
  --protocol Tcp
```

### 3. Data Protection

**Encryption everywhere:**

| Layer | Solution |
|-------|----------|
| Data at rest | Azure Storage Service Encryption (enabled by default) |
| Data in transit | TLS 1.2+ only |
| Database encryption | Transparent Data Encryption (TDE) |
| Secrets management | Azure Key Vault |
| Disk encryption | Azure Disk Encryption |

**Key Vault implementation:**

```powershell
# Create Key Vault with purge protection
New-AzKeyVault -Name "prod-kv-001" `
  -ResourceGroupName "security-rg" `
  -Location "East US" `
  -EnablePurgeProtection `
  -EnableSoftDelete `
  -EnabledForDiskEncryption

# Store database connection string
Set-AzKeyVaultSecret -VaultName "prod-kv-001" `
  -Name "SqlConnectionString" `
  -SecretValue (ConvertTo-SecureString "Server=..." -AsPlainText -Force)
```

**Critical:** Enable soft delete and purge protection on all Key Vaults. This prevents accidental or malicious deletion of secrets.

### 4. Security Monitoring and Compliance

**Microsoft Defender for Cloud (formerly Azure Security Center):**

Enable all Defender plans:
- ✅ Defender for Servers
- ✅ Defender for App Service
- ✅ Defender for Storage
- ✅ Defender for SQL
- ✅ Defender for Key Vault
- ✅ Defender for Container Registries

**Azure Sentinel for SIEM:**

```bash
# Deploy Azure Sentinel workspace
az sentinel workspace create \
  --resource-group security-rg \
  --workspace-name sentinel-prod

# Enable data connectors for Azure Activity, Azure AD
az sentinel data-connector create \
  --connector-id AzureActiveDirectory \
  --workspace-name sentinel-prod
```

### 5. Governance and Policy

**Azure Policy for automated compliance:**

Essential built-in policies to assign:

```json
{
  "policies": [
    "Require resource tags (CostCenter, Environment, Owner)",
    "Allowed virtual machine SKUs",
    "Allowed locations (data residency)",
    "Storage accounts should use customer-managed keys",
    "Diagnostic logs should be enabled",
    "Azure Backup should be enabled for VMs",
    "SQL servers should have auditing enabled"
  ]
}
```

**Implementation:**

```bash
# Assign policy at subscription level
az policy assignment create \
  --name "require-tags" \
  --display-name "Require Tags on Resources" \
  --policy "f27f0f3e-..." \
  --params @params.json \
  --scope "/subscriptions/{subscription-id}"
```

## Security Baseline Checklist

Use this checklist when setting up each new landing zone:

### Identity
- [ ] Azure AD Premium P2 license enabled
- [ ] MFA enforced for all users
- [ ] Conditional Access policies configured
- [ ] PIM enabled for administrative roles
- [ ] Emergency access accounts configured
- [ ] Azure AD Identity Protection enabled

### Network
- [ ] Hub-and-spoke topology implemented
- [ ] Azure Firewall configured with threat intelligence
- [ ] NSGs on all subnets
- [ ] DDoS Protection Standard enabled
- [ ] Azure Bastion deployed
- [ ] Private Endpoints for PaaS services

### Data Protection
- [ ] Key Vault with purge protection
- [ ] TLS 1.2 enforced on all services
- [ ] Database encryption enabled
- [ ] Backup policies configured
- [ ] Data classification completed

### Monitoring
- [ ] Microsoft Defender for Cloud enabled (all plans)
- [ ] Azure Sentinel deployed
- [ ] Log Analytics workspace configured
- [ ] Activity log retention set to 90+ days
- [ ] Security alerts configured
- [ ] Automated playbooks for incident response

### Governance
- [ ] Resource naming convention documented
- [ ] Tagging strategy implemented
- [ ] Azure Policy assignments created
- [ ] RBAC roles assigned (least privilege)
- [ ] Management groups structure defined
- [ ] Cost budgets and alerts configured

## Common Security Mistakes to Avoid

### ❌ Mistake #1: Using Shared Admin Accounts
**Instead:** Assign individual accounts with RBAC roles. Use PIM for elevated access.

### ❌ Mistake #2: Exposing Management Ports to Internet
**Instead:** Use Azure Bastion or VPN for administrative access. Never open RDP/SSH to 0.0.0.0/0.

### ❌ Mistake #3: Storing Secrets in Code or Configuration
**Instead:** Always use Azure Key Vault. Reference secrets with managed identity.

### ❌ Mistake #4: Ignoring Security Recommendations
**Instead:** Review Defender for Cloud recommendations weekly. Remediate high/critical findings within SLA.

### ❌ Mistake #5: No Disaster Recovery Plan
**Instead:** Implement Azure Site Recovery. Test failover quarterly.

## Security Automation with Azure Policy

Example remediation policy that automatically configures secure transfer on storage accounts:

```json
{
  "if": {
    "allOf": [
      {
        "field": "type",
        "equals": "Microsoft.Storage/storageAccounts"
      },
      {
        "field": "Microsoft.Storage/storageAccounts/supportsHttpsTrafficOnly",
        "notEquals": "true"
      }
    ]
  },
  "then": {
    "effect": "DeployIfNotExists",
    "details": {
      "type": "Microsoft.Storage/storageAccounts",
      "existenceCondition": {
        "field": "Microsoft.Storage/storageAccounts/supportsHttpsTrafficOnly",
        "equals": "true"
      },
      "deployment": {
        "properties": {
          "mode": "incremental",
          "template": {
            "$schema": "https://schema.management.azure.com/schemas/2019-04-01/deploymentTemplate.json#",
            "contentVersion": "1.0.0.0",
            "resources": [
              {
                "type": "Microsoft.Storage/storageAccounts",
                "apiVersion": "2021-04-01",
                "name": "[field('name')]",
                "properties": {
                  "supportsHttpsTrafficOnly": true
                }
              }
            ]
          }
        }
      }
    }
  }
}
```

## Compliance Frameworks

Azure supports compliance with:
- ISO 27001, 27017, 27018
- SOC 1, 2, and 3
- PCI DSS Level 1
- HIPAA/HITECH
- GDPR
- FedRAMP
- And 90+ other certifications

Use **Azure Compliance Manager** to track your compliance posture.

## Conclusion

Securing your Azure Landing Zone requires a layered approach across identity, network, data, and governance. By implementing these controls from day one, you build a solid foundation that scales securely as your cloud adoption grows.

**Next Steps:**
1. Download the [Azure Landing Zone Security Checklist](/downloads/security-checklist.pdf)
2. Review [Microsoft Cloud Adoption Framework](https://docs.microsoft.com/azure/cloud-adoption-framework/)
3. Complete [Azure Security Benchmark assessment](https://docs.microsoft.com/security/benchmark/azure/)

**Remember:** Security is not a one-time project—it requires continuous monitoring, updating, and improvement.

---

*What security challenges have you faced with Azure Landing Zones? Share your experiences!*
