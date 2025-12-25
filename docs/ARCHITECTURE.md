# System Architecture & Data Flow

## 🏛️ High-Level Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                         Frontend Layer                          │
│                   React Dashboard (Port 3000)                   │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │  Article Dashboard                                       │  │
│  │  - Original Article View                                 │  │
│  │  - Optimized Article View                                │  │
│  │  - Side-by-Side Comparison                               │  │
│  │  - Article List & Status Tracking                        │  │
│  └──────────────────────────────────────────────────────────┘  │
└──────────────────────────┬──────────────────────────────────────┘
                           │ HTTP/REST API
                           ▼
┌──────────────────────────────────────────────────────────────────┐
│                      API Layer (Backend)                         │
│                  Laravel REST API (Port 8000)                    │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │  Article Controller                                      │  │
│  │  - GET /articles (List all articles)                     │  │
│  │  - GET /articles/:id (Get article details)               │  │
│  │  - POST /articles (Create new article)                   │  │
│  │  - PUT /articles/:id (Update article)                    │  │
│  │  - DELETE /articles/:id (Delete article)                 │  │
│  │                                                          │  │
│  │  Web Scraper Service                                     │  │
│  │  - Scrapes BeyondChats blog (5 oldest posts)            │  │
│  └──────────────────────────────────────────────────────────┘  │
└──────────────────────────┬──────────────────────────────────────┘
                           │
                           ▼
┌──────────────────────────────────────────────────────────────────┐
│                      Data Layer                                  │
│                   MySQL Database (Port 3306)                     │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │  Articles Table                                          │  │
│  │  - id                                                    │  │
│  │  - title                                                 │  │
│  │  - original_content                                      │  │
│  │  - optimized_content                                     │  │
│  │  - status (pending, optimized)                           │  │
│  │  - created_at, updated_at                                │  │
│  └──────────────────────────────────────────────────────────┘  │
└──────────────────────────────────────────────────────────────────┘
```

## 🔄 Data Flow Diagram

```
1. SCRAPING & STORAGE
─────────────────────

BeyondChats Blog ─────► Laravel Backend ─────► MySQL Database
                      (Web Scraper)          (Store Articles)
                      
                      
2. OPTIMIZATION PROCESS
─────────────────────

React Dashboard ────► Trigger Optimization ──► Laravel API
                     (Article ID)             (Fetch Article)
                                               │
                                               ▼
                                          NodeJS Optimizer
                                               │
                                  ┌────────────┼────────────┐
                                  ▼            ▼            ▼
                            Google Search  Web Scraper  OpenAI LLM
                            (Find Competitors) (Scrape Top 2) (Rewrite)
                                  │            │            │
                                  └────────────┼────────────┘
                                               ▼
                                       Optimized Content
                                               │
                                               ▼
                                          Laravel API
                                       (Update Article)
                                               │
                                               ▼
                                          MySQL Database
                                       (Save Optimized)
                                               │
                                               ▼
                                          React Dashboard
                                       (Display Result)


3. DISPLAY & COMPARISON
──────────────────────

React Frontend ─────► Laravel API ─────► MySQL Database
(Dashboard)          (Fetch Articles)    (Retrieve Data)
    │
    └──► Display Original vs Optimized
         Side-by-Side Comparison
```

## 📡 Component Communication

### Frontend → Backend
```
HTTP Requests (JSON)
├── GET /api/articles
├── GET /api/articles/:id
├── POST /api/articles/optimize/:id
└── PUT /api/articles/:id
```

### Backend → Database
```
SQL Queries (Eloquent ORM)
├── SELECT * FROM articles
├── SELECT * FROM articles WHERE id = ?
├── INSERT INTO articles (...)
├── UPDATE articles SET ... WHERE id = ?
└── DELETE FROM articles WHERE id = ?
```

### Backend → Optimizer Service
```
HTTP Requests (JSON)
└── POST /optimize
    ├── article_id
    ├── title
    ├── content
    └── (Optimizer returns optimized_content)
```

### Optimizer → External Services
```
1. Google Search API
   └── Search Query: article title
       Returns: Top 10 search results

2. Web Scraper
   └── Scrape Top 2 competitor articles
       Returns: competitor_content_1, competitor_content_2

3. OpenAI LLM API
   └── Input: Original + 2 Competitor articles
       Returns: Optimized content with citations
```

## 🔐 Security Considerations

1. **API Authentication**: Implement JWT tokens for Laravel API
2. **CORS**: Configure CORS for React frontend
3. **Environment Variables**: Keep API keys in `.env` files
4. **Rate Limiting**: Implement on Laravel endpoints
5. **Input Validation**: Validate all user inputs
6. **Database**: Use parameterized queries (Eloquent ORM)

## 📊 Database Schema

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

## 🚀 Deployment Architecture

```
┌─────────────────────────────────────────────────┐
│          Vercel (Frontend Deployment)           │
│  React App (CDN + Serverless Functions)        │
└──────────────────┬──────────────────────────────┘
                   │
                   ▼
┌─────────────────────────────────────────────────┐
│    Your Server / Heroku / AWS (Backend)         │
│  - Laravel API (Port 8000)                      │
│  - NodeJS Optimizer (Port 3001)                 │
│  - MySQL Database (Port 3306)                   │
└──────────────────────────────────────────────────┘
```

## 📈 Performance Optimization

1. **Frontend**: 
   - Code splitting with React.lazy()
   - Image optimization
   - CSS-in-JS bundling

2. **Backend**:
   - Database indexing on frequently queried columns
   - Caching with Redis (optional)
   - API response pagination

3. **Optimizer**:
   - Queue-based processing for long-running tasks
   - Batch processing for multiple articles

## 🔄 Workflow Example

### User Journey: Optimizing an Article

1. **Login to Dashboard** (React)
   - View list of articles from Laravel API

2. **Select Article to Optimize**
   - Click "Optimize" button on an article

3. **Backend Processing**
   - Laravel API receives optimization request
   - Updates article status to "optimizing"

4. **Optimizer Service Runs**
   - Fetches article content from Laravel API
   - Searches Google for article title
   - Scrapes top 2 competitor articles
   - Sends to OpenAI API for rewriting
   - Returns optimized content

5. **Update Database**
   - Laravel API receives optimized content
   - Stores in MySQL database
   - Updates status to "optimized"

6. **Display Result**
   - React Frontend fetches updated article
   - Shows original vs optimized side-by-side
   - User can review and publish if satisfied

---

For detailed setup instructions, see [SETUP_GUIDE.md](SETUP_GUIDE.md)
