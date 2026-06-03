# GitHub Actions Workflows

This directory contains CI/CD workflows for automated deployment.

## azure-static-web-apps.yml

Automatically builds and deploys the Astro website to Azure Static Web Apps.

### Triggers

- **Push to main branch**: Deploys to production
- **Pull requests**: Creates preview environments
- **PR closed**: Removes preview environment

### Features

✅ Automatic dependency caching for faster builds  
✅ Preview environments for every PR  
✅ Automatic SSL certificate management  
✅ Zero-downtime deployments  
✅ Automatic rollback on failure  

### Required Secrets

Configure in GitHub: **Settings** → **Secrets and variables** → **Actions**

| Secret Name | Description | How to Get |
|-------------|-------------|------------|
| `AZURE_STATIC_WEB_APPS_API_TOKEN` | Deployment token for Azure | `terraform output -raw api_key` |

### Workflow Steps

1. **Checkout code** - Retrieves repository content
2. **Setup Node.js** - Installs Node.js 18 with dependency caching
3. **Install dependencies** - Runs `npm ci` for reproducible builds
4. **Build site** - Runs `npm run build` to generate static files
5. **Deploy** - Uploads to Azure Static Web Apps

### Preview Environments

Every pull request automatically gets a preview URL:

```
https://<app-name>-<pr-number>.azurestaticapps.net
```

The preview URL is posted as a comment on the PR.

### Build Times

- Initial build: ~2-3 minutes
- Cached builds: ~1-2 minutes

### Troubleshooting

#### Build fails with "Missing API token"

**Solution:** Add `AZURE_STATIC_WEB_APPS_API_TOKEN` to repository secrets.

```bash
# Get the token
cd terraform
terraform output -raw api_key
```

#### Build succeeds but site shows errors

**Solution:** Check the Astro build locally:

```bash
npm run build
npm run preview
```

#### Deployment times out

**Solution:** Check Azure Static Web App status in Azure Portal. Redeploy if needed:

```bash
git commit --allow-empty -m "Trigger deployment"
git push origin main
```

### Manual Deployment

To manually trigger deployment:

1. Go to **Actions** tab in GitHub
2. Select **Azure Static Web Apps CI/CD** workflow
3. Click **Run workflow**
4. Select branch and click **Run workflow**

### Customization

#### Change Node.js Version

Edit `.github/workflows/azure-static-web-apps.yml`:

```yaml
- name: Setup Node.js
  uses: actions/setup-node@v3
  with:
    node-version: '20'  # Change to desired version
```

#### Add Environment Variables

Add to the build step:

```yaml
- name: Build Astro site
  run: npm run build
  env:
    NODE_ENV: production
    PUBLIC_API_URL: ${{ secrets.API_URL }}
```

#### Run Tests Before Deploy

Add before the deploy step:

```yaml
- name: Run tests
  run: npm test

- name: Run linting
  run: npm run lint
```

### Cost

GitHub Actions is free for public repositories:
- 2,000 minutes/month for free
- Unlimited for public repos

For private repositories:
- Free tier: 2,000 minutes/month
- After: $0.008 per minute

Most sites use < 100 minutes/month.

## Additional Workflows (Optional)

You can add more workflows for:

### Lighthouse CI (Performance Testing)

```yaml
name: Lighthouse CI
on: [pull_request]
jobs:
  lighthouse:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: treosh/lighthouse-ci-action@v9
        with:
          urls: |
            https://azuremigrate.com
          uploadArtifacts: true
```

### Link Checker

```yaml
name: Check Links
on:
  schedule:
    - cron: '0 0 * * 0'  # Weekly
jobs:
  linkChecker:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: lycheeverse/lychee-action@v1
        with:
          args: --verbose --no-progress './**/*.md' './**/*.html'
```

## Monitoring

View deployment history:
1. Go to **Actions** tab in GitHub repository
2. View workflow runs and logs
3. Check deployment status in Azure Portal

## Support

For workflow issues:
- [GitHub Actions Documentation](https://docs.github.com/actions)
- [Azure Static Web Apps Deploy Action](https://github.com/Azure/static-web-apps-deploy)
