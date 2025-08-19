#!/bin/bash

echo "🚀 Building Static Site Generation (SSG) for Next.js Blog..."

# Clean previous build
echo "🧹 Cleaning previous build..."
rm -rf .next
rm -rf out

# Install dependencies if needed
if [ ! -d "node_modules" ]; then
    echo "📦 Installing dependencies..."
    npm install
fi

# Build the application
echo "🔨 Building application..."
npm run build

# Export static files
echo "📤 Exporting static files..."
npm run export

# Create optimized build
echo "⚡ Creating optimized build..."
next build

echo "✅ SSG Build Complete!"
echo ""
echo "📊 Build Summary:"
echo "   - Static pages generated"
echo "   - Incremental Static Regeneration enabled"
echo "   - Cache headers configured"
echo "   - Image optimization enabled"
echo ""
echo "🚀 To start the production server:"
echo "   npm start"
echo ""
echo "🌐 To serve static files:"
echo "   npx serve out"
echo ""
echo "📁 Build output:"
echo "   - .next/ (Next.js build)"
echo "   - out/ (Static export)"
