# BeyondChats Content Optimizer 🚀

An automated pipeline that scrapes existing blog posts, finds higher-ranking competitor content on Google, and uses an LLM to rewrite articles for better SEO and formatting.

## 📋 Project Overview

This project is a complete SEO content optimization system with three interconnected components:

1. **Laravel Backend** (Phase 1) - Scrapes blog posts and provides REST APIs
2. **NodeJS Optimizer Service** (Phase 2) - Integrates LLM for content rewriting
3. **ReactJS Frontend** (Phase 3) - Professional dashboard for content comparison

## 🏗️ Architecture

```
┌──────────────────┐         ┌──────────────────┐         ┌──────────────────┐
│   React          │ ◄──────►│   Laravel API    │ ◄──────►│   MySQL Database │
│   Frontend       │         │   Backend        │         │                  │
└──────────────────┘         └──────────────────┘         └──────────────────┘
                                      ▲
                                      │
                                      ▼
                             ┌──────────────────┐
                             │  NodeJS          │
                             │  Optimizer       │
                             │  Service         │
                             │  (LLM + Google)  │
                             └──────────────────┘
```

For detailed architecture diagram, see [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)

## 🛠️ Tech Stack

| Component | Technology | Version |
|-----------|-----------|---------|
| Backend | Laravel | 10.x |
| Database | MySQL | 8.0+ |
| Optimizer | Node.js | 18.x+ |
| Frontend | React | 18.x |
| Deployment | Vercel | - |

## 📦 Project Structure

```
beyondchats-optimizer/
├── backend/                # Laravel Backend (Phase 1)
│   ├── app/
│   ├── routes/
│   ├── database/
│   ├── .env.example
│   └── README.md
├── optimizer/             # NodeJS Optimizer (Phase 2)
│   ├── src/
│   ├── .env.example
│   └── README.md
├── frontend/              # React Dashboard (Phase 3)
│   ├── src/
│   ├── public/
│   └── README.md
├── docs/                  # Documentation
│   ├── ARCHITECTURE.md
│   ├── API_DOCS.md
│   ├── SETUP_GUIDE.md
│   └── DEPLOYMENT.md
└── README.md             # This file
```

## 🚀 Quick Start

### Prerequisites
- Node.js 18+ and npm
- PHP 8.1+ and Composer
- MySQL 8.0+
- Git

### 1. Clone Repository
```bash
git clone https://github.com/itsmanojk/beyondchats-optimizer.git
cd beyondchats-optimizer
```

### 2. Setup Backend (Laravel)
```bash
cd backend
composer install
cp .env.example .env
php artisan migrate
php artisan serve
```
Backend runs on: `http://localhost:8000`

### 3. Setup Optimizer (NodeJS)
```bash
cd optimizer
npm install
cp .env.example .env
npm start
```
Optimizer runs on: `http://localhost:3001`

### 4. Setup Frontend (React)
```bash
cd frontend
npm install
cp .env.example .env
npm start
```
Frontend runs on: `http://localhost:3000`

## 🔑 Environment Variables

Create `.env` files in each directory. Examples provided:

- `backend/.env.example` → `backend/.env`
- `optimizer/.env.example` → `optimizer/.env`
- `frontend/.env.example` → `frontend/.env`

Required keys:
- **OpenAI API Key** (for LLM integration)
- **Database Credentials**
- **API Base URLs**

## 📖 Documentation

- [Setup Guide](docs/SETUP_GUIDE.md) - Detailed local setup instructions
- [Architecture Diagram](docs/ARCHITECTURE.md) - System design and data flow
- [API Documentation](docs/API_DOCS.md) - REST API endpoints
- [Deployment Guide](docs/DEPLOYMENT.md) - Deploy to production

## 🔄 Project Phases

### Phase 1: Laravel Backend
- ✅ Scrape 5 oldest articles from BeyondChats Blog
- ✅ Store articles in MySQL database
- ✅ CRUD REST APIs for article management

### Phase 2: NodeJS Optimizer
- ✅ Fetch articles from Laravel API
- ✅ Google search integration
- ✅ Competitor content scraping
- ✅ LLM-powered content rewriting
- ✅ Update articles via API

### Phase 3: React Frontend
- ✅ Responsive dashboard UI
- ✅ Display original & optimized articles
- ✅ Side-by-side comparison view
- ✅ Professional design

## 📝 API Endpoints

### Articles
- `GET /api/articles` - Get all articles
- `GET /api/articles/:id` - Get article details
- `POST /api/articles` - Create article
- `PUT /api/articles/:id` - Update article
- `DELETE /api/articles/:id` - Delete article

See [docs/API_DOCS.md](docs/API_DOCS.md) for full documentation.

## 🌐 Live Demo

Frontend deployed on Vercel: [Coming Soon]

## 🤝 Contributing

1. Create a feature branch: `git checkout -b feature/your-feature`
2. Commit changes: `git commit -m 'Add your feature'`
3. Push to branch: `git push origin feature/your-feature`
4. Open a pull request

## 📄 License

This project is licensed under the MIT License - see LICENSE file for details.

## 📧 Support

For issues or questions, please open an issue on GitHub or contact the project maintainer.

---

**Made with ❤️ by Manoj Kumar**
