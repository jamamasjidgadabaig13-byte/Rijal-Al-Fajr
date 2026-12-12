# RIJAL AL FAJR – SMART MANAGEMENT & CREATIVE STUDIO

**Tagline:** *Rise for Fajr. Stay Consistent. Grow Together.*  
**Mosque:** Jama Masjid Gada Baig  
**Default Timezone:** `Asia/Kolkata`

## Overview

A complete, production-ready Spring Boot + Java 21 + MySQL + HTML5/Canvas/SVG web platform for managing **Rijal Al Fajr** initiatives at **Jama Masjid Gada Baig**:

- **AI Poster Studio & 1,000+ Fajr Templates** across 11 categories (Fajr Motivation, Fajr Attendance, Consistency & Discipline, Youth Motivation, Brotherhood & Unity, Sunrise & Morning Inspiration, Islamic Reminders, Quran & Authentic Hadith, Daily Challenge, 7/30-Day Challenges, 40-Day Rijal Al Fajr Campaign).
- **Interactive Canvas Poster Editor** with drag-and-drop positioning, fonts, colors, shapes, Islamic SVG ornaments, transparency, undo/redo, draft saving, and duplicate designs.
- **High-Resolution Server-Side Export Engine** (Java 2D + Apache PDFBox) producing crisp PNG (including transparent PNG), JPG, PDF, and Bulk ZIP at 1x/2x/3x/4x and 300 DPI print presets.
- **Live Namaz Timing Management & Public Display Board** (`/display.html`) supporting Option 1 (Just Namaz) and Option 2 (Azan + Jamaat), multiple Jummah sessions, scheduled future updates, audit history & 1-click restore, and real-time Server-Sent Events (SSE) synchronization.
- **Namaz Timing Poster Generator** with dual Gregorian & Hijri dates (with manual Hijri moon-sighting adjustments) and live DB sync.
- **Fajr Campaign Management & Interactive Calendar** with color-coded statuses (Green/Yellow/Grey/Red), daily poster management (no unintended auto-reuse), and scheduled daily completion workflow.
- **Participant Registration** (auto-generated Roll Numbers, duplicate prevention, Excel bulk import, QR codes, `/register.html`).
- **Daily Attendance Tracking & Apache POI Excel Reports** (`.xlsx` multi-worksheet reports with actual date columns, frozen headers, auto-filters, CSV, and PDF Completion Certificates).
- **Encrypted Cloud Backup & Recovery** (AES-256-GCM encrypted archives, S3-compatible storage + decoupled local vault, scheduled daily jobs, recovery verification tests, and restore).
- **Role-Based Access Control (RBAC)**: `SUPER_ADMIN`, `CONTENT_MANAGER`, and `CAMPAIGN_MANAGER`.

## Documentation

- [Installation Guide](docs/INSTALLATION.md)
- [Deployment Guide](docs/DEPLOYMENT.md)
- [Testing Documentation](docs/TESTING.md)
- [REST API Documentation](docs/API_REFERENCE.md) (plus live Swagger UI at `/swagger-ui.html`)
