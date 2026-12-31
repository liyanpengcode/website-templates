const mongoose = require('mongoose');
require('dotenv').config({ path: '../config.env' });

// Import models
const Course = require('../models/Course');
const Portfolio = require('../models/Portfolio');
const Slide = require('../models/Slide');
const Testimonial = require('../models/Testimonial');
const User = require('../models/User');

// Sample data
const sampleCourses = [
  {
    title: 'Web Development Fundamentals',
    description: 'Learn the basics of HTML, CSS, and JavaScript to build modern websites. Perfect for beginners who want to start their web development journey.',
    category: 'Web Development',
    duration: '8 weeks',
    price: 299,
    isFeatured: true,
    instructor: 'John Smith',
    level: 'Beginner',
    status: 'Active'
  },
  {
    title: 'Advanced UI/UX Design',
    description: 'Master the art of creating beautiful and user-friendly interfaces. Learn design principles, prototyping, and user research.',
    category: 'UI Design',
    duration: '6 weeks',
    price: 399,
    isFeatured: true,
    instructor: 'Sarah Johnson',
    level: 'Intermediate',
    status: 'Active'
  },
  {
    title: 'Mobile App Development',
    description: 'Build native mobile applications for iOS and Android using React Native and modern development practices.',
    category: 'Mobile Development',
    duration: '10 weeks',
    price: 499,
    isFeatured: false,
    instructor: 'Mike Chen',
    level: 'Intermediate',
    status: 'Active'
  },
  {
    title: 'Responsive Web Design',
    description: 'Create websites that look great on all devices. Learn CSS Grid, Flexbox, and mobile-first design principles.',
    category: 'Responsive Design',
    duration: '4 weeks',
    price: 199,
    isFeatured: false,
    instructor: 'Emily Davis',
    level: 'Beginner',
    status: 'Active'
  }
];

const samplePortfolio = [
  {
    title: 'E-commerce Website',
    description: 'Modern e-commerce platform with React and Node.js',
    category: 'web',
    image: '/uploads/portfolio/ecommerce-large.jpg',
    thumbnail: '/uploads/portfolio/ecommerce-thumb.jpg',
    technologies: ['React', 'Node.js', 'MongoDB', 'Stripe'],
    client: 'Fashion Store Inc.',
    projectUrl: 'https://example-ecommerce.com',
    featured: true,
    status: 'Active'
  },
  {
    title: 'Mobile Banking App',
    description: 'Secure mobile banking application for iOS and Android',
    category: 'icon',
    image: '/uploads/portfolio/banking-large.jpg',
    thumbnail: '/uploads/portfolio/banking-thumb.jpg',
    technologies: ['React Native', 'Firebase', 'Biometric Auth'],
    client: 'BankCorp',
    projectUrl: 'https://apps.apple.com/banking-app',
    featured: true,
    status: 'Active'
  },
  {
    title: 'Corporate Website Design',
    description: 'Clean and professional website design for corporate clients',
    category: 'graphic',
    image: '/uploads/portfolio/corporate-large.jpg',
    thumbnail: '/uploads/portfolio/corporate-thumb.jpg',
    technologies: ['Figma', 'Adobe Creative Suite', 'WordPress'],
    client: 'Tech Solutions Ltd.',
    projectUrl: 'https://techsolutions.com',
    featured: false,
    status: 'Active'
  },
  {
    title: 'Restaurant Website',
    description: 'Beautiful website for a local restaurant with online ordering',
    category: 'web',
    image: '/uploads/portfolio/restaurant-large.jpg',
    thumbnail: '/uploads/portfolio/restaurant-thumb.jpg',
    technologies: ['HTML5', 'CSS3', 'JavaScript', 'PHP'],
    client: 'Bella Vista Restaurant',
    projectUrl: 'https://bellavista-restaurant.com',
    featured: false,
    status: 'Active'
  }
];

const sampleSlides = [
  {
    title: 'Online Education',
    subtitle: 'The best educational template',
    image: '/uploads/slides/1.jpg',
    order: 1,
    buttonText: 'Learn More',
    buttonUrl: '/courses.html',
    status: 'Active'
  },
  {
    title: 'School Education',
    subtitle: 'Get all courses with on-line content',
    image: '/uploads/slides/2.jpg',
    order: 2,
    buttonText: 'Explore Courses',
    buttonUrl: '/courses.html',
    status: 'Active'
  },
  {
    title: 'College Education',
    subtitle: 'Awesome Template get it know',
    image: '/uploads/slides/3.jpg',
    order: 3,
    buttonText: 'Get Started',
    buttonUrl: '/contact.html',
    status: 'Active'
  }
];

const sampleTestimonials = [
  {
    name: 'Mark John',
    content: 'Blanditiis praesentium voluptatum deleniti atque corrupti quos dolores et quas molestias excepturi sint occaecati cupiditate non provident, similique sunt in culpa qui officia deserunt mollitia animi.',
    position: 'Web Developer',
    company: 'Tech Corp',
    rating: 5,
    featured: true,
    status: 'Active'
  },
  {
    name: 'Jaison Warner',
    content: 'Blanditiis praesentium voluptatum deleniti atque corrupti quos dolores et quas molestias excepturi sint occaecati cupiditate non provident, similique sunt in culpa qui officia deserunt mollitia animi.',
    position: 'UI Designer',
    company: 'Design Studio',
    rating: 5,
    featured: true,
    status: 'Active'
  },
  {
    name: 'Tony Antonio',
    content: 'Blanditiis praesentium voluptatum deleniti atque corrupti quos dolores et quas molestias excepturi sint occaecati cupiditate non provident, similique sunt in culpa qui officia deserunt mollitia animi.',
    position: 'Project Manager',
    company: 'Digital Agency',
    rating: 4,
    featured: true,
    status: 'Active'
  },
  {
    name: 'Leena Doe',
    content: 'Blanditiis praesentium voluptatum deleniti atque corrupti quos dolores et quas molestias excepturi sint occaecati cupiditate non provident, similique sunt in culpa qui officia deserunt mollitia animi.',
    position: 'Marketing Director',
    company: 'Startup Inc',
    rating: 5,
    featured: false,
    status: 'Active'
  }
];

// Connect to database and seed data
async function seedDatabase() {
  try {
    await mongoose.connect(process.env.MONGODB_URI || 'mongodb://localhost:27017/education_website');
    console.log('Connected to MongoDB');

    // Clear existing data
    await Course.deleteMany({});
    await Portfolio.deleteMany({});
    await Slide.deleteMany({});
    await Testimonial.deleteMany({});
    await User.deleteMany({ role: 'admin' }); // Only reset admin accounts

    console.log('Cleared existing data');

    // Insert sample data
    await Course.insertMany(sampleCourses);
    console.log('Inserted sample courses');

    await Portfolio.insertMany(samplePortfolio);
    console.log('Inserted sample portfolio');

    await Slide.insertMany(sampleSlides);
    console.log('Inserted sample slides');

    await Testimonial.insertMany(sampleTestimonials);
    console.log('Inserted sample testimonials');

    // Create default admin user
    await User.create({
      username: 'admin',
      email: 'admin@education.com',
      password: 'Admin@123456',
      fullName: 'Site Administrator',
      role: 'admin',
      isActive: true
    });
    console.log('Created admin user: admin@education.com / Admin@123456');

    console.log('Database seeded successfully!');
    
  } catch (error) {
    console.error('Error seeding database:', error);
  } finally {
    await mongoose.connection.close();
    console.log('Database connection closed');
  }
}

// Run the seeding function
seedDatabase();
