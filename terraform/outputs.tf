output "static_web_app_id" {
  description = "ID of the Static Web App"
  value       = azurerm_static_web_app.main.id
}

output "static_web_app_url" {
  description = "Default URL of the Static Web App"
  value       = azurerm_static_web_app.main.default_host_name
}

output "api_key" {
  description = "API key for GitHub Actions deployment (sensitive)"
  value       = azurerm_static_web_app.main.api_key
  sensitive   = true
}

output "resource_group_name" {
  description = "Name of the resource group"
  value       = azurerm_resource_group.main.name
}

output "deployment_instructions" {
  description = "Next steps for deployment"
  value       = <<-EOT
    
    ====================================================================
    Azure Static Web App Created Successfully!
    ====================================================================
    
    Default URL: https://${azurerm_static_web_app.main.default_host_name}
    
    NEXT STEPS:
    
    1. Get the API Key for GitHub Actions:
       terraform output -raw api_key
    
    2. Add API key to GitHub Secrets:
       - Go to your GitHub repository
       - Settings → Secrets and variables → Actions
       - Create new secret: AZURE_STATIC_WEB_APPS_API_TOKEN
       - Paste the API key from step 1
    
    3. Push your code to trigger deployment:
       git add .
       git commit -m "Initial deployment"
       git push origin main
    
    4. Configure custom domain (after deployment succeeds):
       - Go to Azure Portal → Static Web App → Custom domains
       - Add domains: azuremigrate.com and www.azuremigrate.com
       - Update DNS records as instructed
       - SSL certificates will be provisioned automatically
    
    5. Update Clarity Project ID:
       - Sign up at https://clarity.microsoft.com
       - Create new project
       - Copy Project ID
       - Update src/layouts/BaseLayout.astro (line with YOUR_CLARITY_PROJECT_ID)
    
    ====================================================================
    
  EOT
}
