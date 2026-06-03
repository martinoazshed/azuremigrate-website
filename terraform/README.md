# Azure Static Web Apps Infrastructure

This directory contains Terraform configuration for deploying the Azure Static Web App infrastructure.

## Prerequisites

- [Terraform](https://www.terraform.io/downloads.html) >= 1.0
- [Azure CLI](https://docs.microsoft.com/en-us/cli/azure/install-azure-cli)
- Azure subscription with appropriate permissions

## Quick Start

### 1. Authenticate with Azure

```bash
az login
az account set --subscription "YOUR_SUBSCRIPTION_ID"
```

### 2. Configure Variables

Copy the example variables file and update with your values:

```bash
cp terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars` with your specific configuration:
- Update `github_repo_url` with your repository URL
- Update `custom_domain` with your domain name
- Adjust other variables as needed

### 3. Initialize Terraform

```bash
terraform init
```

### 4. Review the Plan

```bash
terraform plan
```

### 5. Apply the Configuration

```bash
terraform apply
```

Type `yes` when prompted to confirm.

### 6. Get the API Key

After successful deployment, retrieve the API key for GitHub Actions:

```bash
terraform output -raw api_key
```

**Important:** Save this key securely. You'll need it for GitHub Actions setup.

## Outputs

| Output | Description |
|--------|-------------|
| `static_web_app_id` | Azure resource ID of the Static Web App |
| `static_web_app_url` | Default URL (e.g., nice-grass-123abc.azurestaticapps.net) |
| `api_key` | Deployment token for GitHub Actions (sensitive) |
| `resource_group_name` | Name of the created resource group |
| `deployment_instructions` | Step-by-step next steps |

## Post-Deployment Steps

### 1. Configure GitHub Actions

1. Go to your GitHub repository
2. Navigate to **Settings** → **Secrets and variables** → **Actions**
3. Click **New repository secret**
4. Name: `AZURE_STATIC_WEB_APPS_API_TOKEN`
5. Value: Paste the API key from `terraform output -raw api_key`
6. Click **Add secret**

### 2. Deploy Your Site

Push your code to trigger the GitHub Actions workflow:

```bash
git add .
git commit -m "Initial deployment"
git push origin main
```

GitHub Actions will automatically build and deploy your site.

### 3. Configure Custom Domain

After deployment succeeds:

1. Go to [Azure Portal](https://portal.azure.com)
2. Navigate to your Static Web App resource
3. Select **Custom domains** from the menu
4. Click **+ Add**
5. Enter your domain name (e.g., `azuremigrate.com`)
6. Follow the DNS verification instructions
7. Repeat for `www.azuremigrate.com`

**DNS Configuration Example:**

```
Type: CNAME
Name: www
Value: <your-app-name>.azurestaticapps.net

Type: ALIAS or ANAME (or CNAME if www redirect)
Name: @
Value: <your-app-name>.azurestaticapps.net
```

SSL certificates are automatically provisioned and renewed.

## File Structure

```
terraform/
├── providers.tf              # Terraform and Azure provider configuration
├── variables.tf              # Input variable definitions
├── main.tf                   # Main resource definitions
├── outputs.tf                # Output values
├── terraform.tfvars.example  # Example variable values
└── README.md                 # This file
```

## Cost Estimation

**Free Tier (Default):**
- 100 GB bandwidth per month
- Custom domains with SSL
- Unlimited environments (staging, production, PRs)
- **Cost: $0/month**

**Standard Tier:**
- 100 GB bandwidth included
- $0.20 per additional GB
- Advanced features (authentication, custom functions)
- **Cost: $9/month + overages**

Most sites remain in the Free tier indefinitely.

## Managing State

### Local State (Default)

By default, Terraform state is stored locally in `terraform.tfstate`. 

**⚠️ Warning:** Local state files contain sensitive information (API keys). Never commit them to Git.

### Remote State (Recommended for Teams)

For production or team environments, use Azure Storage for remote state:

1. Create a storage account for Terraform state:

```bash
az group create --name terraform-state-rg --location eastus
az storage account create --name tfstateazuremigrate --resource-group terraform-state-rg --location eastus --sku Standard_LRS
az storage container create --name tfstate --account-name tfstateazuremigrate
```

2. Uncomment the backend configuration in `providers.tf`:

```hcl
backend "azurerm" {
  resource_group_name  = "terraform-state-rg"
  storage_account_name = "tfstateazuremigrate"
  container_name       = "tfstate"
  key                  = "azuremigrate.tfstate"
}
```

3. Re-initialize Terraform:

```bash
terraform init -migrate-state
```

## Common Commands

```bash
# Initialize Terraform
terraform init

# Validate configuration
terraform validate

# Format configuration files
terraform fmt

# Plan changes
terraform plan

# Apply changes
terraform apply

# Show current state
terraform show

# List resources
terraform state list

# Show specific output
terraform output static_web_app_url

# Destroy all resources (⚠️ DANGER)
terraform destroy
```

## Upgrading from Free to Standard Tier

If you exceed 100 GB bandwidth/month, upgrade to Standard tier:

1. Update `terraform.tfvars`:
```hcl
sku_tier = "Standard"
```

2. Apply the change:
```bash
terraform apply
```

The upgrade happens with zero downtime.

## Troubleshooting

### Issue: "Error creating Static Web App"

**Solution:** Ensure you're logged in to Azure CLI and have selected the correct subscription:
```bash
az account show
az account set --subscription "YOUR_SUBSCRIPTION_ID"
```

### Issue: "Insufficient permissions"

**Solution:** Your Azure account needs `Contributor` role on the subscription or resource group.

### Issue: API key not showing in output

**Solution:** The API key is marked as sensitive. Use:
```bash
terraform output -raw api_key
```

### Issue: Custom domain not working

**Solution:** 
1. Verify DNS records are correctly configured
2. Allow up to 48 hours for DNS propagation
3. SSL certificate provisioning takes 15-60 minutes
4. Check the custom domain status in Azure Portal

## Security Best Practices

1. **Never commit** `terraform.tfvars` or `terraform.tfstate` to version control
2. **Use remote state** with state locking for team environments
3. **Rotate API keys** if compromised via Azure Portal
4. **Use service principal** authentication for CI/CD pipelines
5. **Enable Azure Policy** for governance and compliance

## Support

For issues or questions:
- [Azure Static Web Apps Documentation](https://docs.microsoft.com/azure/static-web-apps/)
- [Terraform AzureRM Provider Documentation](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- Open an issue in the GitHub repository

## Clean Up

To remove all Azure resources created by Terraform:

```bash
terraform destroy
```

Type `yes` to confirm.

**⚠️ Warning:** This permanently deletes all resources and cannot be undone.
