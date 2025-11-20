#!/bin/bash

# SIQ-AI 3.0 - Quick Deploy Script
# Bu script ilovani turli platformalarga deploy qilishga yordam beradi

echo "🚀 SIQ-AI 3.0 Deploy Script"
echo "================================"
echo ""

# Check if we're in the right directory
if [ ! -f "index.html" ]; then
    echo "❌ Xato: index.html topilmadi!"
    echo "Iltimos, siq-ai-pwa papkasida ishlating"
    exit 1
fi

echo "✅ Fayllar topildi"
echo ""

# Menu
echo "Qaysi platformaga deploy qilmoqchisiz?"
echo ""
echo "1) GitHub Pages"
echo "2) Netlify (ZIP yaratish)"
echo "3) Vercel"
echo "4) Hammasi uchun tayyorlash"
echo "5) Bekor qilish"
echo ""
read -p "Tanlang (1-5): " choice

case $choice in
    1)
        echo ""
        echo "📦 GitHub Pages uchun tayyorlanmoqda..."
        
        # Initialize git if not already
        if [ ! -d ".git" ]; then
            git init
            git config user.name "SIQ-AI"
            git config user.email "siq@example.com"
        fi
        
        # Add and commit
        git add .
        git commit -m "Deploy: SIQ-AI 3.0" -a
        
        echo ""
        echo "✅ Git tayyor!"
        echo ""
        echo "📝 Keyingi qadamlar:"
        echo "1. GitHub'da yangi repository yarating: https://github.com/new"
        echo "2. Quyidagi buyruqlarni bajaring:"
        echo ""
        echo "   git remote add origin https://github.com/USERNAME/siq-ai-pwa.git"
        echo "   git branch -M main"
        echo "   git push -u origin main"
        echo ""
        echo "3. GitHub Settings > Pages > Source: main branch"
        echo ""
        ;;
    
    2)
        echo ""
        echo "📦 Netlify uchun ZIP yaratilmoqda..."
        
        # Remove test files
        rm -f test.html
        
        # Create ZIP
        cd ..
        zip -r siq-ai-pwa-deploy.zip siq-ai-pwa -x "*.git*" "*.swp" "*test.html" "*deploy.sh"
        
        echo ""
        echo "✅ ZIP tayyor: siq-ai-pwa-deploy.zip"
        echo ""
        echo "📝 Keyingi qadamlar:"
        echo "1. https://app.netlify.com/drop ga kiring"
        echo "2. siq-ai-pwa-deploy.zip faylini tortib tashlang"
        echo "3. 30 sekund kuting - havola tayyor!"
        echo ""
        ;;
    
    3)
        echo ""
        echo "📦 Vercel uchun tayyorlanmoqda..."
        
        # Create vercel.json
        cat > vercel.json << 'EOF'
{
  "version": 2,
  "routes": [
    {
      "src": "/sw.js",
      "headers": {
        "cache-control": "public, max-age=0, must-revalidate",
        "service-worker-allowed": "/"
      }
    },
    {
      "src": "/(.*)",
      "dest": "/$1"
    }
  ]
}
EOF
        
        echo ""
        echo "✅ Vercel config tayyor!"
        echo ""
        echo "📝 Keyingi qadamlar:"
        echo "1. https://vercel.com ga kiring"
        echo "2. 'Add New' > 'Project' bosing"
        echo "3. GitHub repository'ni import qiling"
        echo "4. 'Deploy' bosing"
        echo ""
        ;;
    
    4)
        echo ""
        echo "📦 Barcha platformalar uchun tayyorlanmoqda..."
        
        # Git
        if [ ! -d ".git" ]; then
            git init
            git config user.name "SIQ-AI"
            git config user.email "siq@example.com"
        fi
        git add .
        git commit -m "Deploy: SIQ-AI 3.0" -a
        
        # ZIP
        rm -f test.html
        cd ..
        zip -r siq-ai-pwa-deploy.zip siq-ai-pwa -x "*.git*" "*.swp" "*test.html" "*deploy.sh"
        cd siq-ai-pwa
        
        # Vercel config
        cat > vercel.json << 'EOF'
{
  "version": 2,
  "routes": [
    {
      "src": "/sw.js",
      "headers": {
        "cache-control": "public, max-age=0, must-revalidate",
        "service-worker-allowed": "/"
      }
    },
    {
      "src": "/(.*)",
      "dest": "/$1"
    }
  ]
}
EOF
        
        echo ""
        echo "✅ Hammasi tayyor!"
        echo ""
        echo "📦 Sizda endi:"
        echo "  - Git repository (GitHub Pages uchun)"
        echo "  - ZIP fayl (Netlify uchun)"
        echo "  - Vercel config (Vercel uchun)"
        echo ""
        echo "📖 DEPLOY.md faylida batafsil qo'llanma bor"
        echo ""
        ;;
    
    5)
        echo ""
        echo "❌ Bekor qilindi"
        exit 0
        ;;
    
    *)
        echo ""
        echo "❌ Noto'g'ri tanlov!"
        exit 1
        ;;
esac

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ Deploy tayyor!"
echo "📖 DEPLOY.md faylida batafsil qo'llanma bor"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
