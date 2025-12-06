# 🚀 Vercel Deployment Guide - ExerciseDB + ExerMap

Complete guide to deploying both the API and frontend to Vercel.

---

## 📋 Prerequisites

1. **Vercel Account** - Sign up at https://vercel.com
2. **Vercel CLI** - Install globally:
   ```bash
   npm install -g vercel
   ```
3. **Git Repository** - Your code should be committed (already done ✅)

---

## 🔧 Part 1: Deploy the API (Backend)

Your ExerciseDB API is already configured for Vercel! Here's how to deploy it:

### Option A: Deploy via Vercel CLI (Recommended)

1. **Navigate to project root:**
   ```bash
   cd /home/user/exercise-db
   ```

2. **Build the project:**
   ```bash
   bun run build
   ```

3. **Login to Vercel:**
   ```bash
   vercel login
   ```

4. **Deploy to production:**
   ```bash
   vercel --prod
   ```

5. **Follow the prompts:**
   ```
   ? Set up and deploy "~/exercise-db"? [Y/n] Y
   ? Which scope do you want to deploy to? [Your Account]
   ? Link to existing project? [y/N] N
   ? What's your project's name? exercisedb-api
   ? In which directory is your code located? ./
   ```

6. **Note your API URL:**
   ```
   ✅ Production: https://exercisedb-api.vercel.app
   ```

   **SAVE THIS URL!** You'll need it for the frontend.

### Option B: Deploy via GitHub (Alternative)

1. Push your code to GitHub
2. Go to https://vercel.com/new
3. Import your GitHub repository
4. Vercel will auto-detect the configuration
5. Click "Deploy"

### ✅ Verify API is Working

Once deployed, test these endpoints:

```bash
# Get all muscles
curl https://your-api-url.vercel.app/api/v1/muscles

# Get exercises for chest
curl https://your-api-url.vercel.app/api/v1/muscles/chest/exercises?limit=5

# API docs
https://your-api-url.vercel.app/docs
```

If you see JSON responses, your API is live! 🎉

---

## 🎨 Part 2: Deploy the Frontend (ExerMap)

Now let's deploy the muscle-explorer frontend.

### Step 1: Create Vercel Configuration

Create a `vercel.json` file in the frontend directory:

```bash
cd apps/muscle-explorer
```

Create `vercel.json`:
```json
{
  "buildCommand": "npm run build",
  "outputDirectory": "dist",
  "framework": "vite",
  "rewrites": [
    {
      "source": "/(.*)",
      "destination": "/index.html"
    }
  ]
}
```

### Step 2: Update Environment Variable

Update the `.env` file with your production API URL:

```env
VITE_API_BASE=https://your-api-url.vercel.app/api/v1
```

**IMPORTANT:** Replace `your-api-url` with your actual API URL from Part 1!

### Step 3: Deploy the Frontend

1. **Navigate to frontend directory:**
   ```bash
   cd /home/user/exercise-db/apps/muscle-explorer
   ```

2. **Deploy to Vercel:**
   ```bash
   vercel --prod
   ```

3. **Follow the prompts:**
   ```
   ? Set up and deploy "~/exercise-db/apps/muscle-explorer"? [Y/n] Y
   ? Which scope do you want to deploy to? [Your Account]
   ? Link to existing project? [y/N] N
   ? What's your project's name? exermap
   ? In which directory is your code located? ./
   ```

4. **Set environment variable in Vercel:**
   - Go to your Vercel dashboard
   - Select the "exermap" project
   - Go to Settings → Environment Variables
   - Add: `VITE_API_BASE` = `https://your-api-url.vercel.app/api/v1`
   - Redeploy

### Step 4: Redeploy with Environment Variable

```bash
vercel --prod
```

### ✅ Your App is Live!

```
Frontend: https://exermap.vercel.app
API: https://exercisedb-api.vercel.app
```

---

## 🔗 Alternative: Single Vercel Project (Monorepo)

If you want both API and frontend in one Vercel project:

### Step 1: Create Root Vercel Config

Update `/home/user/exercise-db/vercel.json`:

```json
{
  "$schema": "https://openapi.vercel.sh/vercel.json",
  "rewrites": [
    { "source": "/api/(.*)", "destination": "/api" },
    { "source": "/(.*)", "destination": "/apps/muscle-explorer/$1" }
  ],
  "regions": ["sfo1"],
  "builds": [
    {
      "src": "apps/muscle-explorer/package.json",
      "use": "@vercel/static-build",
      "config": {
        "distDir": "apps/muscle-explorer/dist"
      }
    }
  ]
}
```

### Step 2: Deploy from Root

