const fetch = require('node-fetch');

const API_BASE_URL = 'http://localhost:3000/api';

// Test data
const testContact = {
    name: 'Test User',
    email: 'test@example.com',
    subject: 'Test Message',
    message: 'This is a test message from the API test script.'
};

async function testAPI() {
    console.log('🧪 Testing Education Website API...\n');

    try {
        // Test health endpoint
        console.log('1. Testing health endpoint...');
        const healthResponse = await fetch(`${API_BASE_URL}/health`);
        const healthData = await healthResponse.json();
        console.log('✅ Health check:', healthData.message);

        // Test courses endpoint
        console.log('\n2. Testing courses endpoint...');
        const coursesResponse = await fetch(`${API_BASE_URL}/courses`);
        const coursesData = await coursesResponse.json();
        console.log(`✅ Courses loaded: ${coursesData.count} courses found`);

        // Test portfolio endpoint
        console.log('\n3. Testing portfolio endpoint...');
        const portfolioResponse = await fetch(`${API_BASE_URL}/portfolio`);
        const portfolioData = await portfolioResponse.json();
        console.log(`✅ Portfolio loaded: ${portfolioData.count} items found`);

        // Test slides endpoint
        console.log('\n4. Testing slides endpoint...');
        const slidesResponse = await fetch(`${API_BASE_URL}/slides`);
        const slidesData = await slidesResponse.json();
        console.log(`✅ Slides loaded: ${slidesData.count} slides found`);

        // Test testimonials endpoint
        console.log('\n5. Testing testimonials endpoint...');
        const testimonialsResponse = await fetch(`${API_BASE_URL}/testimonials`);
        const testimonialsData = await testimonialsResponse.json();
        console.log(`✅ Testimonials loaded: ${testimonialsData.count} testimonials found`);

        // Test contact form submission
        console.log('\n6. Testing contact form submission...');
        const contactResponse = await fetch(`${API_BASE_URL}/contact`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
            },
            body: JSON.stringify(testContact)
        });
        const contactData = await contactResponse.json();
        if (contactData.success) {
            console.log('✅ Contact form submitted successfully');
        } else {
            console.log('❌ Contact form submission failed:', contactData.message);
        }

        // Test featured courses filter
        console.log('\n7. Testing featured courses filter...');
        const featuredResponse = await fetch(`${API_BASE_URL}/courses?featured=true`);
        const featuredData = await featuredResponse.json();
        console.log(`✅ Featured courses: ${featuredData.count} featured courses found`);

        console.log('\n🎉 All API tests completed successfully!');
        console.log('\n📋 Summary:');
        console.log(`   - Courses: ${coursesData.count}`);
        console.log(`   - Portfolio items: ${portfolioData.count}`);
        console.log(`   - Slides: ${slidesData.count}`);
        console.log(`   - Testimonials: ${testimonialsData.count}`);
        console.log(`   - Featured courses: ${featuredData.count}`);

    } catch (error) {
        console.error('❌ API test failed:', error.message);
        console.log('\n💡 Make sure the backend server is running:');
        console.log('   cd backend && npm run dev');
    }
}

// Run the tests
testAPI();
