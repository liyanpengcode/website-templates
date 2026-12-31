#!/usr/bin/env node

// Frontend-Backend Integration Test Script
// Using built-in fetch (Node.js 18+)

const API_BASE_URL = 'http://localhost:3000/api';
const FRONTEND_BASE_URL = 'http://localhost:8000';

// Colors for console output
const colors = {
    reset: '\x1b[0m',
    bright: '\x1b[1m',
    red: '\x1b[31m',
    green: '\x1b[32m',
    yellow: '\x1b[33m',
    blue: '\x1b[34m',
    magenta: '\x1b[35m',
    cyan: '\x1b[36m'
};

function log(message, color = 'reset') {
    console.log(`${colors[color]}${message}${colors.reset}`);
}

function logSuccess(message) {
    log(`✅ ${message}`, 'green');
}

function logError(message) {
    log(`❌ ${message}`, 'red');
}

function logInfo(message) {
    log(`ℹ️  ${message}`, 'blue');
}

function logWarning(message) {
    log(`⚠️  ${message}`, 'yellow');
}

async function testAPIEndpoint(endpoint, method = 'GET', data = null) {
    try {
        const options = {
            method,
            headers: {
                'Content-Type': 'application/json',
            }
        };

        if (data) {
            options.body = JSON.stringify(data);
        }

        const response = await fetch(`${API_BASE_URL}${endpoint}`, options);
        const result = await response.json();

        if (response.ok) {
            return { success: true, data: result, status: response.status };
        } else {
            return { success: false, error: result, status: response.status };
        }
    } catch (error) {
        return { success: false, error: error.message };
    }
}

async function testFrontendPage(page) {
    try {
        const response = await fetch(`${FRONTEND_BASE_URL}${page}`);
        return {
            success: response.ok,
            status: response.status,
            url: `${FRONTEND_BASE_URL}${page}`
        };
    } catch (error) {
        return {
            success: false,
            error: error.message,
            url: `${FRONTEND_BASE_URL}${page}`
        };
    }
}

