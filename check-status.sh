#!/bin/bash

# Education Website - Status Check Script
echo "🔍 Checking Education Website Status..."

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

echo ""

# Check Node.js
print_status "Checking Node.js..."
if command -v node &> /dev/null; then
    NODE_VERSION=$(node --version)
    print_success "Node.js is installed: $NODE_VERSION"
else
    print_error "Node.js is not installed"
    echo "   Please install Node.js from: https://nodejs.org/"
fi

# Check npm
print_status "Checking npm..."
if command -v npm &> /dev/null; then
    NPM_VERSION=$(npm --version)
    print_success "npm is installed: $NPM_VERSION"
else
    print_error "npm is not installed"
fi

# Check MongoDB
print_status "Checking MongoDB..."
if command -v mongod &> /dev/null; then
    print_success "MongoDB is installed"
    
    # Check if MongoDB is running
    if pgrep -x "mongod" > /dev/null; then
        print_success "MongoDB service is running"
    else
        print_warning "MongoDB is installed but not running"
        echo "   Start with: brew services start mongodb-community (macOS)"
        echo "   Or: sudo systemctl start mongod (Linux)"
    fi
else
    print_warning "MongoDB is not installed"
    echo "   Please install MongoDB or use MongoDB Atlas"
    echo "   See MONGODB_SETUP.md for detailed instructions"
fi

# Get script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Check backend directory
print_status "Checking backend directory..."
if [ -d "$SCRIPT_DIR/backend" ]; then
    print_success "Backend directory exists"
    
    # Check package.json
    if [ -f "$SCRIPT_DIR/backend/package.json" ]; then
        print_success "Backend package.json exists"
    else
        print_error "Backend package.json not found"
    fi
    
    # Check node_modules
    if [ -d "$SCRIPT_DIR/backend/node_modules" ]; then
        print_success "Backend dependencies are installed"
    else
        print_warning "Backend dependencies not installed"
        echo "   Run: cd backend && npm install"
    fi
    
    # Check server.js
    if [ -f "$SCRIPT_DIR/backend/server.js" ]; then
        print_success "Backend server.js exists"
    else
        print_error "Backend server.js not found"
    fi
else
    print_error "Backend directory not found"
fi

# Check frontend files
print_status "Checking frontend files..."
FRONTEND_DIR="$SCRIPT_DIR/above-educational-bootstrap-responsive-template"
if [ -d "$FRONTEND_DIR" ]; then
    print_success "Frontend directory exists"
    
    # Check key files
    for file in index.html courses.html portfolio.html contact.html; do
        if [ -f "$FRONTEND_DIR/$file" ]; then
            print_success "$file exists"
        else
            print_error "$file not found"
        fi
    done
else
    print_error "Frontend directory not found: $FRONTEND_DIR"
fi

# Check if backend server is running
print_status "Checking backend server..."
if curl -s http://localhost:3000/api/health > /dev/null 2>&1; then
    print_success "Backend server is running at http://localhost:3000"
    
    # Test API endpoints
    echo ""
    print_status "Testing API endpoints..."
    
    # Health check
    HEALTH_RESPONSE=$(curl -s http://localhost:3000/api/health)
    if echo "$HEALTH_RESPONSE" | grep -q "OK"; then
        print_success "Health check API working"
    else
        print_warning "Health check API not responding properly"
    fi
    
    # Courses API
    if curl -s http://localhost:3000/api/courses > /dev/null 2>&1; then
        print_success "Courses API accessible"
    else
        print_warning "Courses API not accessible (MongoDB may not be running)"
    fi
    
else
    print_warning "Backend server is not running"
    echo "   Start with: cd backend && npm run dev"
fi

# Check MongoDB connection (if MongoDB is available)
print_status "Checking MongoDB connection..."
if command -v mongosh &> /dev/null; then
    if mongosh --eval "db.adminCommand('ping')" --quiet > /dev/null 2>&1; then
        print_success "MongoDB connection successful"
        
        # Check if database exists
        DB_EXISTS=$(mongosh --eval "db.getMongo().getDB('education_website').stats().ok" --quiet 2>/dev/null)
        if [ "$DB_EXISTS" = "1" ]; then
            print_success "Education website database exists"
            
            # Check collections
            COLLECTIONS=$(mongosh education_website --eval "db.getCollectionNames()" --quiet 2>/dev/null)
            if echo "$COLLECTIONS" | grep -q "courses"; then
                print_success "Sample data appears to be loaded"
            else
                print_warning "Database exists but no sample data found"
                echo "   Run: cd backend && node scripts/seedData.js"
            fi
        else
            print_warning "Education website database does not exist"
            echo "   Run: cd backend && node scripts/seedData.js"
        fi
    else
        print_warning "MongoDB connection failed"
    fi
elif command -v mongo &> /dev/null; then
    # Fallback for older MongoDB versions
    if mongo --eval "db.adminCommand('ping')" --quiet > /dev/null 2>&1; then
        print_success "MongoDB connection successful (legacy client)"
    else
        print_warning "MongoDB connection failed (legacy client)"
    fi
else
    print_warning "MongoDB client not found (mongosh or mongo)"
fi

echo ""
print_status "📋 Summary and Next Steps:"

# Provide recommendations
if ! command -v node &> /dev/null; then
    echo "   1. ❌ Install Node.js first: https://nodejs.org/"
elif ! command -v mongod &> /dev/null; then
    echo "   1. ❌ Install MongoDB or use MongoDB Atlas (see MONGODB_SETUP.md)"
elif ! pgrep -x "mongod" > /dev/null; then
    echo "   1. ⚠️  Start MongoDB service"
elif ! curl -s http://localhost:3000/api/health > /dev/null 2>&1; then
    echo "   1. ⚠️  Start backend server: cd backend && npm run dev"
    echo "   2. ⚠️  Initialize database: cd backend && node scripts/seedData.js"
else
    echo "   1. ✅ System is ready!"
    echo "   2. 🚀 Open frontend in a web server (e.g., Live Server in VS Code)"
    echo "   3. 🌐 Visit: http://localhost:8000/above-educational-bootstrap-responsive-template/"
fi

echo ""
echo "🔧 Quick Commands:"
echo "   Check status: ./check-status.sh"
echo "   Start simple: ./start-simple.sh"
echo "   Start full:   ./start.sh (after MongoDB setup)"
echo "   Setup MongoDB: See MONGODB_SETUP.md"
