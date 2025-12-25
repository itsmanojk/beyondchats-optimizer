# Deployment Guide - Production Setup

Complete guide to deploy the BeyondChats Content Optimizer to production.

## 🚀 Deployment Architecture

```
┌─────────────────────────────────────────┐
│  Vercel (React Frontend)                │
│  https://beyondchats-optimizer.vercel.app
└─────────────────────────────────────────┘
                    │
                    ▼
┌─────────────────────────────────────────┐
│  Heroku/Railway (Laravel Backend)       │
│  https://beyondchats-api.herokuapp.com  │
└─────────────────────────────────────────┘
                    │
                    ▼
┌─────────────────────────────────────────┐
│  Railway (NodeJS Optimizer)             │
│  https://beyondchats-optimizer-node.railway.app
└─────────────────────────────────────────┘
```

## Part 1: Deploy Frontend to Vercel

### 1.1 Create Vercel Account (Already done ✓)

### 1.2 Install Vercel CLI
```bash
npm install -g vercel
```

### 1.3 Login to Vercel
```bash
vercel login
```

### 1.4 Prepare Frontend for Deployment

Update `frontend/.env.production`:
```env
REACT_APP_API_URL=https://your-backend-url.herokuapp.com/api
REACT_APP_OPTIMIZER_URL=https://your-optimizer-url.railway.app
```

### 1.5 Deploy to Vercel
```bash
cd frontend
vercel --prod
```

Follow the prompts:
- Link to existing project? `No`
- Project name: `beyondchats-optimizer`
- Directory: `./`

**Your frontend will be live at**: `https://beyondchats-optimizer.vercel.app`

---

## Part 2: Deploy Backend to Heroku

### 2.1 Install Heroku CLI
```bash
# Windows
choco install heroku-cli

# Or download from https://devcenter.heroku.com/articles/heroku-cli
```

### 2.2 Create Heroku Account
- Sign up at https://www.heroku.com/

### 2.3 Login to Heroku
```bash
heroku login
```

### 2.4 Create Heroku App
```bash
cd backend
heroku create beyondchats-optimizer-api
```

### 2.5 Setup Database
```bash
# Add MySQL addon (ClearDB is free tier)
heroku addons:create cleardb:ignite -a beyondchats-optimizer-api

# Or use JawsDB for better free tier
heroku addons:create jawsdb:kitefin -a beyondchats-optimizer-api
```

### 2.6 Set Environment Variables
```bash
heroku config:set APP_KEY=your-generated-key -a beyondchats-optimizer-api
heroku config:set APP_ENV=production -a beyondchats-optimizer-api
heroku config:set LOG_CHANNEL=stdout -a beyondchats-optimizer-api
heroku config:set DB_CONNECTION=mysql -a beyondchats-optimizer-api
```

The database URL will be automatically set by the addon.

### 2.7 Create Procfile
Create `backend/Procfile`:
```
web: vendor/bin/heroku-php-apache2 public/
```

### 2.8 Deploy to Heroku
```bash
git add .
git commit -m "Prepare for Heroku deployment"
git push heroku main
```

### 2.9 Run Migrations
```bash
heroku run php artisan migrate -a beyondchats-optimizer-api
```

**Backend URL**: `https://beyondchats-optimizer-api.herokuapp.com`

---

## Part 3: Deploy Optimizer to Railway

### 3.1 Create Railway Account
- Sign up at https://railway.app/

### 3.2 Install Railway CLI (Optional)
```bash
npm i -g @railway/cli
```

### 3.3 Create Railway Project

#### Option A: Using GUI (Easiest)
1. Go to https://railway.app/dashboard
2. New Project → GitHub Repo
3. Select your `beyondchats-optimizer` repo
4. Add NodeJS environment

#### Option B: Using CLI
```bash
railway login
cd optimizer
railway init
```

### 3.4 Set Environment Variables on Railway
In Railway dashboard:
```env
PORT=3001
OPENAI_API_KEY=your_openai_key
LARAVEL_API_URL=https://beyondchats-optimizer-api.herokuapp.com/api
```

### 3.5 Deploy
```bash
railway up
```

**Optimizer URL**: `https://beyondchats-optimizer-node.railway.app`

---

