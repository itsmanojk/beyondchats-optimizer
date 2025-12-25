# BeyondChats Content Optimizer - Frontend

React-based dashboard to view and compare original and AI-optimized articles.

## 🛠️ Setup

### Prerequisites
- Node.js 18+
- npm or yarn

### Installation

```bash
cd frontend
npm install
cp .env.example .env
npm start
```

App runs on `http://localhost:3000`

## 🔑 Environment Variables

```env
REACT_APP_API_URL=http://localhost:8000/api
REACT_APP_OPTIMIZER_URL=http://localhost:3001
```

## 🎨 Features

- **Article List** - View all articles with status
- **Original View** - Read original article content
- **Optimized View** - Read AI-optimized content
- **Side-by-Side Comparison** - Compare both versions
- **Optimize Button** - Trigger optimization process
- **Responsive Design** - Mobile and desktop friendly

## 📂 Project Structure

```
frontend/
├── src/
│   ├── components/
│   │   ├── ArticleList.js
│   │   ├── ArticleDetail.js
│   │   └── ArticleComparison.js
│   ├── pages/
│   │   ├── Dashboard.js
│   │   └── ArticlePage.js
│   ├── services/
│   │   ├── apiService.js
│   │   └── optimizerService.js
│   ├── App.js
│   ├── App.css
│   └── index.js
├── public/
├── package.json
├── .env.example
└── README.md
```

## 🚀 Available Scripts

```bash
# Start development server
npm start

# Build for production
npm run build

# Run tests
npm test

# Eject (advanced)
npm run eject
```

## 📦 Dependencies

- **React 18** - UI framework
- **Axios** - HTTP client
- **React Router DOM** - Routing
- **React Icons** - Icon library

## 🚀 Deployment to Vercel

### Option 1: Using Vercel CLI

```bash
npm install -g vercel
vercel --prod
```

### Option 2: Using GitHub

1. Push code to GitHub
2. Go to https://vercel.com
3. Click "New Project"
4. Select your repository
5. Click "Deploy"

### Environment Variables on Vercel

Set in Vercel dashboard:
```env
REACT_APP_API_URL=https://your-backend-url.com/api
REACT_APP_OPTIMIZER_URL=https://your-optimizer-url.com
```

See [../docs/DEPLOYMENT.md](../docs/DEPLOYMENT.md) for detailed instructions.

## 🎯 Key Components

### ArticleList Component
Displays all articles fetched from Laravel API with optimize buttons.

### ArticleComparison Component
Side-by-side view of original vs optimized content.

### ArticleDetail Component
Full article view with metadata and action buttons.

## 🔗 API Integration

Fetches data from Laravel backend:

```javascript
// Get all articles
GET /api/articles

// Get single article
GET /api/articles/:id

// Update article
PUT /api/articles/:id

// Trigger optimization
POST /optimizer/optimize
```

## 📚 Documentation

- [Setup Guide](../docs/SETUP_GUIDE.md)
- [API Documentation](../docs/API_DOCS.md)
- [Deployment Guide](../docs/DEPLOYMENT.md)
- [Architecture](../docs/ARCHITECTURE.md)

## 🌐 Live Demo

Deployed on Vercel: [URL will be provided after deployment]
