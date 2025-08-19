#!/bin/bash

echo "🚀 Starting My Next.js Blog Application"
echo "========================================"

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js 16.8 or later."
    exit 1
fi

# Check Node.js version
NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 16 ]; then
    echo "❌ Node.js version 16.8 or later is required. Current version: $(node -v)"
    exit 1
fi

echo "✅ Node.js version: $(node -v)"

# Install dependencies if node_modules doesn't exist
if [ ! -d "node_modules" ]; then
    echo "📦 Installing dependencies..."
    npm install
    if [ $? -ne 0 ]; then
        echo "❌ Failed to install dependencies"
        exit 1
    fi
    echo "✅ Dependencies installed successfully"
else
    echo "✅ Dependencies already installed"
fi

# Create .env.local from env.local if it doesn't exist
if [ ! -f ".env.local" ] && [ -f "env.local" ]; then
    echo "🔧 Setting up environment variables..."
    cp env.local .env.local
    echo "✅ Environment variables configured"
fi

echo ""
echo "🎯 Project is ready!"
echo "==================="
echo "📱 Available commands:"
echo "   npm run dev     - Start development server"
echo "   npm run build   - Build for production"
echo "   npm run start   - Start production server"
echo "   npm run lint    - Run ESLint"
echo ""
echo "🌐 Start the development server:"
echo "   npm run dev"
echo ""
echo "🔗 Open http://localhost:3000 in your browser"
echo ""
echo "📚 Check README.md for more information"
