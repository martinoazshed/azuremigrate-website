variable "resource_group_name" {
  description = "Name of the Azure resource group"
  type        = string
  default     = "azuremigrate-rg"
}

variable "location" {
  description = "Azure region for resources"
  type        = string
  default     = "East US"
}

variable "static_web_app_name" {
  description = "Name of the Azure Static Web App"
  type        = string
  default     = "azuremigrate-web"
}

variable "sku_tier" {
  description = "SKU tier for Static Web App (Free or Standard)"
  type        = string
  default     = "Free"
  
  validation {
    condition     = contains(["Free", "Standard"], var.sku_tier)
    error_message = "SKU tier must be either 'Free' or 'Standard'."
  }
}

variable "github_repo_url" {
  description = "GitHub repository URL (e.g., https://github.com/username/repo)"
  type        = string
}

variable "github_branch" {
  description = "GitHub branch for deployments"
  type        = string
  default     = "main"
}

variable "app_location" {
  description = "Location of application code in repository"
  type        = string
  default     = "/"
}

variable "output_location" {
  description = "Location of build output (dist folder)"
  type        = string
  default     = "dist"
}

variable "custom_domain" {
  description = "Custom domain name (e.g., azuremigrate.com)"
  type        = string
  default     = ""
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default = {
    Environment = "Production"
    Project     = "AzureMigrate"
    ManagedBy   = "Terraform"
  }
}
