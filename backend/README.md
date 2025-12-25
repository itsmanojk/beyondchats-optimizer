# BeyondChats Backend

Laravel backend for the Content Optimizer project. Handles article storage, CRUD APIs, and web scraping.

## 🛠️ Setup

### Prerequisites
- PHP 8.1+
- Composer
- MySQL 8.0+

### Installation

```bash
cd backend
composer install
cp .env.example .env
php artisan key:generate
php artisan migrate
php artisan serve
```

### Database Setup

```bash
mysql -u root -p -e "CREATE DATABASE beyondchats_optimizer CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
```

## 📡 API Endpoints

See [../docs/API_DOCS.md](../docs/API_DOCS.md) for complete API documentation.

### Core Routes
- `GET /api/articles` - Get all articles
- `GET /api/articles/:id` - Get single article
- `POST /api/articles` - Create article
- `PUT /api/articles/:id` - Update article
- `DELETE /api/articles/:id` - Delete article

## 🔄 Web Scraper

Run the scraper command to fetch latest articles from BeyondChats:

```bash
php artisan scrape:beyondchats-blogs
```

## 📂 Project Structure

```
backend/
├── app/
│   ├── Models/
│   │   └── Article.php
│   ├── Http/
│   │   └── Controllers/
│   │       └── ArticleController.php
│   └── Console/
│       └── Commands/
│           └── ScrapeBeamChatsBlogs.php
├── routes/
│   └── api.php
├── database/
│   ├── migrations/
│   └── seeders/
├── .env.example
└── README.md
```

## 🗄️ Database Schema

### Articles Table
```sql
CREATE TABLE articles (
  id INT PRIMARY KEY AUTO_INCREMENT,
  title VARCHAR(255) NOT NULL,
  original_url VARCHAR(255),
  original_content LONGTEXT,
  optimized_content LONGTEXT,
  status ENUM('pending', 'optimizing', 'optimized', 'failed') DEFAULT 'pending',
  competitor_sources JSON,
  optimization_metadata JSON,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

## 🚀 Deployment

Deploy to Heroku:

```bash
heroku create beyondchats-optimizer-api
heroku addons:create cleardb:ignite
git push heroku main
heroku run php artisan migrate
```

See [../docs/DEPLOYMENT.md](../docs/DEPLOYMENT.md) for detailed instructions.

## 📚 Documentation

- [Setup Guide](../docs/SETUP_GUIDE.md)
- [API Documentation](../docs/API_DOCS.md)
- [Deployment Guide](../docs/DEPLOYMENT.md)
- [Architecture](../docs/ARCHITECTURE.md)
