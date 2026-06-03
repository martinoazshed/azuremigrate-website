# Azure Migrate Website

A modern, SEO-optimized blog for sharing Azure migration hints and tips. Built with Astro and deployed to Azure Static Web Apps.

## 🚀 Tech Stack

- **Framework**: [Astro](https://astro.build) - Fast, SEO-friendly static site generator
- **Hosting**: Azure Static Web Apps (Free tier)
- **Infrastructure**: Terraform
- **CI/CD**: GitHub Actions
- **Analytics**: Microsoft Clarity
- **Content**: Markdown/MDX files

## 📁 Project Structure

```
├── public/                 # Static assets (robots.txt, favicon, images)
├── src/
│   ├── components/        # Reusable Astro components
│   ├── content/           # Blog posts and content collections
│   │   ├── config.ts      # Content schema definitions
│   │   └── posts/         # Blog post markdown files
│   ├── layouts/           # Page layouts
│   ├── pages/             # Routes and pages
│   └── styles/            # Global styles
├── terraform/             # Infrastructure as Code
├── .github/workflows/     # GitHub Actions CI/CD
├── astro.config.mjs       # Astro configuration
└── package.json           # Dependencies
```

## 🛠️ Local Development

### Prerequisites

- Node.js 18+ and npm
- Git

### Setup

1. Clone the repository:
```bash
git clone <your-repo-url>
cd AzureMigrate
```

2. Install dependencies:
```bash
npm install
```

3. Start the development server:
```bash
npm run dev
```

4. Open http://localhost:4321 in your browser

## 📝 Creating Content

### Add a New Blog Post

1. Create a new `.md` or `.mdx` file in `src/content/posts/`
2. Add frontmatter with required fields:

```markdown
---
title: "Your Post Title"
description: "A brief description for SEO"
pubDate: 2026-06-01
category: "Migration"
tags: ["azure", "migration", "best-practices"]
author: "Your Name"
image: "/images/post-image.jpg"
---

Your content here...
```

3. Save and the site will automatically rebuild

## 🏗️ Infrastructure Deployment

### Prerequisites

- Azure CLI installed and authenticated
- Terraform installed
- GitHub repository created

### Deploy Infrastructure

1. Navigate to the terraform directory:
```bash
cd terraform
```

2. Initialize Terraform:
```bash
terraform init
```

3. Create a terraform.tfvars file (see terraform/terraform.tfvars.example)

4. Plan the deployment:
```bash
terraform plan
```

5. Apply the configuration:
```bash
terraform apply
```

6. Note the `api_key` output - you'll need this for GitHub Actions

### Configure GitHub Actions

1. Add the Static Web Apps API token as a GitHub secret:
   - Go to your repository Settings > Secrets and variables > Actions
   - Create a new secret named `AZURE_STATIC_WEB_APPS_API_TOKEN`
   - Paste the API key from Terraform output

2. Push to the `main` branch to trigger deployment

## 🌐 Custom Domain Setup

After deploying, configure your custom domain:

1. In Azure Portal, navigate to your Static Web App
2. Go to Custom domains
3. Add `azuremigrate.com` and `www.azuremigrate.com`
4. Update your DNS records as instructed
5. Wait for SSL certificate provisioning (15-60 minutes)

## 📊 Analytics

Microsoft Clarity is integrated for free, privacy-friendly analytics:
- View dashboard at https://clarity.microsoft.com
- No cookie consent required
- Includes heatmaps and session recordings

## 🧪 Build & Test

```bash
# Type checking
npm run astro check

# Build for production
npm run build

# Preview production build
npm run preview
```

## 📈 Performance

Target metrics:
- Lighthouse Performance: 90+
- Lighthouse SEO: 95+
- Lighthouse Accessibility: 90+
- First Contentful Paint: < 1.5s

## 💰 Cost Estimate

- Azure Static Web Apps (Free tier): $0/month
- Custom domain SSL: $0 (included)
- GitHub Actions: $0 (free for public repos)
- Microsoft Clarity: $0
- **Total: $0/month** (up to 100GB bandwidth)

## 🤝 Contributing

1. Create a new branch
2. Make your changes
3. Submit a pull request
4. Preview environment will be automatically created

## 📄 License

MIT License - feel free to use this as a template for your own projects!

## 🆘 Support

For issues or questions, please open a GitHub issue.
