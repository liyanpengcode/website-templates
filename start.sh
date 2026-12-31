#!/bin/bash

# Education Website - Full Stack Setup Script
echo "🚀 Starting Education Website Setup..."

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

# Check if MongoDB is installed
if ! command -v mongod &> /dev/null; then
    print_warning "MongoDB is not installed or not in PATH."
    print_warning "Please install MongoDB or make sure it's running."
    echo "Visit: https://docs.mongodb.com/manual/installation/"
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

# Check if MongoDB is running
print_status "Checking MongoDB connection..."
if pgrep -x "mongod" > /dev/null; then
    print_success "MongoDB is running"
else
    print_warning "MongoDB is not running. Starting MongoDB..."
    # Try to start MongoDB (this might require sudo on some systems)
    if command -v brew &> /dev/null; then
        brew services start mongodb-community 2>/dev/null || brew services start mongodb 2>/dev/null
    fi
fi

# Initialize database with sample data
print_status "Initializing database with sample data..."
node scripts/seedData.js
if [ $? -eq 0 ]; then
    print_success "Database initialized with sample data"
else
    print_warning "Failed to initialize database. You can run it manually later with: node scripts/seedData.js"
fi

# Start backend server in background
print_status "Starting backend server..."
npm run dev &
BACKEND_PID=$!
print_success "Backend server started (PID: $BACKEND_PID)"

# Wait a moment for server to start
sleep 3

# Check if backend is running
if curl -s http://localhost:3000/api/health > /dev/null; then
    print_success "Backend API is running at http://localhost:3000"
else
    print_error "Backend API is not responding"
fi

# Navigate back to root directory
cd "$(dirname "$0")"

print_success "🎉 Setup completed successfully!"
echo ""
echo "📋 Next Steps:"
echo "1. Backend API is running at: http://localhost:3000"
echo "2. Open your frontend files in a web server (e.g., Live Server in VS Code)"
echo "3. Or use Python's built-in server:"
echo "   python -m http.server 8000"
echo "   Then visit: http://localhost:8000/above-educational-bootstrap-responsive-template/"
echo ""
echo "🔧 API Endpoints:"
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
