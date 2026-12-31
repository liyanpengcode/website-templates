#!/bin/bash

# Education Website - Simplified Setup Script (without MongoDB)
echo "🚀 Starting Education Website Setup (Simplified)..."

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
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

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    print_error "Node.js is not installed. Please install Node.js first."
    echo "Visit: https://nodejs.org/"
    exit 1
fi

# Navigate to backend directory
print_status "Setting up backend..."
cd "$(dirname "$0")/backend" || {
    print_error "Cannot find backend directory. Please run this script from the project root."
    exit 1
}

# Install backend dependencies
if [ ! -d "node_modules" ]; then
    print_status "Installing backend dependencies..."
    npm install
    if [ $? -eq 0 ]; then
        print_success "Backend dependencies installed successfully"
    else
        print_error "Failed to install backend dependencies"
        exit 1
    fi
else
    print_success "Backend dependencies already installed"
fi

# Create uploads directory
mkdir -p uploads
print_success "Created uploads directory"

print_warning "MongoDB is not running. The backend will start but won't be able to connect to the database."
print_warning "To use the full functionality, please:"
echo "1. Install MongoDB: https://docs.mongodb.com/manual/installation/"
echo "2. Start MongoDB service"
echo "3. Run the database initialization script: node scripts/seedData.js"

# Start backend server
print_status "Starting backend server..."
print_warning "Note: Backend will start but database operations will fail until MongoDB is running."

npm run dev &
BACKEND_PID=$!
print_success "Backend server started (PID: $BACKEND_PID)"

# Wait a moment for server to start
sleep 3

# Check if backend is running
if curl -s http://localhost:3000/api/health > /dev/null; then
    print_success "Backend API is running at http://localhost:3000"
    print_warning "Database operations will fail until MongoDB is started"
else
    print_error "Backend API is not responding"
fi

# Navigate back to root directory
cd "$(dirname "$0")"

print_success "🎉 Setup completed (simplified mode)!"
echo ""
echo "📋 Current Status:"
echo "✅ Backend API is running at: http://localhost:3000"
echo "⚠️  MongoDB is not running - database operations will fail"
echo ""
echo "📋 To complete the setup:"
echo "1. Install MongoDB: https://docs.mongodb.com/manual/installation/"
echo "2. Start MongoDB service:"
echo "   - macOS: brew services start mongodb-community"
echo "   - Linux: sudo systemctl start mongod"
echo "   - Windows: net start MongoDB"
echo "3. Initialize database: cd backend && node scripts/seedData.js"
echo "4. Open your frontend files in a web server"
echo ""
echo "🔧 API Endpoints (will work after MongoDB is running):"
echo "   Health Check: http://localhost:3000/api/health"
echo "   Courses: http://localhost:3000/api/courses"
echo "   Portfolio: http://localhost:3000/api/portfolio"
echo "   Contact: http://localhost:3000/api/contact"
echo "   Slides: http://localhost:3000/api/slides"
echo "   Testimonials: http://localhost:3000/api/testimonials"
echo ""
echo "🛑 To stop the backend server, run:"
echo "   kill $BACKEND_PID"
echo "   Or press Ctrl+C"
echo ""
echo "📚 For more information, check the backend/README.md file"

# Keep script running to maintain backend process
wait $BACKEND_PID
