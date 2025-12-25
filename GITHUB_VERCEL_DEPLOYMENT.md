# GitHub & Vercel Deployment Guide

Step-by-step instructions to push your project to GitHub and deploy to Vercel.

## 📌 Important: Before You Start

Your local project is ready at: `C:\Users\manoj\beyondchats-optimizer`

Git is initialized and you have 1 initial commit. Now we'll push to GitHub!

---

## PART 1: Push Project to GitHub 🚀

### Step 1.1: Create New Repository on GitHub

1. Go to **https://github.com/new**
2. Fill in details:
   - **Repository name**: `beyondchats-optimizer`
   - **Description**: "Automated SEO content optimizer with Laravel, React, and OpenAI integration"
   - **Visibility**: Public
   - **Do NOT** initialize with README (we already have one)
   - **Do NOT** add .gitignore (we already have one)

3. Click **"Create repository"**

You'll see instructions. Follow the next steps.

---

### Step 1.2: Connect Local Repository to GitHub

Run these commands in your terminal (PowerShell as Administrator):

```powershell
cd C:\Users\manoj\beyondchats-optimizer

# Add GitHub remote
git remote add origin https://github.com/itsmanojk/beyondchats-optimizer.git

# Rename branch to main (GitHub default)
git branch -M main

# Push code to GitHub
git push -u origin main
```

**Expected output:**
```
Enumerating objects: 12, done.
Counting objects: 100% (12/12), done.
Writing objects: 100% (12/12), ...
To https://github.com/itsmanojk/beyondchats-optimizer.git
 * [new branch]      main -> main
Branch 'main' set up to track remote branch 'main' from 'origin'.
```

✅ **Your code is now on GitHub!**

Verify: https://github.com/itsmanojk/beyondchats-optimizer

---

## PART 2: Deploy Frontend to Vercel 🚀

### Step 2.1: Create Vercel Account (You Already Have One ✓)

Visit: https://vercel.com

### Step 2.2: Install Vercel CLI

```powershell
npm install -g vercel
```

### Step 2.3: Login to Vercel

```powershell
vercel login
```

Follow the browser prompt to authorize.

### Step 2.4: Prepare Frontend for Vercel Deployment

First, let's ensure the frontend has proper structure:

```powershell
cd C:\Users\manoj\beyondchats-optimizer\frontend

# Check if package.json exists, if not create React app
# If it doesn't exist:
# npx create-react-app .
```

### Step 2.5: Update Frontend Environment for Production

Create `frontend/.env.production`:

```env
REACT_APP_API_URL=http://localhost:8000/api
REACT_APP_OPTIMIZER_URL=http://localhost:3001
```

*Note: We'll update these URLs after deploying backend.*

### Step 2.6: Deploy to Vercel

```powershell
cd C:\Users\manoj\beyondchats-optimizer\frontend

# Deploy to Vercel
vercel --prod
```

**Answer the prompts:**

```
Set up and deploy "frontend"? [y/N] → y
Which scope? → (select your account)
Link to existing project? [y/N] → N
What's your project's name? → beyondchats-optimizer-frontend
In which directory is your code located? → ./
Want to modify these settings? [y/N] → N
```

**Output will show:**
```
✓ Preview: https://beyondchats-optimizer-frontend-XXXXX.vercel.app
✓ Production: https://beyondchats-optimizer-frontend.vercel.app
```

✅ **Your frontend is now live on Vercel!**

Save this URL: `https://beyondchats-optimizer-frontend.vercel.app`

---

### Step 2.7: Update Backend/Optimizer URLs on Vercel (After Backend is Live)

1. Go to **https://vercel.com/dashboard**
2. Click your project: `beyondchats-optimizer-frontend`
3. Go to **Settings** → **Environment Variables**
4. Add/Update:
   ```
   REACT_APP_API_URL=https://your-backend-api-url.com/api
   REACT_APP_OPTIMIZER_URL=https://your-optimizer-url.com
   ```
5. Redeploy: Click **Deployments** → select latest → **Redeploy**

---

## PART 3: Setup Backend (Recommended: Railway or Heroku) 🚀

You have two options for backend deployment:

### ✅ Option A: Deploy Backend to Railway (Recommended - Free for 30 days)

#### A1. Create Railway Account
1. Go to **https://railway.app**
2. Sign up with GitHub (click "Deploy with GitHub")
3. Authorize Railway to access your repositories

#### A2. Create New Project
1. Go to **https://railway.app/dashboard**
2. Click **"New Project"** → **"Deploy from GitHub"**
3. Select repository: `itsmanojk/beyondchats-optimizer`
4. Select root directory: `/backend`
5. Click **"Deploy"**

#### A3. Add MySQL Database
1. In Railway dashboard, click **"Add"** (+ button)
2. Select **"MySQL"**
3. Click **"Deploy"**

#### A4. Set Environment Variables
1. Click your Laravel service in Railway
2. Go to **Variables**
3. Add:
   ```
   APP_ENV=production
   APP_DEBUG=false
   DB_CONNECTION=mysql
   DB_HOST=(Railway will provide)
   DB_PORT=3306
   DB_DATABASE=beyondchats
   DB_USERNAME=(Railway will provide)
   DB_PASSWORD=(Railway will provide)
   ```

