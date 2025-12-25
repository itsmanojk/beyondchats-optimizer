# Setup Guide - Local Development

Complete step-by-step guide to set up the project locally on your machine.

## 📋 Prerequisites

Before starting, ensure you have:

- **Node.js** 18+ and npm ([Download](https://nodejs.org/))
- **PHP** 8.1+ ([Download](https://www.php.net/downloads))
- **Composer** ([Download](https://getcomposer.org/))
- **MySQL** 8.0+ ([Download](https://dev.mysql.com/downloads/mysql/))
- **Git** ([Download](https://git-scm.com/))
- **OpenAI API Key** ([Get here](https://platform.openai.com/account/api-keys))

### Verify Installation

```bash
node --version      # Should be 18+
npm --version
php --version       # Should be 8.1+
composer --version
mysql --version     # Should be 8.0+
```

## 🚀 Step 1: Clone & Initial Setup

```bash
# Clone the repository
git clone https://github.com/itsmanojk/beyondchats-optimizer.git
cd beyondchats-optimizer

# Initialize git (if not already done)
git init
git add .
git commit -m "Initial commit: project structure"
```

## 🔧 Step 2: Setup Laravel Backend

### 2.1 Install Dependencies
```bash
cd backend
composer install
```

### 2.2 Create Environment File
```bash
cp .env.example .env
```

Edit `backend/.env` with your database details:
```env
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=beyondchats_optimizer
DB_USERNAME=root
DB_PASSWORD=your_password
```

### 2.3 Generate Application Key
```bash
php artisan key:generate
```

### 2.4 Create Database
```bash
# Using MySQL client
mysql -u root -p -e "CREATE DATABASE beyondchats_optimizer CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
```

### 2.5 Run Migrations
```bash
php artisan migrate
```

### 2.6 Create Scraper Command
Create `app/Console/Commands/ScrapeBeamChatsBlogs.php`:

```php
<?php

namespace App\Console\Commands;

use App\Models\Article;
use Illuminate\Console\Command;
use Goutte\Client;

class ScrapeBeamChatsBlogs extends Command
{
    protected $signature = 'scrape:beyondchats-blogs';
    protected $description = 'Scrape 5 oldest blog posts from BeyondChats';

    public function handle()
    {
        $client = new Client();
        
        try {
            $crawler = $client->request('GET', 'https://www.beyondchats.com/blog');
            
            $articles = [];
            $crawler->filter('article')->slice(0, 5)->each(function ($node) use (&$articles) {
                $article = [
                    'title' => $node->filter('h2')->text(),
                    'original_content' => $node->filter('p')->text(),
                    'original_url' => $node->filter('a')->attr('href'),
                ];
                $articles[] = $article;
            });

            foreach ($articles as $articleData) {
                Article::create([
                    'title' => $articleData['title'],
                    'original_content' => $articleData['original_content'],
                    'original_url' => $articleData['original_url'],
                    'status' => 'pending',
                ]);
            }

            $this->info('Successfully scraped ' . count($articles) . ' articles');
        } catch (\Exception $e) {
            $this->error('Scraping failed: ' . $e->getMessage());
        }
    }
}
```

Install Goutte (web scraper):
```bash
composer require fabpot/goutte
```

### 2.7 Run Scraper
```bash
php artisan scrape:beyondchats-blogs
```

### 2.8 Create API Controller
Create `app/Http/Controllers/ArticleController.php`:

```php
<?php

namespace App\Http\Controllers;

use App\Models\Article;
use Illuminate\Http\Request;

class ArticleController extends Controller
{
    // Get all articles
    public function index()
    {
        return response()->json(Article::all(), 200);
    }

    // Get single article
    public function show($id)
    {
        $article = Article::find($id);
        if (!$article) {
            return response()->json(['error' => 'Article not found'], 404);
        }
        return response()->json($article, 200);
    }

    // Create article
    public function store(Request $request)
    {
        $validated = $request->validate([
            'title' => 'required|string',
            'original_content' => 'required|string',
            'original_url' => 'nullable|url',
        ]);

        $article = Article::create($validated);
        return response()->json($article, 201);
    }

    // Update article
    public function update(Request $request, $id)
    {
        $article = Article::find($id);
        if (!$article) {
            return response()->json(['error' => 'Article not found'], 404);
        }

        $article->update($request->all());
        return response()->json($article, 200);
    }

    // Delete article
    public function destroy($id)
    {
        $article = Article::find($id);
        if (!$article) {
            return response()->json(['error' => 'Article not found'], 404);
        }

        $article->delete();
        return response()->json(['message' => 'Article deleted'], 200);
    }
}
```

### 2.9 Setup Routes
Create `routes/api.php`:

```php
<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\ArticleController;

Route::prefix('articles')->group(function () {
    Route::get('/', [ArticleController::class, 'index']);
    Route::post('/', [ArticleController::class, 'store']);
    Route::get('{id}', [ArticleController::class, 'show']);
    Route::put('{id}', [ArticleController::class, 'update']);
    Route::delete('{id}', [ArticleController::class, 'destroy']);
});
```

### 2.10 Start Laravel Server
```bash
php artisan serve
```

**Backend URL**: `http://localhost:8000`

## 🟢 Step 3: Setup NodeJS Optimizer Service

### 3.1 Initialize Node Project
```bash
cd ../optimizer
npm init -y
```

### 3.2 Install Dependencies
```bash
npm install express axios dotenv google-search-results openai cheerio
npm install --save-dev nodemon
```

### 3.3 Create Environment File
```bash
cp .env.example .env
```

Edit `optimizer/.env`:
```env
PORT=3001
OPENAI_API_KEY=your_openai_api_key
GOOGLE_API_KEY=your_google_api_key (optional)
LARAVEL_API_URL=http://localhost:8000/api
```

### 3.4 Create Main Server File
Create `optimizer/src/server.js`:

```javascript
const express = require('express');
const axios = require('axios');
const { OpenAI } = require('openai');
const cheerio = require('cheerio');
require('dotenv').config();

const app = express();
app.use(express.json());

const openai = new OpenAI({
  apiKey: process.env.OPENAI_API_KEY,
});

// Health check
app.get('/health', (req, res) => {
  res.json({ status: 'OK' });
});

// Optimize article endpoint
app.post('/optimize', async (req, res) => {
  try {
    const { article_id } = req.body;

    // Fetch article from Laravel API
    const articleRes = await axios.get(
      `${process.env.LARAVEL_API_URL}/articles/${article_id}`
    );
    const article = articleRes.data;

    // Search Google (mock implementation)
    const searchQuery = article.title;
    this.info('Searching Google for: ' + searchQuery);
    // In production, use SerpAPI or similar service

    // Generate optimized content using OpenAI
    const optimized = await openai.chat.completions.create({
      model: 'gpt-3.5-turbo',
      messages: [
        {
          role: 'system',
          content: 'You are an expert SEO content writer. Rewrite the provided article to be more SEO-friendly while maintaining the original meaning.',
        },
        {
          role: 'user',
          content: `Original Article:\n${article.original_content}\n\nPlease optimize this for SEO and better formatting.`,
        },
      ],
      temperature: 0.7,
    });

    const optimizedContent = optimized.choices[0].message.content;

    // Update article in database
    await axios.put(
      `${process.env.LARAVEL_API_URL}/articles/${article_id}`,
      {
        optimized_content: optimizedContent,
        status: 'optimized',
      }
    );

    res.json({
      success: true,
      message: 'Article optimized successfully',
      optimized_content: optimizedContent,
    });
  } catch (error) {
    console.error('Optimization error:', error);
    res.status(500).json({
      success: false,
      error: error.message,
    });
  }
});

const PORT = process.env.PORT || 3001;
app.listen(PORT, () => {
  console.log(`Optimizer service running on port ${PORT}`);
});
```

### 3.5 Update package.json Scripts
```json
"scripts": {
  "start": "node src/server.js",
  "dev": "nodemon src/server.js"
}
```

### 3.6 Start Optimizer Service
```bash
npm run dev
```

**Optimizer URL**: `http://localhost:3001`

## ⚛️ Step 4: Setup React Frontend

### 4.1 Create React App
```bash
cd ../frontend
npx create-react-app .
```

### 4.2 Create Environment File
```bash
cp .env.example .env
```

Edit `frontend/.env`:
```env
REACT_APP_API_URL=http://localhost:8000/api
REACT_APP_OPTIMIZER_URL=http://localhost:3001
```

### 4.3 Install Additional Dependencies
```bash
npm install axios react-router-dom react-icons
```

### 4.4 Create Components

**src/components/ArticleList.js**:
```javascript
import React, { useState, useEffect } from 'react';
import axios from 'axios';

function ArticleList() {
  const [articles, setArticles] = useState([]);
  const [loading, setLoading] = useState(false);

  useEffect(() => {
    fetchArticles();
  }, []);

  const fetchArticles = async () => {
    try {
      setLoading(true);
      const response = await axios.get(`${process.env.REACT_APP_API_URL}/articles`);
      setArticles(response.data);
    } catch (error) {
      console.error('Failed to fetch articles:', error);
    } finally {
      setLoading(false);
    }
  };

  const handleOptimize = async (articleId) => {
    try {
      await axios.post(`${process.env.REACT_APP_OPTIMIZER_URL}/optimize`, {
        article_id: articleId,
      });
      alert('Article optimized! Refreshing...');
      fetchArticles();
    } catch (error) {
      console.error('Optimization failed:', error);
    }
  };

  if (loading) return <div>Loading articles...</div>;

  return (
    <div className="article-list">
      <h1>BeyondChats Content Optimizer</h1>
      {articles.map((article) => (
        <div key={article.id} className="article-card">
          <h2>{article.title}</h2>
          <p className="status">Status: {article.status}</p>
          <button onClick={() => handleOptimize(article.id)}>
            Optimize Now
          </button>
        </div>
      ))}
    </div>
  );
}

export default ArticleList;
```

**src/App.js**:
```javascript
import React from 'react';
import ArticleList from './components/ArticleList';
import './App.css';

function App() {
  return (
    <div className="App">
      <ArticleList />
    </div>
  );
}

export default App;
```

### 4.5 Start React App
```bash
npm start
```

**Frontend URL**: `http://localhost:3000`

## ✅ Verification

### Test All Services

1. **Backend** (Laravel)
   ```bash
   curl http://localhost:8000/api/articles
   ```

2. **Optimizer** (NodeJS)
   ```bash
   curl http://localhost:3001/health
   ```

3. **Frontend** (React)
   Open browser: `http://localhost:3000`

## 📝 Next Steps

1. Create GitHub repository
2. Push code to GitHub
3. Deploy frontend to Vercel
4. Deploy backend (Heroku/AWS)
5. Set up CI/CD pipelines

See [DEPLOYMENT.md](DEPLOYMENT.md) for deployment instructions.
