#!/bin/bash

# CreditSea Setup Script
# This script helps set up the project with MongoDB

echo "🏗️  CreditSea Setup"
echo "===================="
echo ""

# Check if MongoDB is installed (macOS)
if command -v mongod &> /dev/null; then
    echo "✅ MongoDB is installed"
    
    # Check if MongoDB is running
    if pgrep -x "mongod" > /dev/null; then
        echo "✅ MongoDB is running"
    else
        echo "⚠️  MongoDB is not running"
        echo "   Starting MongoDB..."
        if command -v brew &> /dev/null; then
            brew services start mongodb-community 2>/dev/null || mongod --fork --dbpath=/usr/local/var/mongodb --logpath=/usr/local/var/log/mongodb/mongo.log
        else
            echo "   Please start MongoDB manually: mongod"
        fi
    fi
else
    echo "❌ MongoDB not found"
    echo ""
    echo "Options:"
    echo "1. Install MongoDB locally (macOS):"
    echo "   brew tap mongodb/brew"
    echo "   brew install mongodb-community"
    echo "   brew services start mongodb-community"
    echo ""
    echo "2. Use MongoDB Atlas (cloud):"
    echo "   - Sign up at https://www.mongodb.com/cloud/atlas"
    echo "   - Create a free cluster"
    echo "   - Get connection string"
    echo "   - Create backend/.env with: MONGO_URI=your_connection_string"
    echo ""
    read -p "Press Enter when MongoDB is ready..."
fi

echo ""
echo "📦 Installing dependencies..."
echo ""

# Install backend dependencies
echo "Installing backend..."
cd backend
npm install
cd ..

# Install frontend dependencies
echo "Installing frontend..."
cd frontend
npm install
cd ..

echo ""
echo "✅ Setup complete!"
echo ""
echo "🚀 To start the application:"
echo ""
echo "Terminal 1 (Backend):"
echo "  cd backend"
echo "  npm run dev"
echo ""
echo "Terminal 2 (Frontend):"
echo "  cd frontend"
echo "  npm start"
echo ""
echo "Then open http://localhost:3000 in your browser"
echo ""
