# HappyDot Mini CMS - Development Plan

## 🎯 Project Vision

A lightweight, developer-friendly CMS built on Symfony 7.4 that combines the simplicity of flat-file CMSs with the power of a full-featured content management system. Designed for small to medium websites that need more than WordPress but less complexity than enterprise CMSs like Sulu.

### Why This CMS?

**Problems with existing solutions:**
- **WordPress**: Bloated, security issues, legacy architecture, plugin hell
- **Sulu**: Too enterprise-focused, overkill for simple sites
- **Bolt**: Not actively maintained, uncertain future
- **October/Winter**: Good but Laravel-based (we want Symfony), complex theme system
- **Grav/Statamic**: Flat-file limitations for dynamic content
- **Drupal**: Extremely complex, steep learning curve

**Our solution:**
- Modern Symfony 7.4 foundation
- Simple but powerful admin interface
- Developer-friendly (not a black box)
- Lightweight and fast
- Easy to extend and customize
- Perfect for small business websites, portfolios, blogs, landing pages

---

## 📋 Core Features (MVP - Phase 1)

### 1. **User Management** ✓ (Already Implemented)
- User CRUD operations
- Role-based access control (ROLE_USER, ROLE_ADMIN, ROLE_SUPER_ADMIN)
- Authentication and authorization
- User profile management

### 2. **Page Management**
**Priority: HIGH | Estimated: 4 days**

- **Fields:**
  - Title
  - Slug (auto-generated, editable)
  - Content (WYSIWYG editor - TinyMCE)
  - Template selection (dropdown)
  - Status (draft, published, scheduled)
  - Author (relation to User)
  - Parent page (for hierarchy)
  - Sort order
  - Featured image
  - Timestamps (createdAt, updatedAt, publishedAt)
  
- **SEO Fields:**
  - Meta title
  - Meta description
  - Meta keywords
  - OG image
  - Canonical URL
  - Robots (index/noindex, follow/nofollow)

- **Admin Features:**
  - List all pages (sortable, filterable)
  - Create/Edit/Delete pages
  - Preview before publish
  - Bulk actions (publish, unpublish, delete)
  - Page tree view (hierarchical display)

### 3. **Blog/News System**
**Priority: HIGH | Estimated: 5 days**

- **Blog Post Fields:**
  - All Page fields plus:
  - Excerpt/Summary
  - Featured image with alt text
  - Categories (many-to-many)
  - Tags (many-to-many)
  - Allow comments (boolean)
  - Comments count (calculated field)

- **Category Management:**
  - Name, slug, description
  - Parent category support
  - Post count

- **Tag Management:**
  - Name, slug
  - Post count
  - Tag cloud

- **Frontend Features:**
  - Blog listing with pagination
  - Category/tag filtering
  - Search functionality
  - Related posts
  - Archive by date

### 4. **Gallery/Media Management**
**Priority: MEDIUM | Estimated: 5 days**

- **Gallery Fields:**
  - Title, slug, description
  - Status (published/draft)
  - Images (one-to-many relation)

- **Image Management:**
  - Upload multiple images (drag & drop)
  - Image title, alt text, caption
  - Automatic thumbnail generation (multiple sizes)
  - Image cropping/resizing
  - Sorting/ordering images
  - Image optimization (compress on upload)

- **Media Library:**
  - Central media repository
  - Browse and search images
  - Image picker for WYSIWYG and forms
  - Folder organization
  - File size and dimension display
  - Unused media detection

### 5. **Menu Manager**
**Priority: HIGH | Estimated: 4 days**

- **Menu Locations:**
  - Header menu
  - Footer menu
  - Sidebar menu
  - Mobile menu
  - Custom locations (extensible)

- **Menu Items:**
  - Link to Page
  - Link to Blog Category
  - External URL
  - Custom HTML
  - Nested items (unlimited depth)
  - Icon support
  - CSS class field
  - Target (_blank, _self)
  - Access control (show for logged-in users only)

- **Admin Interface:**
  - Drag & drop reordering
  - Visual tree structure
  - Quick add (pages, categories, custom links)
  - Preview menu structure

