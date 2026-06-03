# Images Directory

Place your blog post images here.

## Naming Convention

Use descriptive, SEO-friendly filenames:
- ✅ `azure-migration-steps.jpg`
- ✅ `cost-optimization-chart.png`
- ❌ `IMG_1234.jpg`
- ❌ `screenshot.png`

## Image Guidelines

### Optimal Specifications
- **Format:** WebP (preferred), JPG, or PNG
- **Size:** 1200x630px for featured images (Open Graph)
- **File size:** < 200 KB (optimize for web)
- **Aspect ratio:** 1.91:1 for featured images

### Featured Images
Located at: `public/images/`

Featured images appear in:
- Social media shares (Open Graph)
- Blog post headers
- Blog listing cards

### Inline Images
Reference in markdown:
```markdown
![Alt text](/images/your-image.jpg)
```

### Image Optimization Tools

**Online:**
- [TinyPNG](https://tinypng.com/) - Compress PNG/JPG
- [Squoosh](https://squoosh.app/) - Advanced image optimization
- [CloudConvert](https://cloudconvert.com/) - Format conversion

**CLI Tools:**
```bash
# Install imagemagick
winget install ImageMagick.ImageMagick

# Resize image
magick input.jpg -resize 1200x630 -quality 85 output.jpg

# Convert to WebP
magick input.jpg -quality 85 output.webp
```

## Stock Photos (Free)

Need images for your posts?

- [Unsplash](https://unsplash.com/) - High-quality free photos
- [Pexels](https://pexels.com/) - Free stock photos
- [Pixabay](https://pixabay.com/) - Free images and videos

**Search terms:**
- "cloud computing"
- "data center"
- "technology"
- "server"
- "migration"

## Current Images

Place your images here. The following are referenced in sample posts:

- `azure-migration-steps.jpg` - Used in "5 Essential Steps" post
- `cost-optimization.jpg` - Used in "Cost Optimization" post
- `azure-security.jpg` - Used in "Securing Landing Zone" post
- `og-default.jpg` - Default Open Graph image (1200x630px)
- `logo.png` - Site logo for structured data

## Adding Images to Posts

1. **Save image** to `public/images/`
2. **Reference in frontmatter:**
   ```yaml
   ---
   title: "Your Post"
   image: "/images/your-image.jpg"
   ---
   ```
3. **Or inline in markdown:**
   ```markdown
   ![Diagram showing migration flow](/images/migration-diagram.png)
   ```

## Accessibility

Always include descriptive alt text:
```markdown
![Azure Portal dashboard showing cost optimization recommendations](/images/cost-dashboard.jpg)
```

Good alt text:
- ✅ Describes what's in the image
- ✅ Provides context
- ✅ Helps screen readers
- ✅ Improves SEO

## Image Credits

If using stock photos, consider:
- Adding photo credit in caption
- Including photographer name
- Linking to original source

Example:
```markdown
![Cloud data center](images/datacenter.jpg)
*Photo by [Photographer Name](https://unsplash.com/photographer) on Unsplash*
```

## To Do

Create and add these images:
- [ ] `og-default.jpg` (1200x630px) - Default social share image
- [ ] `logo.png` (512x512px) - Site logo
- [ ] Replace sample post images with actual images
- [ ] Add favicon.ico (optional, we have favicon.svg)

---

**Tip:** Run images through optimization before uploading to keep site fast!
