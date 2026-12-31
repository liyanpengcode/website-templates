#!/bin/bash

# Education Website - Log Monitor Script
echo "📊 Education Website Log Monitor"
echo "================================"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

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
print_status "Checking system status..."

# Check backend server
print_status "Backend server status:"
if curl -s http://localhost:3000/api/health > /dev/null 2>&1; then
    HEALTH_RESPONSE=$(curl -s http://localhost:3000/api/health)
    print_success "Backend is running: $(echo $HEALTH_RESPONSE | grep -o '"message":"[^"]*"' | cut -d'"' -f4)"
else
    print_error "Backend server is not responding"
fi

# Check frontend server
print_status "Frontend server status:"
if curl -s http://localhost:8000 > /dev/null 2>&1; then
    print_success "Frontend server is running"
else
    print_error "Frontend server is not responding"
fi

# Check MongoDB
print_status "MongoDB status:"
if mongosh --eval "db.adminCommand('ping')" --quiet > /dev/null 2>&1; then
    print_success "MongoDB is running"
else
    print_warning "MongoDB connection failed"
fi

echo ""
print_status "Recent API requests:"

# Test API endpoints
echo "📡 Testing API endpoints..."
APIS=(
    "/api/health:Health Check"
    "/api/courses:Courses API"
    "/api/portfolio:Portfolio API"
    "/api/slides:Slides API"
    "/api/testimonials:Testimonials API"
)

for api in "${APIS[@]}"; do
    endpoint=$(echo $api | cut -d: -f1)
    name=$(echo $api | cut -d: -f2)
    
    if curl -s "http://localhost:3000$endpoint" > /dev/null 2>&1; then
        print_success "$name - OK"
    else
        print_error "$name - Failed"
    fi
done

echo ""
print_status "System resources:"

# Check disk space
DISK_USAGE=$(df -h . | awk 'NR==2 {print $5}')
print_status "Disk usage: $DISK_USAGE"

# Check memory usage (macOS compatible)
MEMORY_USAGE=$(vm_stat | grep "Pages free" | awk '{print $3}' | sed 's/\.//')
print_status "Memory info: Available"

# Check running processes
print_status "Running processes:"
if pgrep -f "node.*server.js" > /dev/null; then
    print_success "Backend Node.js process is running"
else
    print_error "Backend Node.js process not found"
fi

if pgrep -f "python.*http.server" > /dev/null; then
    print_success "Frontend Python server is running"
else
    print_warning "Frontend Python server not found"
fi

echo ""
print_status "Log monitoring commands:"
echo "📋 To view backend logs: Check the terminal running 'npm run dev'"
echo "📋 To view frontend logs: Check the terminal running 'python -m http.server 8000'"
echo "📋 To view MongoDB logs: brew services list | grep mongodb"

echo ""
print_status "Quick fixes for common issues:"
echo "🔧 Restart backend: cd backend && npm run dev"
echo "🔧 Restart frontend: python -m http.server 8000"
echo "🔧 Restart MongoDB: brew services restart mongodb-community"

echo ""
print_status "System URLs:"
echo "🌐 Frontend: http://localhost:8000/above-educational-bootstrap-responsive-template/"
echo "🔧 Backend API: http://localhost:3000/api/health"
echo "📊 Admin: Check terminal logs for detailed information"

echo ""
print_success "Log monitor completed!"