### 6. **Contact Forms**
**Priority: MEDIUM | Estimated: 2 days**

- **Form Builder:**
  - Name, email, subject, message (basic fields)
  - Custom field types:
    - Text input
    - Textarea
    - Email
    - Phone
    - Select dropdown
    - Checkbox
    - Radio buttons
    - File upload

- **Form Management:**
  - Create multiple forms
  - Form submissions storage
  - Email notifications (admin & user)
  - reCAPTCHA/Turnstile integration
  - GDPR consent checkbox
  - Success message customization
  - Redirect after submit option

- **Submission Management:**
  - View all submissions
  - Export to CSV
  - Mark as read/unread
  - Delete/archive submissions
  - Search and filter

### 7. **Settings Manager**
**Priority: HIGH | Estimated: 2 days**

- **General Settings:**
  - Site name
  - Site tagline
  - Admin email
  - Timezone
  - Date/time format
  - Items per page

- **SEO Settings:**
  - Default meta description
  - Google Analytics ID
  - Google Search Console verification
  - Facebook Pixel
  - Custom head scripts
  - Custom footer scripts

- **Email Settings:**
  - SMTP configuration
  - From name and email
  - Email templates

- **Social Media:**
  - Facebook URL
  - Twitter/X URL
  - Instagram URL
  - LinkedIn URL
  - YouTube URL

- **Maintenance Mode:**
  - Enable/disable maintenance
  - Maintenance message
  - Allowed IP addresses

### 8. **Multi-language Support**
**Priority: MEDIUM | Estimated: 3 days**

- **Content Translation:**
  - Translate pages, blog posts, menus
  - Language switcher
  - Locale-aware routing (/en/about, /hr/o-nama)
  - Fallback language

- **Admin Interface:**
  - Translate content fields inline
  - Translation progress indicator
  - Copy from default language

- **Supported Initially:**
  - English (en)
  - Croatian (hr)
  - Extensible for more languages

### 9. **Theme System**
**Priority: HIGH | Estimated: 3 days**

- **Theme Structure:**
  ```
  templates/themes/
  ├── default/
  │   ├── theme.yaml (metadata)
  │   ├── base.html.twig
  │   ├── layouts/
  │   ├── pages/
  │   ├── blog/
  │   ├── components/
  │   └── partials/
  └── custom-theme/
  ```

- **Theme Configuration:**
  - Theme selection in admin
  - Theme-specific settings
  - Override templates per page
  - Asset management (CSS/JS)

- **Components:**
  - Reusable Twig components
  - Hero sections
  - Call-to-action blocks
  - Image galleries
  - Testimonials
  - FAQ sections

### 10. **Dashboard & Analytics**
**Priority: MEDIUM | Estimated: 2 days**

- **Admin Dashboard:**
  - Quick stats (pages, posts, users, forms)
  - Recent activity feed
  - Quick actions (create page, post, user)
  - System info (Symfony version, PHP version, cache status)

- **Basic Analytics:**
  - Most viewed pages
  - Recent form submissions
  - User activity log

---

## 🏗️ Technical Architecture

