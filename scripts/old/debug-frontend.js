// Frontend Debug Script - Add this to your HTML pages to see console output

console.log('🔧 Frontend Debug Script Loaded');

// API Configuration
const API_BASE_URL = 'http://localhost:3000/api';

// Debug logging function
function debugLog(message, data = null) {
    console.log(`🔍 [DEBUG] ${message}`);
    if (data) {
        console.log('📊 Data:', data);
    }
}

// Test API connection
async function testAPIConnection() {
    debugLog('Testing API connection...');
    try {
        const response = await fetch(`${API_BASE_URL}/health`);
        const result = await response.json();
        debugLog('API Connection Test', result);
        return true;
    } catch (error) {
        console.error('❌ API Connection Failed:', error);
        return false;
    }
}

// Test contact form submission
async function testContactForm(formData) {
    debugLog('Testing contact form submission...');
    try {
        const response = await fetch(`${API_BASE_URL}/contact`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
            },
            body: JSON.stringify(formData)
        });
        
        const result = await response.json();
        debugLog('Contact Form Response', result);
        
        if (response.ok && result.success) {
            console.log('✅ Contact form submitted successfully!');
            return true;
        } else {
            console.error('❌ Contact form submission failed:', result.message);
            return false;
        }
    } catch (error) {
        console.error('❌ Contact form error:', error);
        return false;
    }
}

// Enhanced contact form handler
function setupContactFormDebugging() {
    const contactForm = document.getElementById('contact-form');
    if (!contactForm) {
        console.warn('⚠️ Contact form not found');
        return;
    }
    
    debugLog('Setting up contact form debugging...');
    
    contactForm.addEventListener('submit', async function(e) {
        e.preventDefault();
        console.log('🚀 Contact form submitted!');
        
        const submitBtn = document.getElementById('submit-btn');
        const successAlert = document.getElementById('contactSuccess');
        const errorAlert = document.getElementById('contactError');
        
        // Hide previous alerts
        if (successAlert) successAlert.classList.add('hidden');
        if (errorAlert) errorAlert.classList.add('hidden');
        
        // Disable submit button and show loading
        if (submitBtn) {
            submitBtn.disabled = true;
            submitBtn.value = 'Sending...';
        }
        
        try {
            const formData = new FormData(this);
            const data = {
                name: formData.get('name'),
                email: formData.get('email'),
                subject: formData.get('subject'),
                message: formData.get('message')
            };
            
            debugLog('Form data prepared', data);
            
            const success = await testContactForm(data);
            
            if (success) {
                console.log('✅ Form submission successful!');
                if (successAlert) successAlert.classList.remove('hidden');
                this.reset();
            } else {
                console.log('❌ Form submission failed!');
                if (errorAlert) errorAlert.classList.remove('hidden');
            }
            
        } catch (error) {
            console.error('❌ Form submission error:', error);
            if (errorAlert) errorAlert.classList.remove('hidden');
        } finally {
            // Re-enable submit button
            if (submitBtn) {
                submitBtn.disabled = false;
                submitBtn.value = 'Submit';
            }
        }
    });
}

// Test all APIs
async function testAllAPIs() {
    console.log('🧪 Testing all APIs...');
    
    const apis = [
        { name: 'Health Check', url: '/health' },
        { name: 'Courses', url: '/courses' },
        { name: 'Portfolio', url: '/portfolio' },
        { name: 'Slides', url: '/slides' },
        { name: 'Testimonials', url: '/testimonials' }
    ];
    
    for (const api of apis) {
        try {
            const response = await fetch(`${API_BASE_URL}${api.url}`);
            const result = await response.json();
            
            if (response.ok) {
                console.log(`✅ ${api.name} API: OK`);
                debugLog(`${api.name} Response`, result);
            } else {
                console.error(`❌ ${api.name} API: Failed`);
            }
        } catch (error) {
            console.error(`❌ ${api.name} API Error:`, error);
        }
    }
}

// Initialize debugging when page loads
document.addEventListener('DOMContentLoaded', function() {
    console.log('📄 Page loaded, initializing debug tools...');
    
    // Test API connection
    testAPIConnection();
    
    // Setup contact form debugging
    setupContactFormDebugging();
    
    // Test all APIs after a short delay
    setTimeout(testAllAPIs, 1000);
    
    console.log('🎯 Debug tools ready! Check console for detailed logs.');
    console.log('💡 Tip: Open browser Developer Tools (F12) to see all debug information');
});

// Make functions available globally for manual testing
window.debugTools = {
    testAPIConnection,
    testContactForm,
    testAllAPIs,
    debugLog
};