#### A5. Get Your Backend URL
In Railway, click your service → **Settings** → copy the **Domains** URL

Example: `https://beyondchats-backend-prod.railway.app`

---

### 🟨 Option B: Deploy Backend to Heroku (Free but Limited)

#### B1. Create Heroku Account
1. Go to **https://www.heroku.com**
2. Sign up (free)

#### B2. Install Heroku CLI
```powershell
# Using Chocolatey
choco install heroku-cli

# Or download from: https://devcenter.heroku.com/articles/heroku-cli
```

#### B3. Login to Heroku
```powershell
heroku login
```

#### B4. Create Heroku App
```powershell
cd C:\Users\manoj\beyondchats-optimizer\backend

heroku create beyondchats-optimizer-api
```

#### B5. Add MySQL Database
```powershell
heroku addons:create cleardb:ignite -a beyondchats-optimizer-api
```

#### B6. Create Procfile
Create `backend/Procfile`:
```
web: vendor/bin/heroku-php-apache2 public/
```

#### B7. Deploy
```powershell
git push heroku main
heroku run php artisan migrate -a beyondchats-optimizer-api
```

Your backend URL: `https://beyondchats-optimizer-api.herokuapp.com`

---

## PART 4: Deploy NodeJS Optimizer Service 🚀

### Step 4.1: Create Account on Railway/Heroku

Same account as backend is fine.

### Step 4.2: Deploy Optimizer

#### Using Railway:
```powershell
cd C:\Users\manoj\beyondchats-optimizer\optimizer

# Create Procfile for Railway
echo 'web: npm start' | Out-File -Encoding UTF8 Procfile

git add Procfile
git commit -m "Add Procfile for Railway deployment"
git push origin main
```

Then on Railway:
1. Click **"Add"** → **"GitHub Repo"**
2. Select `/optimizer` directory
3. Set environment variables
4. Deploy

#### Using Heroku:
```powershell
cd C:\Users\manoj\beyondchats-optimizer\optimizer

# Create Procfile
echo 'web: npm start' | Out-File -Encoding UTF8 Procfile

# Add and commit
git add Procfile
git commit -m "Add Procfile for Heroku deployment"

# Push to Heroku
git push heroku main
```

---

## PART 5: Update All URLs After Deployment ✅

Once all three services are deployed, update the environment variables:

### Update Frontend URLs on Vercel

1. Go to **https://vercel.com/dashboard** → your project
2. Settings → Environment Variables
3. Update:
   ```
   REACT_APP_API_URL=https://your-backend-url.com/api
   REACT_APP_OPTIMIZER_URL=https://your-optimizer-url.com
   ```
4. Redeploy

### Update Backend CORS Settings

In `backend/.env` on production:
```env
FRONTEND_URL=https://beyondchats-optimizer-frontend.vercel.app
```

### Test All Services

```powershell
# Test Frontend
curl https://beyondchats-optimizer-frontend.vercel.app

# Test Backend
curl https://your-backend-url.com/api/articles

# Test Optimizer
curl https://your-optimizer-url.com/health
```

---

## 📝 Quick Reference - Commands to Run

### Push to GitHub
```powershell
cd C:\Users\manoj\beyondchats-optimizer
git remote add origin https://github.com/itsmanojk/beyondchats-optimizer.git
git branch -M main
git push -u origin main
```

### Deploy Frontend to Vercel
```powershell
cd C:\Users\manoj\beyondchats-optimizer\frontend
vercel --prod
```

### Deploy Backend (Railway)
1. Connect GitHub account to Railway
2. Select repository in Railway dashboard
3. Set environment variables
4. Deploy

### Deploy Optimizer (Railway)
Same as backend, but select `/optimizer` directory.

---

## 🔍 Troubleshooting

### Git Remote Already Exists
```powershell
git remote remove origin
git remote add origin https://github.com/itsmanojk/beyondchats-optimizer.git
```

### Vercel Login Issues
```powershell
vercel logout
vercel login
```

### Frontend Shows 404 on Routes
Add `vercel.json` in frontend root:
```json
{
  "rewrites": [
    { "source": "/(.*)", "destination": "/index.html" }
  ]
}
```

### Backend Database Connection Failed
- Check environment variables are set correctly
- Run migrations: `heroku run php artisan migrate -a your-app-name`

---

## 🎉 Final Verification Checklist

- ✅ Code pushed to GitHub: https://github.com/itsmanojk/beyondchats-optimizer
- ✅ Frontend live on Vercel: https://beyondchats-optimizer-frontend.vercel.app
- ✅ Backend live on Railway/Heroku: (your URL)
- ✅ Optimizer live on Railway/Heroku: (your URL)
- ✅ All environment variables set correctly
- ✅ Database migrations ran successfully
- ✅ API endpoints return 200 OK

---

## 📞 Next Steps

1. **Local Testing** - Test all three services locally first
2. **Backend Setup** - Set up database and environment variables
3. **Deploy Backend** - Push backend to production
4. **Update URLs** - Update all URLs in environment variables
5. **Final Testing** - Test all endpoints in production

See [SETUP_GUIDE.md](SETUP_GUIDE.md) for local setup instructions.

---

**Everything is ready to deploy! 🚀**