### Stack
- **Backend:** Symfony 7.4 (PHP 8.4)
- **Database:** MySQL 8.0 / MariaDB (PostgreSQL support optional)
- **Frontend:** Twig templating engine
- **CSS:** Bootstrap 5 + Custom CSS
- **JS:** Vanilla JavaScript (ES6+)
- **Asset Management:** Symfony AssetMapper
- **Image Processing:** Intervention Image or Glide
- **WYSIWYG:** Trix([free](https://github.com/basecamp/trix)), editor.js (free), TinyMCE 7
- **File Upload:** VichUploaderBundle
- **Menu Builder:** KnpMenuBundle
- **Pagination:** KnpPaginatorBundle
- **Slugs:** cocur/slugify
- **Email:** Symfony Mailer with SMTP

### Design Patterns

1. **Repository Pattern:**
   ```php
   src/Repository/
   ├── PageRepository.php
   ├── BlogRepository.php
   └── GalleryRepository.php
   ```

2. **Service Layer:**
   ```php
   src/Service/
   ├── PageManager.php
   ├── ImageUploader.php
   ├── SlugGenerator.php
   ├── SettingsManager.php
   └── MenuBuilder.php
   ```

3. **Trait-based Entity Features:**
   ```php
   src/Entity/Traits/
   ├── TimestampableTrait.php
   ├── SluggableTrait.php
   ├── SEOTrait.php
   └── PublishableTrait.php
   ```

4. **Event Subscribers:**
   ```php
   src/EventSubscriber/
   ├── SlugSubscriber.php (auto-generate slugs)
   ├── ImageProcessingSubscriber.php (optimize images)
   └── CacheInvalidationSubscriber.php
   ```

5. **Security Voters:**
   ```php
   src/Security/Voter/
   ├── PageVoter.php
   ├── BlogVoter.php
   └── SettingsVoter.php
   ```

### Database Schema (Core Tables)

```sql
- users (id, email, username, password, roles, active, ...)
- pages (id, title, slug, content, template, status, parent_id, sort_order, ...)
- page_translations (id, page_id, locale, title, content, ...)
- blog_posts (id, title, slug, content, excerpt, featured_image, ...)
- blog_categories (id, name, slug, parent_id, ...)
- blog_tags (id, name, slug, ...)
- post_category (post_id, category_id)
- post_tag (post_id, tag_id)
- galleries (id, title, slug, description, ...)
- gallery_images (id, gallery_id, filename, title, alt, caption, sort_order, ...)
- menus (id, name, location, ...)
- menu_items (id, menu_id, parent_id, title, url, type, sort_order, ...)
- contact_forms (id, name, slug, fields, ...)
- contact_submissions (id, form_id, data, ip, created_at, ...)
- settings (id, key, value, type, group, ...)
```

---

## 📅 Implementation Roadmap

### Phase 1: Core Content (Weeks 1-3)
- [x] User management (already done)
- [ ] Page CRUD with SEO
- [ ] Basic admin layout improvements
- [ ] Settings manager
- [ ] Database migrations

**Deliverable:** Functional page management system

### Phase 2: Blog System (Weeks 4-5)
- [ ] Blog post CRUD
- [ ] Categories and tags
- [ ] Blog listing and single post views
- [ ] Search functionality
- [ ] RSS feed

**Deliverable:** Complete blog system

### Phase 3: Media & Gallery (Week 6)
- [ ] Image upload and processing
- [ ] Gallery management
- [ ] Media library browser
- [ ] Image picker integration

**Deliverable:** Working media management

### Phase 4: Navigation & Forms (Week 7)
- [ ] Menu manager
- [ ] Contact form builder
- [ ] Form submission handling
- [ ] Email notifications

**Deliverable:** Menu and contact forms working

### Phase 5: Multi-language (Week 8)
- [ ] Translation infrastructure
- [ ] Admin translation interface
- [ ] Language switcher
- [ ] Translated routing

**Deliverable:** Multi-language support

### Phase 6: Theme System (Week 9)
- [ ] Theme structure
- [ ] Theme switcher
- [ ] Default theme components
- [ ] Documentation for theme developers

**Deliverable:** Themeable CMS

### Phase 7: Polish & Testing (Week 10)
- [ ] Unit and functional tests
- [ ] Performance optimization
- [ ] Security audit
- [ ] Documentation
- [ ] Demo content/fixtures

**Deliverable:** Production-ready v1.0

---

## 🚀 Future Extensions (Post-MVP)

### Phase 2.0 (3-6 months)

#### **Advanced Content Features**
- **Content Blocks/Page Builder**
  - Modular content sections
  - Drag & drop layout builder
  - Pre-built block types (hero, features, pricing, testimonials)
  - Custom block creation
  - Layout templates
  
- **Revision History**
  - Track all content changes
  - Compare versions
  - Restore previous versions
  - Author attribution

- **Content Scheduling**
  - Schedule publish/unpublish dates
  - Recurring content
  - Expiration dates

- **Advanced Search**
  - Full-text search across all content
  - Search filters and facets
  - Search analytics
  - Integration with Elasticsearch/Meilisearch

#### **E-commerce Lite**
- **Product Management**
  - Simple product catalog
  - Product variations
  - Inventory tracking
  - Image galleries per product

- **Shopping Cart**
  - Add to cart
  - Cart management
  - Guest checkout

- **Payment Integration**
  - Stripe integration
  - PayPal integration
  - Order management
  - Invoice generation

- **Shipping**
  - Shipping zones
  - Shipping methods
  - Flat rate/calculated shipping

*Note: For full e-commerce, recommend Sylius integration*

#### **Marketing Features**
- **Newsletter Management**
  - Subscriber lists
  - Email campaigns
  - Integration with Mailchimp/SendGrid
  - Subscription forms

- **SEO Enhancements**
  - XML sitemap generation
  - Automatic Schema.org markup
  - Breadcrumbs
  - 301 redirects manager
  - SEO audit tools

- **Social Media Integration**
  - Auto-post to social media
  - Social sharing buttons
  - Social media feeds

#### **User Features**
- **Frontend User Registration**
  - Public registration
  - Email verification
  - Password reset
  - User profiles

- **User-Generated Content**
  - Comments system (moderation)
  - User reviews/ratings
  - Forum/Discussion boards (optional)

- **Membership/Subscription**
  - Member-only content
  - Subscription tiers
  - Paywall integration

#### **Developer Features**
- **API (REST/GraphQL)**
  - RESTful API for all resources
  - API authentication (JWT)
  - GraphQL endpoint (optional)
  - API documentation (OpenAPI/Swagger)
  - Headless CMS mode

- **Webhooks**
  - Event-based webhooks
  - Integration with external services
  - Webhook management UI

- **Custom Field Types**
  - Field type plugin system
  - Repeater fields
  - Flexible content fields
  - Relationship fields

- **CLI Tools**
  - Content import/export
  - Database backup commands
  - Cache management
  - Asset optimization

#### **Admin Enhancements**
- **Advanced User Roles**
  - Custom role creation
  - Granular permissions
  - Role hierarchy
  - Permission sets

- **Activity Log**
  - Track all admin actions
  - User activity timeline
  - Security logs
  - Export logs

- **Bulk Operations**
  - Batch content operations
  - CSV import/export
  - Content duplication
  - Find and replace

- **Dashboard Widgets**
  - Customizable dashboard
  - Widget system
  - Analytics integration (Google Analytics)
  - Real-time notifications

#### **Performance & DevOps**
- **Caching Strategies**
  - HTTP cache (Varnish support)
  - Page cache
  - Query cache
  - CDN integration

- **Multi-site Support**
  - Manage multiple sites from one install
  - Shared users/media across sites
  - Site-specific settings

- **Backup & Restore**
  - Automated backups
  - One-click restore
  - Remote backup storage (S3, Dropbox)

---

## 🎨 Admin UI/UX Considerations

### Design Principles
1. **Clean & Minimal** - Focus on content, not clutter
2. **Intuitive Navigation** - 3-click rule for any action
3. **Responsive** - Works on tablet/mobile
4. **Fast** - No unnecessary page loads
5. **Consistent** - Same patterns throughout

### Admin Layout
```
┌─────────────────────────────────────────────────────┐
│ Top Bar: Logo | Search | User Menu | Notifications  │
├────────┬────────────────────────────────────────────┤
│        │                                            │
│ Side   │          Main Content Area                 │
│ Nav    │                                            │
│        │                                            │
│ - Dash │                                            │
│ - Pages│                                            │
│ - Blog │                                            │
│ - Media│                                            │
│ - Menu │                                            │
│ - Forms│                                            │
│ - Users│                                            │
│ - Set. │                                            │
│        │                                            │
└────────┴────────────────────────────────────────────┘
```

### Key UX Features
- **Quick Actions:** Create new content from anywhere
- **Contextual Help:** Inline help text and tooltips
- **Keyboard Shortcuts:** Power user support
- **Auto-save:** Prevent content loss
- **Preview:** See changes before publishing
- **Breadcrumbs:** Always know where you are
- **Bulk Actions:** Checkbox selection for multiple items

---

## 📦 Recommended Packages

### Essential
```bash
composer require symfony/orm-pack
composer require symfony/form
composer require symfony/security-bundle
composer require symfony/twig-bundle
composer require symfony/validator
composer require symfony/asset-mapper
composer require doctrine/doctrine-migrations-bundle

# Image handling
composer require vich/uploader-bundle
composer require intervention/image

# Menu
composer require knplabs/knp-menu-bundle

# Pagination
composer require knplabs/knp-paginator-bundle

# Slugs
composer require cocur/slugify

# Development
composer require --dev symfony/maker-bundle
composer require --dev symfony/debug-bundle
composer require --dev phpstan/phpstan
composer require --dev friendsofphp/php-cs-fixer
```

### Optional (Future)
```bash
# API
composer require api-platform/core

# Search
composer require meilisearch/meilisearch-php

# E-commerce
composer require sylius/sylius

# Markdown editor
composer require league/commonmark

# Import/Export
composer require phpoffice/phpspreadsheet
```

---

## 🔒 Security Considerations

1. **Authentication**
   - Strong password requirements
   - Two-factor authentication (future)
   - Session timeout
   - IP-based access control

2. **Authorization**
   - Role-based access control
   - Voters for fine-grained permissions
   - CSRF protection on forms
   - XSS prevention (Twig auto-escaping)

3. **Content Security**
   - Input validation and sanitization
   - File upload restrictions
   - SQL injection prevention (Doctrine ORM)
   - Rate limiting on forms

4. **Infrastructure**
   - HTTPS enforcement
   - Security headers
   - Regular dependency updates
   - Automated security scanning

---

## 📚 Documentation Plan

1. **User Documentation**
   - Getting started guide
   - Admin interface guide
   - Content management tutorials
   - Video tutorials

2. **Developer Documentation**
   - Installation guide
   - Theme development guide
   - Plugin/extension development
   - API documentation
   - Code examples

3. **Deployment Documentation**
   - Server requirements
   - Docker deployment
   - Shared hosting deployment
   - Performance tuning
   - Backup strategies

---

## 🎯 Success Metrics

### Performance Targets
- **Admin page load:** < 500ms
- **Frontend page load:** < 1s (cached)
- **Database queries:** < 50 per page
- **Memory usage:** < 128MB per request

### Code Quality
- **PHPStan level:** 8 (maximum)
- **Test coverage:** > 80%
- **PHPCS:** PSR-12 compliance
- **Symfony best practices:** 100% adherence

### Usability
- **Admin learning curve:** < 30 minutes for basic operations
- **Mobile admin usage:** Fully functional
- **Accessibility:** WCAG 2.1 AA compliance
- **Browser support:** Modern browsers (Chrome, Firefox, Safari, Edge)

---

## 🤝 Contributing Guidelines (Future)

- Follow Symfony coding standards
- Write tests for new features
- Update documentation
- Create pull requests with clear descriptions
- Code review required before merge

---

## 📄 License

Proprietary (for now) - MIT License when open-sourced

---

## 🎉 Why This CMS Will Succeed

1. **Built on Solid Foundation** - Symfony is mature, well-documented, and widely used
2. **Developer-Friendly** - Clean code, extensible architecture, no magic
3. **Modern Stack** - PHP 8.4, Symfony 7.4, latest best practices
4. **Right Size** - Not too simple (WordPress), not too complex (Sulu/Drupal)
5. **Actively Maintained** - Under active development by you
6. **Documented** - Comprehensive documentation from day one
7. **Fast** - Optimized performance out of the box
8. **Secure** - Security built-in, not bolted on
9. **Flexible** - Easy to extend and customize
10. **Community** - Leverage Symfony's huge ecosystem

---

**Start Date:** May 2026  
**Target v1.0 Release:** August 2026 (3 months)  
**Target v2.0 Release:** February 2027 (9 months total)

**Let's build something great!** 🚀

- **Theme Structure:**