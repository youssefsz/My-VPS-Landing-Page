# Professional VPS Landing Page

A high-performance, SEO-optimized personal landing page designed for VPS hosting. This project features a minimalist design and a robust deployment pipeline.

<div align="center">
  <img src="https://youssef.tn/ysf.webp" alt="Youssef Dhibi" width="150" style="border-radius: 50%;">
  <h3>Youssef Dhibi</h3>
  <p>Full-Stack Developer</p>
</div>

## Project Overview

This repository contains the source code for a lightweight personal landing page. The application is built with modern web standards and is containerized for seamless delivery.

## Key Features

*   SEO optimization with meta tags and structured data.
*   Automated sitemap generation and last-modified updates.
*   Zero-downtime deployment using a Blue/Green strategy.
*   Favicon suite for all major platforms and browsers.
*   Responsive layout designed for mobile and desktop viewports.

## Technology Stack

*   HTML5 and CSS3
*   Nginx (Alpine-based Docker image)
*   Docker and Docker Compose
*   Bash scripting for automated deployment

## Deployment Architecture

The project utilizes a Blue/Green deployment model to ensure 100% uptime during updates. When a new version is pushed, a secondary container is built and health-checked. Once the new instance is confirmed healthy, the primary router switches traffic and the old instance is retired.

### Deployment Steps

To update the landing page, execute the deployment script:

```bash
chmod +x deploy.sh
./deploy.sh
```

The script performs the following actions:
1. Updates the sitemap.xml modification date to the current day.
2. Identifies the inactive deployment slot (Blue or Green).
3. Builds a fresh Docker image containing updated assets.
4. Verifies the health status of the new container.
5. Gracefully stops the previous container after traffic handover.

## Search Engine Optimization

Technical SEO is integrated into the core of the project:
*   Structured Data: Schema.org JSON-LD for person entities.
*   Open Graph: Optimized for social media visibility on platforms like LinkedIn and Twitter.
*   Robots Control: Explicit robots.txt and sitemap.xml integration.
*   Performance: Lightweight assets and Nginx optimization for fast loading times.

## License

Personal project by Youssef Dhibi.
