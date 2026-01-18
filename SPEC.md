# Photo Gallery - Project Specification

## Overview
A static photo and video gallery hosted on AWS S3, designed for simplicity and extensibility.

## MVP Requirements

### Core Features
- Display photos and videos in a responsive grid layout
- Support common image formats (JPEG, PNG, WebP)
- Support common video formats (MP4, WebM)
- Lazy loading for performance
- Lightbox/modal view for full-size media
- Basic navigation (next/previous in lightbox)
- Mobile-responsive design

### Technical Architecture
- **Hosting**: S3 bucket with static website hosting enabled
- **Frontend**: Astro (static site generator)
- **Build Output**: Static HTML/CSS/JS files
- **Media Storage**: Source photos/videos in project, optimized versions in build output
- **Data Source**: File system (Astro scans media directory at build time)

### File Structure
```
/
├── src/
│   ├── pages/
│   │   └── index.astro         # Main gallery page
│   ├── components/
│   │   ├── Gallery.astro       # Gallery grid component
│   │   └── Lightbox.astro      # Lightbox component
│   ├── layouts/
│   │   └── Layout.astro        # Base layout
│   └── styles/
│       └── global.css          # Global styles
├── public/
│   └── media/                  # Source media files
│       ├── photos/
│       └── videos/
├── dist/                       # Build output (deploy to S3)
├── astro.config.mjs            # Astro configuration
└── package.json
```

### Manifest Format
Astro will automatically discover media files at build time by scanning the `public/media/` directory. Metadata can be optionally stored in frontmatter or JSON files alongside images.

Example optional metadata file (`public/media/photos/image.json`):
```json
{
  "title": "Sunset at the beach",
  "date": "2026-01-16",
  "tags": ["sunset", "beach"]
}
```

## MVP Scope (What's Included)
- Single-page gallery with grid layout
- Automatic image optimization and thumbnail generation
- Click to view full-size in lightbox
- Keyboard navigation (arrow keys, ESC)
- Chronological sorting (newest first)
- Responsive images with srcset
- Basic error handling for missing media

## MVP Exclusions (Future Enhancements)
- Albums/categories
- Search and filtering
- User authentication
- Upload interface
- Image editing
- Comments or social features
- CDN integration (CloudFront)
- Automatic thumbnail generation
- EXIF data extraction
- Progressive Web App features

## Extensibility Considerations

### Phase 2 Enhancements
- **Lambda Functions**: Generate thumbnails on upload
- **DynamoDB**: Store metadata instead of JSON file
- **CloudFront**: CDN for faster global delivery
- **API Gateway**: RESTful API for dynamic operations
- **Cognito**: User authentication for private galleries

### Phase 3 Enhancements
- **Albums**: Organize photos into collections
- **Tags**: Categorize and filter media
- **Upload UI**: Browser-based upload with S3 presigned URLs
- **Sharing**: Generate shareable links for specific photos

### Design Principles
- Keep HTML/CSS/JS separate and modular
- Use data attributes for extensibility
- Design manifest format to accommodate future fields
- Write CSS with component-based structure
- Use semantic HTML for accessibility

## AWS Infrastructure

### S3 Bucket Configuration
- Static website hosting enabled
- Public read access for website files
- Bucket policy for public access
- CORS configuration for media loading

### Optional Services (Post-MVP)
- CloudFront distribution
- Route 53 for custom domain
- Certificate Manager for HTTPS
- Lambda@Edge for image optimization

## Performance Targets (MVP)
- Initial page load: < 2 seconds
- Lazy load images as user scrolls
- Thumbnail size: < 100KB each
- Responsive breakpoints: 320px, 768px, 1024px, 1440px

## Browser Support
- Chrome/Edge (last 2 versions)
- Firefox (last 2 versions)
- Safari (last 2 versions)
- Mobile browsers (iOS Safari, Chrome Mobile)

## Accessibility
- Semantic HTML structure
- Alt text for images
- Keyboard navigation support
- ARIA labels where appropriate
- Focus indicators

## Deployment Process
1. Add photos/videos to `public/media/` directory
2. Run `npm run build` to generate static site in `dist/`
3. Upload `dist/` contents to S3 bucket
4. Configure S3 bucket for static hosting
5. Set bucket policy for public read access
6. Test via S3 website endpoint

### Build Output
- Optimized images (multiple sizes, WebP format)
- Minified HTML/CSS/JS
- All static assets with cache-friendly filenames

## Success Criteria
- Gallery loads and displays all media items
- Lightbox opens and navigates correctly
- Works on mobile and desktop
- Media loads efficiently with lazy loading
- Accessible via S3 website URL
