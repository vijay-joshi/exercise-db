#!/bin/bash

# 🚀 ExerMap + API Deployment Script for Vercel
# This script helps you deploy both the API and frontend to Vercel

set -e  # Exit on error

echo "🔮 ExerMap Deployment Helper"
echo "=============================="
echo ""

# Check if vercel CLI is installed
if ! command -v vercel &> /dev/null; then
    echo "❌ Vercel CLI not found!"
    echo "📦 Install it with: npm install -g vercel"
    exit 1
fi

echo "✅ Vercel CLI found"
echo ""

# Ask which deployment method
echo "Choose deployment method:"
echo "1) Deploy API and Frontend separately (Recommended)"
echo "2) Deploy as monorepo (single project)"
echo ""
read -p "Enter choice (1 or 2): " choice

if [ "$choice" == "1" ]; then
    echo ""
    echo "🔧 STEP 1: Deploy API"
    echo "===================="

    # Build API
    echo "Building API..."
    if command -v bun &> /dev/null; then
        bun run build
    else
        echo "⚠️  Bun not found. Please install Bun or build manually."
        echo "Install: curl -fsSL https://bun.sh/install | bash"
        exit 1
    fi

    # Deploy API
    echo ""
    echo "Deploying API to Vercel..."
    vercel --prod

    echo ""
    echo "📝 IMPORTANT: Copy your API URL from above!"
    read -p "Enter your API URL (e.g., https://exercisedb-api.vercel.app): " API_URL

    # Validate API URL
    if [ -z "$API_URL" ]; then
        echo "❌ API URL cannot be empty!"
        exit 1
    fi

    echo ""
    echo "🎨 STEP 2: Deploy Frontend"
    echo "=========================="

    # Update frontend .env
    cd apps/muscle-explorer
    echo "VITE_API_BASE=${API_URL}/api/v1" > .env.production
    echo "✅ Created .env.production with API URL"

    # Build frontend
    echo "Building frontend..."
    npm run build

    # Deploy frontend
    echo ""
    echo "Deploying frontend to Vercel..."
    vercel --prod

    echo ""
    echo "⚠️  IMPORTANT: Set environment variable in Vercel Dashboard"
    echo "1. Go to https://vercel.com/dashboard"
    echo "2. Click your 'exermap' project"
    echo "3. Settings → Environment Variables"
    echo "4. Add: VITE_API_BASE = ${API_URL}/api/v1"
    echo "5. Redeploy: vercel --prod"

elif [ "$choice" == "2" ]; then
    echo ""
    echo "🔧 Deploying as Monorepo"
    echo "========================"

    # Build API
    echo "Building API..."
    if command -v bun &> /dev/null; then
        bun run build
    else
        echo "⚠️  Bun not found. Please install Bun or build manually."
        exit 1
    fi

    # Build frontend
    echo "Building frontend..."
    cd apps/muscle-explorer
    npm run build
    cd ../..

    # Deploy from root
    echo ""
    echo "Deploying to Vercel..."
    vercel --prod

    echo ""
    echo "✅ Deployed! Your app will be available at:"
    echo "   API: https://your-project.vercel.app/api/v1/*"
    echo "   Frontend: https://your-project.vercel.app/*"

else
    echo "❌ Invalid choice!"
    exit 1
fi

echo ""
echo "🎉 Deployment Complete!"
echo ""
echo "📋 Next Steps:"
echo "1. Test your API: curl https://your-api-url.vercel.app/api/v1/muscles"
echo "2. Test your frontend: Open in browser"
echo "3. Click a muscle and verify exercises load!"
echo ""
echo "Need help? Check DEPLOYMENT-GUIDE.md"
