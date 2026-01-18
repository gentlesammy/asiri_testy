#!/bin/bash
set -e

echo "======================================"
echo "🚀 Starting Laravel 12 Deployment"
echo "======================================"

# Navigate to project directory
cd $DEPLOYMENT_PATH

echo ""
echo "📦 Pulling latest code from GitHub..."
git pull origin main

echo ""
echo "🔧 Installing/Updating Composer dependencies..."
composer install --no-dev --optimize-autoloader --no-interaction --prefer-dist

echo ""
echo "📝 Installing/Updating NPM dependencies..."
npm install --production

echo ""
echo "🎨 Building Livewire & Vite assets..."
npm run build

echo ""
echo "🗄️  Running database migrations..."
php artisan migrate --force

echo ""
echo "🧹 Clearing all caches..."
php artisan cache:clear
php artisan config:clear
php artisan route:clear
php artisan view:clear

echo ""
echo "⚡ Optimizing application..."
php artisan config:cache
php artisan route:cache
php artisan view:cache
php artisan event:cache

echo ""
echo "🔄 Clearing Livewire temporary files..."
php artisan livewire:configure
php artisan livewire:publish --force

echo ""
echo "📁 Setting correct permissions..."
chmod -R 755 storage bootstrap/cache
chmod -R 775 storage/logs storage/framework storage/app
find storage -type f -exec chmod 664 {} \;
find bootstrap/cache -type f -exec chmod 664 {} \;

echo ""
echo "🔗 Linking storage..."
php artisan storage:link

echo ""
echo "🧪 Running optimizations..."
php artisan optimize

echo ""
echo "======================================"
echo "✅ Deployment completed successfully!"
echo "======================================"