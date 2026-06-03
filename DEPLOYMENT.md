# Complete Deployment Guide for azuremigrate.com

This guide walks you through deploying the Azure Migrate website from scratch.

## Table of Contents

1. [Prerequisites](#prerequisites)
2. [Initial Setup](#initial-setup)
3. [Infrastructure Deployment](#infrastructure-deployment)
4. [GitHub Configuration](#github-configuration)
5. [First Deployment](#first-deployment)
6. [Custom Domain Configuration](#custom-domain-configuration)
7. [Analytics Setup](#analytics-setup)
8. [Verification](#verification)
9. [Ongoing Maintenance](#ongoing-maintenance)

## Prerequisites

Before you begin, ensure you have:

- ✅ Azure subscription with Contributor access
- ✅ Domain name (azuremigrate.com) with DNS access
- ✅ GitHub account
- ✅ Local development tools installed:
  - Git
  - Node.js 18+
  - Azure CLI
  - Terraform

### Install Required Tools

**Windows:**
```powershell
# Install Node.js via winget
winget install OpenJS.NodeJS.LTS

# Install Azure CLI
winget install Microsoft.AzureCLI

# Install Terraform
winget install Hashicorp.Terraform

# Install Git
winget install Git.Git
```

**Verify installations:**
```bash
node --version   # Should be v18+
npm --version
az --version
terraform --version
git --version
```

## Initial Setup

### Step 1: Create GitHub Repository

1. Go to https://github.com/new
2. Repository name: `azuremigrate-website` (or your preference)
3. Choose **Public** (for free GitHub Actions) or **Private**
4. Do **NOT** initialize with README, .gitignore, or license
5. Click **Create repository**

### Step 2: Initialize Local Repository

```bash
# Navigate to your project directory
cd C:\Websites\AzureMigrate

# Initialize Git
git init

# Add all files
git add .

# Commit
git commit -m "Initial commit: Azure Migrate website"

# Add remote (replace USERNAME with your GitHub username)
git remote add origin https://github.com/USERNAME/azuremigrate-website.git

# Push to GitHub
git branch -M main
git push -u origin main
```

### Step 3: Install Dependencies

```bash
# Install Node.js dependencies
npm install
```

### Step 4: Test Locally

```bash
# Start development server
npm run dev
```

Visit http://localhost:4321 to see your site. Press `Ctrl+C` to stop.

## Infrastructure Deployment

### Step 1: Authenticate with Azure

```bash
# Login to Azure
az login

# List subscriptions
az account list --output table

# Set active subscription (if you have multiple)
az account set --subscription "YOUR_SUBSCRIPTION_ID"

# Verify
az account show
```

### Step 2: Configure Terraform Variables

```bash
cd terraform

# Copy example variables
cp terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars` with your values:

```hcl
resource_group_name  = "azuremigrate-rg"
location             = "East US"
static_web_app_name  = "azuremigrate-web"
sku_tier             = "Free"
github_repo_url      = "https://github.com/YOUR_USERNAME/azuremigrate-website"
github_branch        = "main"
app_location         = "/"
output_location      = "dist"
custom_domain        = "azuremigrate.com"

tags = {
  Environment = "Production"
  Project     = "AzureMigrate"
  ManagedBy   = "Terraform"
}
```

### Step 3: Deploy Infrastructure

```bash
# Initialize Terraform
terraform init

# Validate configuration
terraform validate

# Review planned changes
terraform plan

# Apply (create resources)
terraform apply
```

Type `yes` when prompted.

**Expected output:**
```
Apply complete! Resources: 2 added, 0 changed, 0 destroyed.

Outputs:

deployment_instructions = <<EOT

====================================================================
Azure Static Web App Created Successfully!
====================================================================
...
```

### Step 4: Save the API Key

```bash
# Get API key for GitHub Actions
terraform output -raw api_key
```

**Copy this key** - you'll need it in the next section.

## GitHub Configuration

### Add API Token to GitHub Secrets

1. Go to your GitHub repository
2. Click **Settings**
3. Navigate to **Secrets and variables** → **Actions**
4. Click **New repository secret**
5. Name: `AZURE_STATIC_WEB_APPS_API_TOKEN`
6. Value: Paste the API key from previous step
7. Click **Add secret**

![GitHub Secrets Configuration](https://docs.microsoft.com/en-us/azure/static-web-apps/media/getting-started/github-secrets.png)

## First Deployment

### Trigger Deployment

```bash
# Return to project root
cd ..

# Make a small change to trigger deployment
echo "# Azure Migrate Website" >> DEPLOYMENT.md

# Commit and push
git add .
git commit -m "Trigger initial deployment"
git push origin main
```

### Monitor Deployment

1. Go to your GitHub repository
2. Click **Actions** tab
3. Watch the workflow run
4. Wait for ✅ green checkmark (~2-3 minutes)

### View Deployed Site

```bash
# Get the URL
cd terraform
terraform output static_web_app_url
```

Visit the URL (e.g., `https://nice-grass-123abc.azurestaticapps.net`)

You should see your website live! 🎉

## Custom Domain Configuration

### Step 1: Add Custom Domain in Azure

1. Go to [Azure Portal](https://portal.azure.com)
2. Search for your Static Web App: `azuremigrate-web`
3. Click on the resource
4. In the left menu, select **Custom domains**
5. Click **+ Add**
6. Enter: `azuremigrate.com`
7. Click **Next**
8. Note the **CNAME** or **TXT** record details

### Step 2: Configure DNS Records

Log in to your domain registrar (GoDaddy, Namecheap, Cloudflare, etc.)

**For apex domain (azuremigrate.com):**

Option A - ALIAS/ANAME Record (preferred):
```
Type:  ALIAS or ANAME
Name:  @
Value: <your-app>.azurestaticapps.net
TTL:   3600
```

Option B - TXT Validation + CNAME:
```
Type:  TXT
Name:  @
Value: <validation-code-from-azure>
TTL:   3600
```

**For www subdomain:**
```
Type:  CNAME
Name:  www
Value: <your-app>.azurestaticapps.net
TTL:   3600
```

### Step 3: Verify Domain

1. Wait 5-15 minutes for DNS propagation
2. Return to Azure Portal → Custom domains
3. Click **Validate**
4. Once validated, SSL certificate provisioning begins automatically

**SSL provisioning takes 15-60 minutes**

### Step 4: Set Up Redirect (Optional)

Choose your canonical domain:

**Option 1: Redirect www → non-www**
- In Azure Static Web Apps, set up routing rules (see `staticwebapp.config.json`)

**Option 2: Redirect non-www → www**
- Configure in your DNS provider or add routing rules

### Step 5: Verify HTTPS

After SSL certificate is provisioned:

```bash
# Test your domains
curl -I https://azuremigrate.com
curl -I https://www.azuremigrate.com
```

Both should return `HTTP/2 200` or `HTTP/1.1 200`

## Analytics Setup

### Microsoft Clarity (Free)

1. Go to https://clarity.microsoft.com
2. Sign in with Microsoft account
3. Click **Add new project**
4. Project name: `Azure Migrate`
5. Website URL: `https://azuremigrate.com`
6. Click **Create**
7. Copy the **Project ID** (looks like: `a1b2c3d4e5`)

### Update Site Configuration

Edit `src/layouts/BaseLayout.astro`:

Find this line:
```javascript
y=l.getElementsByTagName(r)[0];y.parentNode.insertBefore(t,y);
})(window, document, "clarity", "script", "YOUR_CLARITY_PROJECT_ID");
```

Replace `YOUR_CLARITY_PROJECT_ID` with your actual Project ID:
```javascript
})(window, document, "clarity", "script", "a1b2c3d4e5");
```

### Deploy Update

```bash
git add src/layouts/BaseLayout.astro
git commit -m "Add Clarity Project ID"
git push origin main
```

### Verify Analytics

1. Visit your site: https://azuremigrate.com
2. Navigate a few pages
3. Return to Clarity dashboard
4. Check **Live** tab to see active sessions

## Verification

### Complete Verification Checklist

- [ ] **Website loads** at default Azure URL
- [ ] **Custom domain** loads via HTTPS (azuremigrate.com)
- [ ] **www subdomain** loads via HTTPS (www.azuremigrate.com)
- [ ] **Homepage** displays correctly
- [ ] **Blog listing** shows all posts (/blog)
- [ ] **Individual posts** load and display properly
- [ ] **RSS feed** is accessible (/rss.xml)
- [ ] **Sitemap** is accessible (/sitemap-index.xml)
- [ ] **Robots.txt** is accessible (/robots.txt)
- [ ] **Analytics** tracking in Clarity dashboard
- [ ] **Mobile responsive** - test on phone/tablet
- [ ] **Performance** - run Lighthouse audit (target 90+)

### Run Lighthouse Audit

1. Open your site in Chrome
2. Press F12 (Developer Tools)
3. Click **Lighthouse** tab
4. Select **Performance**, **SEO**, **Accessibility**
5. Click **Analyze page load**

**Target scores:**
- Performance: 90+
- SEO: 95+
- Accessibility: 90+
- Best Practices: 90+

## Ongoing Maintenance

### Adding New Blog Posts

1. Create new file: `src/content/posts/your-post-slug.md`
2. Add frontmatter and content
3. Commit and push:

```bash
git add src/content/posts/your-post-slug.md
git commit -m "Add new post: Your Post Title"
git push origin main
```

Deployment happens automatically within 2-3 minutes.

### Updating Content

1. Edit any file
2. Commit and push
3. GitHub Actions deploys automatically

### Monitoring Costs

```bash
# Check Azure costs
az consumption usage list --output table

# Or visit Azure Portal → Cost Management
```

Remember: Free tier includes 100 GB bandwidth/month (plenty for most sites).

### Backing Up

Your content is already backed up in:
- ✅ GitHub repository
- ✅ Azure Static Web Apps (automatic)

For additional backup:
```bash
# Clone to another location
git clone https://github.com/USERNAME/azuremigrate-website.git backup-folder
```

### Updating Dependencies

```bash
# Check for updates
npm outdated

# Update Astro and dependencies
npm update

# Test locally
npm run build
npm run preview

# Deploy
git add package*.json
git commit -m "Update dependencies"
git push origin main
```

### SEO Improvements

**Submit to Google:**
1. Go to https://search.google.com/search-console
2. Add property: `https://azuremigrate.com`
3. Verify ownership (DNS TXT record or HTML file)
4. Submit sitemap: `https://azuremigrate.com/sitemap-index.xml`

**Submit to Bing:**
1. Go to https://www.bing.com/webmasters
2. Add site
3. Verify and submit sitemap

### Performance Monitoring

**Azure Monitor:**
- View in Azure Portal → Static Web App → Monitoring
- Track requests, errors, performance

**Microsoft Clarity:**
- View user sessions
- Analyze heatmaps
- Identify issues

## Troubleshooting

### Deployment Fails

**Check GitHub Actions logs:**
1. GitHub repository → Actions
2. Click on failed workflow
3. Review error messages

**Common fixes:**
```bash
# Rebuild locally to catch errors
npm run build

# Clear node_modules and reinstall
rm -rf node_modules package-lock.json
npm install
```

### Site Not Loading on Custom Domain

1. Verify DNS records: https://dnschecker.org
2. Check SSL certificate status in Azure Portal
3. Wait up to 48 hours for DNS propagation
4. Clear browser cache

### Analytics Not Working

1. Verify Project ID in BaseLayout.astro
2. Check browser console for errors
3. Disable ad blockers
4. Wait 30 minutes for data to appear

## Cost Tracking

**Monthly costs (typical):**
```
Azure Static Web Apps (Free): $0
Domain renewal:               $12/year
GitHub (public repo):         $0
Microsoft Clarity:            $0
---------------------------------
Total:                        $0/month (+ domain)
```

**If you exceed 100 GB bandwidth:**
- Upgrade to Standard: $9/month
- Overage: $0.20/GB

## Support Resources

- **Azure Static Web Apps Docs:** https://docs.microsoft.com/azure/static-web-apps/
- **Astro Docs:** https://docs.astro.build
- **Terraform Azure Provider:** https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs
- **GitHub Actions:** https://docs.github.com/actions

## Next Steps

Now that your site is live:

1. ✍️ **Write more content** - Add blog posts regularly
2. 📊 **Monitor analytics** - Understand your audience
3. 🎨 **Customize design** - Make it uniquely yours
4. 🔍 **Optimize SEO** - Submit to search engines
5. 📱 **Share** - Promote on social media
6. 🤝 **Engage** - Respond to comments and feedback

---

**Congratulations! Your Azure migration blog is now live! 🚀**

For questions or issues, refer to the project README or open a GitHub issue.