```bash
cd /home/user/exercise-db
vercel --prod
```

This deploys everything as one project:
- API at `/api/*`
- Frontend at `/*`

---

## ⚙️ Environment Variables

### API Environment Variables (if needed)

If your API needs environment variables, set them in Vercel Dashboard:

```
Settings → Environment Variables → Add
```

Common variables:
- `NODE_ENV=production`
- Any API keys or secrets

### Frontend Environment Variables

**Required:**
```
VITE_API_BASE=https://your-api-url.vercel.app/api/v1
```

**Optional:**
```
VITE_APP_NAME=ExerMap
VITE_ENABLE_ANALYTICS=true
```

---

## 🐛 Troubleshooting

### API Issues

**Problem:** API returns 404

**Solution:**
- Check `vercel.json` in root has correct rewrites
- Verify `bun run build` completed successfully
- Check Vercel build logs

**Problem:** CORS errors

**Solution:**
- Verify `vercel.json` has CORS headers (already configured ✅)
- Check API URL in frontend `.env` is correct

### Frontend Issues

**Problem:** Blank page after deployment

**Solution:**
- Check browser console for errors
- Verify build completed: `npm run build` locally first
- Check Vercel build logs

**Problem:** API calls failing

**Solution:**
- Verify `VITE_API_BASE` environment variable is set in Vercel
- Check API is actually deployed and responding
- Test API URL directly in browser: `https://your-api.vercel.app/api/v1/muscles`

**Problem:** Fonts not loading

**Solution:**
- Fonts are loaded from Google Fonts CDN - should work automatically
- Check network tab in browser DevTools

---

## 🔄 Updating Your Deployment

### Update API

```bash
cd /home/user/exercise-db
git pull
bun run build
vercel --prod
```

### Update Frontend

```bash
cd /home/user/exercise-db/apps/muscle-explorer
git pull
vercel --prod
```

### Automatic Deployments

Connect your GitHub repo to Vercel for automatic deployments:

1. Go to Vercel Dashboard
2. Import your GitHub repository
3. Every push to `main` branch auto-deploys!

---

## 📊 Custom Domain (Optional)

### Add Custom Domain to API

1. Go to Vercel Dashboard → API Project
2. Settings → Domains
3. Add domain: `api.yourdomain.com`
4. Update DNS records as instructed

### Add Custom Domain to Frontend

1. Go to Vercel Dashboard → Frontend Project
2. Settings → Domains
3. Add domain: `exermap.yourdomain.com` or `yourdomain.com`
4. Update frontend env: `VITE_API_BASE=https://api.yourdomain.com/api/v1`

---

## ✅ Deployment Checklist

### Before Deploying API:
- [ ] Code is committed to git
- [ ] `bun run build` works locally
- [ ] `vercel.json` exists in root
- [ ] CORS headers are configured

### Before Deploying Frontend:
- [ ] API is deployed and URL is known
- [ ] `.env` has correct `VITE_API_BASE`
- [ ] `npm run build` works locally
- [ ] `vercel.json` exists in `apps/muscle-explorer/`

### After Deployment:
- [ ] Test API endpoints
- [ ] Test frontend loads
- [ ] Click muscles and verify exercises load
- [ ] Check browser console for errors
- [ ] Test on mobile device

---

## 🎯 Quick Commands Reference

```bash
# Deploy API
cd /home/user/exercise-db
bun run build
vercel --prod

# Deploy Frontend
cd /home/user/exercise-db/apps/muscle-explorer
vercel --prod

# Check deployment status
vercel ls

# View logs
vercel logs [deployment-url]

# Remove deployment
vercel rm [project-name]
```

---

## 📱 Expected URLs

After successful deployment:

```
API Production:  https://exercisedb-api-[hash].vercel.app
Frontend Production: https://exermap-[hash].vercel.app

# Or with custom domains:
API: https://api.yourdomain.com
Frontend: https://exermap.yourdomain.com
```

---

## 💡 Pro Tips

1. **Use Environment Variables** - Never hardcode API URLs
2. **Enable Analytics** - Vercel provides free analytics
3. **Set up GitHub Integration** - Auto-deploy on push
4. **Use Preview Deployments** - Test before production
5. **Monitor Performance** - Check Vercel dashboard regularly

---

## 🆘 Need Help?

- **Vercel Docs:** https://vercel.com/docs
- **Vercel Discord:** https://vercel.com/discord
- **Check Build Logs:** Vercel Dashboard → Deployments → Click deployment → View logs

---

**You're ready to deploy! 🚀**

Follow Part 1 → Part 2, and your cyberpunk muscle explorer will be live on the internet! 🔮⚡
