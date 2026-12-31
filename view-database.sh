#!/bin/bash

# Education Website - Database Viewer Script
echo "📊 Education Website Database Viewer"
echo "===================================="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m'

print_header() {
    echo -e "${CYAN}$1${NC}"
}

print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

# Function to show database stats
show_database_stats() {
    print_header "\n📈 Database Statistics"
    
    # Get collection counts
    CONTACTS_COUNT=$(mongosh education_website --quiet --eval "db.contacts.countDocuments()")
    COURSES_COUNT=$(mongosh education_website --quiet --eval "db.courses.countDocuments()")
    PORTFOLIO_COUNT=$(mongosh education_website --quiet --eval "db.portfolios.countDocuments()")
    SLIDES_COUNT=$(mongosh education_website --quiet --eval "db.slides.countDocuments()")
    TESTIMONIALS_COUNT=$(mongosh education_website --quiet --eval "db.testimonials.countDocuments()")
    
    echo "📝 Contacts: $CONTACTS_COUNT"
    echo "📚 Courses: $COURSES_COUNT"
    echo "🎨 Portfolio Items: $PORTFOLIO_COUNT"
    echo "🖼️  Slides: $SLIDES_COUNT"
    echo "💬 Testimonials: $TESTIMONIALS_COUNT"
}

# Function to show recent contacts
show_recent_contacts() {
    print_header "\n📞 Recent Contact Submissions"
    
    mongosh education_website --quiet --eval "
    db.contacts.find().sort({createdAt: -1}).limit(5).forEach(function(doc) {
        print('👤 ' + doc.name + ' (' + doc.email + ')');
        print('📧 Subject: ' + doc.subject);
        print('📅 Date: ' + doc.createdAt.toLocaleString());
        print('📊 Status: ' + doc.status);
        print('---');
    });
    "
}

# Function to show courses
show_courses() {
    print_header "\n📚 Courses"
    
    mongosh education_website --quiet --eval "
    db.courses.find().forEach(function(doc) {
        var featured = doc.isFeatured ? '⭐' : '📖';
        print(featured + ' ' + doc.title);
        print('   Category: ' + doc.category);
        print('   Price: $' + doc.price);
        print('   Duration: ' + doc.duration);
        print('---');
    });
    "
}

# Function to show portfolio
show_portfolio() {
    print_header "\n🎨 Portfolio Items"
    
    mongosh education_website --quiet --eval "
    db.portfolios.find().forEach(function(doc) {
        var featured = doc.featured ? '⭐' : '🎯';
        print(featured + ' ' + doc.title);
        print('   Category: ' + doc.category);
        print('   Client: ' + doc.client);
        print('---');
    });
    "
}

# Function to show slides
show_slides() {
    print_header "\n🖼️  Slides"
    
    mongosh education_website --quiet --eval "
    db.slides.find().sort({order: 1}).forEach(function(doc) {
        print('🖼️  Slide ' + doc.order + ': ' + doc.title);
        print('   Subtitle: ' + doc.subtitle);
        print('---');
    });
    "
}

# Function to show testimonials
show_testimonials() {
    print_header "\n💬 Testimonials"
    
    mongosh education_website --quiet --eval "
    db.testimonials.find().forEach(function(doc) {
        var featured = doc.featured ? '⭐' : '💬';
        var stars = '★'.repeat(doc.rating) + '☆'.repeat(5-doc.rating);
        print(featured + ' ' + doc.name + ' (' + stars + ')');
        print('   ' + doc.content.substring(0, 100) + '...');
        print('---');
    });
    "
}

# Function to show all data
show_all_data() {
    show_database_stats
    show_recent_contacts
    show_courses
    show_portfolio
    show_slides
    show_testimonials
}

# Main menu
show_menu() {
    echo ""
    print_info "Choose an option:"
    echo "1) Show database statistics"
    echo "2) Show recent contacts"
    echo "3) Show courses"
    echo "4) Show portfolio items"
    echo "5) Show slides"
    echo "6) Show testimonials"
    echo "7) Show all data"
    echo "8) Interactive MongoDB shell"
    echo "9) Exit"
    echo ""
    read -p "Enter your choice (1-9): " choice
    
    case $choice in
        1) show_database_stats ;;
        2) show_recent_contacts ;;
        3) show_courses ;;
        4) show_portfolio ;;
        5) show_slides ;;
        6) show_testimonials ;;
        7) show_all_data ;;
        8) 
            print_info "Opening MongoDB shell..."
            mongosh education_website
            ;;
        9) 
            print_success "Goodbye!"
            exit 0
            ;;
        *) 
            print_error "Invalid choice. Please try again."
            show_menu
            ;;
    esac
}

# Check if MongoDB is running
if ! mongosh --eval "db.adminCommand('ping')" --quiet > /dev/null 2>&1; then
    print_error "MongoDB is not running. Please start MongoDB first."
    echo "Run: brew services start mongodb-community"
    exit 1
fi

# Check if database exists
if ! mongosh education_website --eval "db.stats()" --quiet > /dev/null 2>&1; then
    print_error "Database 'education_website' does not exist."
    echo "Please run the database initialization script first."
    exit 1
fi

print_success "MongoDB connection successful!"
print_info "Database: education_website"

# If no arguments, show menu
if [ $# -eq 0 ]; then
    show_menu
else
    # Handle command line arguments
    case $1 in
        "stats") show_database_stats ;;
        "contacts") show_recent_contacts ;;
        "courses") show_courses ;;
        "portfolio") show_portfolio ;;
        "slides") show_slides ;;
        "testimonials") show_testimonials ;;
        "all") show_all_data ;;
        "shell") mongosh education_website ;;
        *) 
            print_error "Unknown option: $1"
            echo "Usage: $0 [stats|contacts|courses|portfolio|slides|testimonials|all|shell]"
            exit 1
            ;;
    esac
fi
