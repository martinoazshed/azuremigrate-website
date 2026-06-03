# 🚀 Quick Start Guide

Get your Azure Migrate website live in under 30 minutes!

## Prerequisites Check

Before starting, ensure you have:

```powershell
# Check Node.js (need v18+)
node --version

# Check npm
npm --version

# Check Git
git --version

# Check Azure CLI
az --version

# Check Terraform
terraform --version
```

If any are missing, see [DEPLOYMENT.md](DEPLOYMENT.md#prerequisites) for installation instructions.

## 5-Step Quick Deploy

### Step 1: GitHub Setup (5 min)

```bash
# Navigate to project
cd C:\Websites\AzureMigrate

# Initialize Git
git init
git add .
git commit -m "Initial commit"

# Create GitHub repo at: https://github.com/new
# Then push:
git remote add origin https://github.com/YOUR_USERNAME/azuremigrate-website.git
git branch -M main
git push -u origin main
```

### Step 2: Install Dependencies (2 min)

```bash
# Install Node.js packages
npm install

# Test locally (optional but recommended)
npm run dev
# Visit http://localhost:4321
# Press Ctrl+C to stop
```

### Step 3: Deploy Azure Infrastructure (10 min)

```bash
# Login to Azure
az login

# Configure Terraform
cd terraform
cp terraform.tfvars.example terraform.tfvars

# Edit terraform.tfvars - update these values:
# - github_repo_url: Your GitHub repo URL
# - custom_domain: azuremigrate.com (or leave as is)
```

**Edit terraform.tfvars** in any text editor, then:

```bash
# Deploy infrastructure
terraform init
terraform apply
# Type 'yes' when prompted

# Save the API key
terraform output -raw api_key
# Copy this key for next step
```

### Step 4: Configure GitHub Actions (3 min)

1. Go to your GitHub repository
2. **Settings** → **Secrets and variables** → **Actions**
3. Click **New repository secret**
4. Name: `AZURE_STATIC_WEB_APPS_API_TOKEN`
5. Value: Paste the API key from Step 3
6. Click **Add secret**

### Step 5: Deploy! (5 min)

```bash
# Return to project root
cd ..

# Trigger deployment
git add .
git commit -m "Configure deployment" --allow-empty
git push origin main
```

**Monitor deployment:**
1. Go to GitHub → **Actions** tab
2. Watch workflow run (takes ~2-3 minutes)
3. Wait for green ✅ checkmark

**Get your live URL:**
```bash
cd terraform
terraform output static_web_app_url
```

**🎉 Your site is live!** Visit the URL to see it.

## What You Just Created

✅ **Full-featured blog** with 3 sample posts  
✅ **Automatic deployments** via GitHub Actions  
✅ **Free hosting** on Azure (Free tier)  
✅ **SEO optimized** with sitemap, meta tags, structured data  
✅ **Analytics ready** (just add Clarity Project ID)  
✅ **Mobile responsive** design  
✅ **Fast performance** (Astro-powered)  

## Next Steps

### Immediate (5 min)

**1. Update Clarity Analytics:**
- Sign up at https://clarity.microsoft.com
- Create project for your site
- Copy Project ID
- Edit `src/layouts/BaseLayout.astro`
- Replace `YOUR_CLARITY_PROJECT_ID` with your ID
- Commit and push

### Soon (1 hour)

**2. Configure Custom Domain:**
- Follow [DEPLOYMENT.md - Custom Domain section](DEPLOYMENT.md#custom-domain-configuration)
- Add DNS records at your domain registrar
- Verify in Azure Portal
- Wait for SSL certificate (15-60 min)

**3. Customize Content:**
- Edit `src/pages/index.astro` (homepage)
- Update author name in `src/content/config.ts`
- Replace sample blog posts
- Add your own content

### Later (ongoing)

**4. Write Blog Posts:**
```bash
# Create new post
# File: src/content/posts/my-first-post.md
---
title: "My First Azure Migration Post"
description: "Sharing my experience migrating to Azure"
pubDate: 2026-06-15
category: "Migration"
tags: ["azure", "migration"]
author: "Your Name"
---

Your content here...
```

**5. Monitor & Optimize:**
- Check analytics in Clarity
- Monitor costs in Azure Portal
- Run Lighthouse audits
- Submit sitemap to Google Search Console

## Common Commands

```bash
# Local development
npm run dev              # Start dev server (localhost:4321)
npm run build            # Build for production
npm run preview          # Preview production build

# Deployment
git add .
git commit -m "Update content"
git push origin main     # Auto-deploys via GitHub Actions

# Infrastructure
cd terraform
terraform plan           # Preview changes
terraform apply          # Apply changes
terraform output         # Show outputs
terraform destroy        # Delete all resources (⚠️ DANGER)
```

## Troubleshooting

### "Deployment failed"
→ Check GitHub Actions logs for error details  
→ Ensure `npm run build` works locally

### "Site not loading"
→ Wait 2-3 minutes after deployment completes  
→ Clear browser cache  
→ Check Azure Portal for Static Web App status

### "Custom domain not working"
→ Verify DNS records at https://dnschecker.org  
→ Wait up to 48 hours for DNS propagation  
→ Check SSL certificate status in Azure Portal

## Getting Help

- **Detailed Guide:** See [DEPLOYMENT.md](DEPLOYMENT.md)
- **Terraform Docs:** See [terraform/README.md](terraform/README.md)
- **Contributing:** See [CONTRIBUTING.md](CONTRIBUTING.md)
- **Issues:** Open a GitHub issue

## Project Structure

```
C:\Websites\AzureMigrate\
├── src/
│   ├── content/posts/        # Blog posts (markdown)
│   ├── layouts/              # Page layouts
│   ├── pages/                # Routes (index, blog, etc.)
│   └── utils/                # Helper functions
├── terraform/                # Infrastructure as Code
├── .github/workflows/        # CI/CD automation
├── public/                   # Static assets
└── package.json              # Dependencies
```

## Cost Estimate

Your monthly costs:
- Azure Static Web Apps (Free tier): **$0**
- Custom domain SSL: **$0** (included)
- GitHub Actions: **$0** (free for public repos)
- Microsoft Clarity: **$0**

**Total: $0/month** 🎉

(Domain registration ~$12/year is separate)

## Success Metrics

After 1 week, you should have:
- ✅ 3+ blog posts published
- ✅ Custom domain configured with HTTPS
- ✅ Analytics tracking visitors
- ✅ Submitted sitemap to Google
- ✅ 90+ Lighthouse performance score

## Support

Need help? We've got you covered:
- 📖 Read the [full deployment guide](DEPLOYMENT.md)
- 💬 Open a GitHub Discussion
- 🐛 Report bugs via GitHub Issues
- 📧 Email: support@azuremigrate.com (update with your email)

---

**Ready to migrate? Let's go! 🚀**

Happy blogging! Share your Azure migration expertise with the world.