## Part 4: Update All URLs After Deployment

### Update Frontend Environment
Update `frontend/.env.production`:
```env
REACT_APP_API_URL=https://beyondchats-optimizer-api.herokuapp.com/api
REACT_APP_OPTIMIZER_URL=https://beyondchats-optimizer-node.railway.app
```

Deploy again:
```bash
cd frontend
vercel --prod
```

### Update Backend Configuration
In Heroku dashboard, set:
```env
FRONTEND_URL=https://beyondchats-optimizer.vercel.app
OPTIMIZER_URL=https://beyondchats-optimizer-node.railway.app
```

---

## 🔒 Security Checklist

- [ ] All API keys in environment variables (not in code)
- [ ] Database credentials encrypted
- [ ] CORS configured properly on backend
- [ ] HTTPS enabled on all services
- [ ] Rate limiting enabled on API endpoints
- [ ] Input validation on all endpoints
- [ ] Secrets not committed to git
- [ ] `.env` files in `.gitignore`

---

## 📊 Monitoring & Logs

### View Heroku Logs
```bash
heroku logs --tail -a beyondchats-optimizer-api
```

### View Railway Logs
In Railway dashboard → click project → view logs

### View Vercel Logs
In Vercel dashboard → click project → logs section

---

## 💰 Cost Estimates (Free Tier)

| Service | Free Tier | Notes |
|---------|-----------|-------|
| Vercel | ✅ Unlimited | Perfect for React apps |
| Heroku | ⚠️ Dyno hours limited | 550 hours/month free |
| Railway | ✅ $5 credit/month | Renewable monthly |
| ClearDB (MySQL) | ✅ 5MB free | Sufficient for small app |

---

## 🐛 Troubleshooting

### Vercel Deployment Issues

**Port Error**:
```
Error: listen EADDRINUSE :::3000
```
Solution: Vercel automatically sets PORT. Ensure your app reads from `process.env.PORT`.

**404 Frontend Routes**:
Add `vercel.json` in frontend root:
```json
{
  "rewrites": [{ "source": "/(.*)", "destination": "/index.html" }]
}
```

### Heroku Deployment Issues

**Build Failed**:
```bash
# Clear build cache
heroku builds:cancel -a beyondchats-optimizer-api
heroku restart -a beyondchats-optimizer-api
```

**Database Connection**:
```bash
# Check database URL
heroku config:get DATABASE_URL -a beyondchats-optimizer-api

# Reset database
heroku pg:reset -a beyondchats-optimizer-api
heroku run php artisan migrate -a beyondchats-optimizer-api
```

### Railway Deployment Issues

**Build Failures**:
- Check build logs in Railway dashboard
- Ensure `package.json` exists and has correct scripts
- Verify Node version compatibility

---

## 📈 Scaling (Future)

When your app grows:

1. **Frontend**: Upgrade Vercel Pro (automatic CDN, analytics)
2. **Backend**: Upgrade Heroku Dynos or migrate to AWS/DigitalOcean
3. **Database**: Upgrade ClearDB or migrate to AWS RDS
4. **Optimizer**: Upgrade Railway plan for more resources

---

## 🔄 CI/CD Pipeline (GitHub Actions)

Create `.github/workflows/deploy.yml`:

```yaml
name: Deploy

on:
  push:
    branches: [main]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      
      - name: Deploy Frontend
        env:
          VERCEL_TOKEN: ${{ secrets.VERCEL_TOKEN }}
        run: |
          npm i -g vercel
          cd frontend
          vercel --prod --token=$VERCEL_TOKEN
      
      - name: Deploy Backend
        env:
          HEROKU_API_KEY: ${{ secrets.HEROKU_API_KEY }}
        run: |
          git remote add heroku https://git.heroku.com/beyondchats-optimizer-api.git
          git push heroku main
```

---

## ✅ Final Verification

After deployment, test all services:

```bash
# Frontend
curl https://beyondchats-optimizer.vercel.app

# Backend
curl https://beyondchats-optimizer-api.herokuapp.com/api/articles

# Optimizer
curl https://beyondchats-optimizer-node.railway.app/health
```

All should return 200 OK.

---

**Congratulations! Your app is now live in production! 🎉**
