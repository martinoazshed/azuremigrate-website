# Contributing to Azure Migrate

Thank you for your interest in contributing! This guide will help you get started.

## Ways to Contribute

- 📝 Write blog posts about Azure migration experiences
- 🐛 Report bugs or issues
- 💡 Suggest new features or improvements
- 📖 Improve documentation
- 🎨 Enhance design and UX

## Writing Blog Posts

### Content Guidelines

**Good blog post topics:**
- Real-world migration experiences
- Step-by-step tutorials
- Cost optimization strategies
- Security best practices
- Troubleshooting common issues
- Tool comparisons

**Content should be:**
- ✅ Practical and actionable
- ✅ Based on real experience
- ✅ Well-structured with headings
- ✅ Include code examples where relevant
- ✅ SEO-optimized (good title, description, keywords)

### Creating a New Post

1. Fork this repository
2. Create a new branch: `git checkout -b post/your-post-slug`
3. Create your post: `src/content/posts/your-post-slug.md`

**Post template:**

```markdown
---
title: "Your Compelling Title Here"
description: "A clear, SEO-friendly description (120-160 characters)"
pubDate: 2026-06-15
category: "Migration"  # Migration, Optimization, Security, Governance, etc.
tags: ["azure", "specific", "topics"]
author: "Your Name"
image: "/images/your-post-image.jpg"  # Optional
---

## Introduction

Brief overview of what readers will learn...

## Main Content

### Section 1

Content with code examples...

\`\`\`bash
az vm create --name myVM --resource-group myRG
\`\`\`

### Section 2

More valuable content...

## Conclusion

Summary and next steps...
```

4. Preview locally: `npm run dev`
5. Commit: `git commit -m "Add post: Your Title"`
6. Push: `git push origin post/your-post-slug`
7. Create Pull Request

### Content Review Process

Pull requests will be reviewed for:
- Technical accuracy
- Writing quality
- SEO optimization
- Code example correctness
- Proper formatting

## Code Contributions

### Development Setup

```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/azuremigrate-website.git
cd azuremigrate-website

# Install dependencies
npm install

# Start dev server
npm run dev
```

### Making Changes

1. Create a feature branch:
```bash
git checkout -b feature/your-feature-name
```

2. Make your changes
3. Test locally:
```bash
npm run build
npm run preview
```

4. Commit with clear message:
```bash
git commit -m "feat: Add new component for category filtering"
```

### Commit Message Convention

Use semantic commit messages:

- `feat:` New feature
- `fix:` Bug fix
- `docs:` Documentation changes
- `style:` Code style changes (formatting)
- `refactor:` Code refactoring
- `perf:` Performance improvements
- `test:` Adding tests
- `chore:` Maintenance tasks

### Code Style

- Use TypeScript for type safety
- Follow existing code formatting
- Use meaningful variable names
- Add comments for complex logic
- Keep components small and focused

## Reporting Issues

### Bug Reports

Include:
- Clear description of the issue
- Steps to reproduce
- Expected vs actual behavior
- Screenshots (if applicable)
- Browser/environment details

**Template:**

```markdown
**Describe the bug**
A clear description...

**To Reproduce**
1. Go to '...'
2. Click on '....'
3. Scroll down to '....'
4. See error

**Expected behavior**
What should happen...

**Screenshots**
If applicable...

**Environment:**
- OS: [e.g., Windows 11]
- Browser: [e.g., Chrome 120]
- Device: [e.g., Desktop]
```

### Feature Requests

Include:
- Problem you're trying to solve
- Proposed solution
- Alternative solutions considered
- Additional context

## Pull Request Process

1. **Update documentation** if needed
2. **Add yourself to contributors** (if first contribution)
3. **Ensure CI passes** - all checks must be green
4. **Request review** from maintainers
5. **Address feedback** promptly
6. **Squash commits** if requested
7. **Wait for merge** - maintainer will merge when ready

## Testing

### Manual Testing

Before submitting PR:
- [ ] Test locally with `npm run dev`
- [ ] Build successfully with `npm run build`
- [ ] Preview build with `npm run preview`
- [ ] Check all links work
- [ ] Verify responsive design
- [ ] Test in multiple browsers

### Automated Testing

CI/CD runs:
- Build verification
- Type checking (`astro check`)
- Deployment to preview environment

## Documentation

When changing functionality:
- Update README.md
- Update relevant documentation files
- Add inline code comments
- Update examples if needed

## Community Guidelines

### Be Respectful

- Use welcoming language
- Respect differing viewpoints
- Accept constructive criticism
- Focus on what's best for the community

### Be Collaborative

- Share knowledge openly
- Help others learn
- Give credit where due
- Mentor new contributors

### Be Professional

- No harassment or discrimination
- No spam or self-promotion
- No off-topic discussions
- Follow code of conduct

## Review Process

**Maintainers will review for:**
- Code quality and style
- Performance impact
- Security implications
- Breaking changes
- Documentation completeness

**Timeline:**
- Initial review: Within 1 week
- Follow-up: Within 3 days
- Merge: After approval + CI pass

## Recognition

Contributors will be:
- Listed in CONTRIBUTORS.md
- Credited in release notes
- Mentioned in announcements
- Given co-authorship on posts

## Questions?

- Open a GitHub Discussion
- Comment on relevant issue
- Reach out to maintainers

## License

By contributing, you agree that your contributions will be licensed under the same license as the project (MIT License).

---

**Thank you for making Azure Migrate better! 🙏**
