# BeyondChats Optimizer Service

NodeJS service that integrates with OpenAI LLM to optimize article content. Performs Google searches, competitor analysis, and content rewriting.

## 🛠️ Setup

### Prerequisites
- Node.js 18+
- npm or yarn
- OpenAI API Key

### Installation

```bash
cd optimizer
npm install
cp .env.example .env
npm run dev
```

## 🔑 Environment Variables

```env
PORT=3001
NODE_ENV=development
OPENAI_API_KEY=your_api_key
LARAVEL_API_URL=http://localhost:8000/api
GOOGLE_SEARCH_API_KEY=optional
```

## 🚀 Running

### Development
```bash
npm run dev
```

### Production
```bash
npm start
```

## 📡 API Endpoints

### Health Check
**GET** `/health`

Returns service status.

### Optimize Article
**POST** `/optimize`

Request body:
```json
{
  "article_id": 1
}
```

Response:
```json
{
  "success": true,
  "message": "Article optimized successfully",
  "optimized_content": "..."
}
```

## 🔄 Optimization Process

1. Fetch article from Laravel API
2. Search Google for article title
3. Scrape top 2 competitor articles
4. Send all content to OpenAI
5. Receive optimized content
6. Update article in database
7. Return result to frontend

## 📂 Project Structure

```
optimizer/
├── src/
│   ├── server.js
│   ├── services/
│   │   ├── scraperService.js
│   │   ├── llmService.js
│   │   └── apiService.js
│   └── utils/
├── package.json
├── .env.example
└── README.md
```

## 🌐 Integration

Communicates with:
- **Laravel API** - Fetch and update articles
- **OpenAI API** - LLM content rewriting
- **Google Search** - Find competitor content
- **Web Scraper** - Extract competitor content

## 🚀 Deployment

Deploy to Railway:

```bash
railway login
cd optimizer
railway up
```

Set environment variables in Railway dashboard.

See [../docs/DEPLOYMENT.md](../docs/DEPLOYMENT.md) for detailed instructions.

## 📚 Documentation

- [Setup Guide](../docs/SETUP_GUIDE.md)
- [API Documentation](../docs/API_DOCS.md)
- [Deployment Guide](../docs/DEPLOYMENT.md)
- [Architecture](../docs/ARCHITECTURE.md)