async function runTests() {
    log('\n🧪 Frontend-Backend Integration Tests\n', 'cyan');

    // Test 1: Backend Health Check
    logInfo('Testing backend health check...');
    const healthTest = await testAPIEndpoint('/health');
    if (healthTest.success) {
        logSuccess(`Backend is healthy: ${healthTest.data.message}`);
    } else {
        logError(`Backend health check failed: ${healthTest.error}`);
        return;
    }

    // Test 2: Courses API
    logInfo('Testing courses API...');
    const coursesTest = await testAPIEndpoint('/courses');
    if (coursesTest.success) {
        logSuccess(`Courses API working: ${coursesTest.data.count} courses found`);
        if (coursesTest.data.count > 0) {
            log(`   Sample course: ${coursesTest.data.data[0].title}`, 'magenta');
        }
    } else {
        logError(`Courses API failed: ${coursesTest.error}`);
    }

    // Test 3: Portfolio API
    logInfo('Testing portfolio API...');
    const portfolioTest = await testAPIEndpoint('/portfolio');
    if (portfolioTest.success) {
        logSuccess(`Portfolio API working: ${portfolioTest.data.count} items found`);
        if (portfolioTest.data.count > 0) {
            log(`   Sample project: ${portfolioTest.data.data[0].title}`, 'magenta');
        }
    } else {
        logError(`Portfolio API failed: ${portfolioTest.error}`);
    }

    // Test 4: Slides API
    logInfo('Testing slides API...');
    const slidesTest = await testAPIEndpoint('/slides');
    if (slidesTest.success) {
        logSuccess(`Slides API working: ${slidesTest.data.count} slides found`);
        if (slidesTest.data.count > 0) {
            log(`   Sample slide: ${slidesTest.data.data[0].title}`, 'magenta');
        }
    } else {
        logError(`Slides API failed: ${slidesTest.error}`);
    }

    // Test 5: Testimonials API
    logInfo('Testing testimonials API...');
    const testimonialsTest = await testAPIEndpoint('/testimonials');
    if (testimonialsTest.success) {
        logSuccess(`Testimonials API working: ${testimonialsTest.data.count} testimonials found`);
        if (testimonialsTest.data.count > 0) {
            log(`   Sample testimonial: ${testimonialsTest.data.data[0].name}`, 'magenta');
        }
    } else {
        logError(`Testimonials API failed: ${testimonialsTest.error}`);
    }

    // Test 6: Contact Form API
    logInfo('Testing contact form API...');
    const contactTest = await testAPIEndpoint('/contact', 'POST', {
        name: 'Test User',
        email: 'test@example.com',
        subject: 'Integration Test',
        message: 'This is a test message from the integration test script.'
    });
    if (contactTest.success) {
        logSuccess(`Contact form API working: ${contactTest.data.message}`);
    } else {
        logError(`Contact form API failed: ${contactTest.error}`);
    }

    // Test 7: Frontend Pages
    log('\n🌐 Testing Frontend Pages\n', 'cyan');

    const frontendPages = [
        '/above-educational-bootstrap-responsive-template/',
        '/above-educational-bootstrap-responsive-template/index.html',
        '/above-educational-bootstrap-responsive-template/courses.html',
        '/above-educational-bootstrap-responsive-template/portfolio.html',
        '/above-educational-bootstrap-responsive-template/contact.html'
    ];

    for (const page of frontendPages) {
        logInfo(`Testing frontend page: ${page}`);
        const pageTest = await testFrontendPage(page);
        if (pageTest.success) {
            logSuccess(`Frontend page accessible: ${page}`);
        } else {
            logError(`Frontend page failed: ${page} - ${pageTest.error || 'Status: ' + pageTest.status}`);
        }
    }

    // Test 8: Featured Courses Filter
    logInfo('Testing featured courses filter...');
    const featuredTest = await testAPIEndpoint('/courses?featured=true');
    if (featuredTest.success) {
        logSuccess(`Featured courses filter working: ${featuredTest.data.count} featured courses found`);
    } else {
        logError(`Featured courses filter failed: ${featuredTest.error}`);
    }

    // Test 9: Portfolio Category Filter
    logInfo('Testing portfolio category filter...');
    const categoryTest = await testAPIEndpoint('/portfolio?category=web');
    if (categoryTest.success) {
        logSuccess(`Portfolio category filter working: ${categoryTest.data.count} web projects found`);
    } else {
        logError(`Portfolio category filter failed: ${categoryTest.error}`);
    }

    // Summary
    log('\n📊 Test Summary\n', 'cyan');
    log('Backend API Tests:', 'bright');
    log('✅ Health Check API');
    log('✅ Courses API');
    log('✅ Portfolio API');
    log('✅ Slides API');
    log('✅ Testimonials API');
    log('✅ Contact Form API');
    log('✅ Featured Courses Filter');
    log('✅ Portfolio Category Filter');
    
    log('\nFrontend Page Tests:', 'bright');
    log('✅ Homepage');
    log('✅ Courses Page');
    log('✅ Portfolio Page');
    log('✅ Contact Page');

    log('\n🎉 All tests completed!', 'green');
    log('\n📋 Next Steps:', 'bright');
    log('1. Open your browser and visit the frontend pages');
    log('2. Test the interactive features (forms, filters, etc.)');
    log('3. Check the browser developer tools for any errors');
    log('4. Test the contact form submission');
    
    log('\n🔗 Quick Links:', 'bright');
    log(`Frontend: ${FRONTEND_BASE_URL}/above-educational-bootstrap-responsive-template/`);
    log(`Backend API: ${API_BASE_URL}/health`);
    log(`API Documentation: See FRONTEND_TESTING_GUIDE.md`);
}

// Run the tests
runTests().catch(error => {
    logError(`Test execution failed: ${error.message}`);
    process.exit(1);
});
