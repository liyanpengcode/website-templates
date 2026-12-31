const mongoose = require('mongoose');

const portfolioSchema = new mongoose.Schema({
  title: {
    type: String,
    required: [true, 'Portfolio title is required'],
    trim: true,
    maxlength: [100, 'Title cannot exceed 100 characters']
  },
  description: {
    type: String,
    maxlength: [500, 'Description cannot exceed 500 characters']
  },
  category: {
    type: String,
    required: [true, 'Portfolio category is required'],
    enum: ['web', 'icon', 'graphic'],
    lowercase: true
  },
  image: {
    type: String,
    required: [true, 'Portfolio image is required']
  },
  thumbnail: {
    type: String,
    required: [true, 'Portfolio thumbnail is required']
  },
  technologies: [{
    type: String,
    trim: true
  }],
  client: {
    type: String,
    trim: true
  },
  projectUrl: {
    type: String,
    trim: true
  },
  status: {
    type: String,
    enum: ['Active', 'Inactive'],
    default: 'Active'
  },
  featured: {
    type: Boolean,
    default: false
  }
}, {
  timestamps: true
});

// Index for better query performance
portfolioSchema.index({ category: 1, status: 1 });
portfolioSchema.index({ title: 'text', description: 'text' });

module.exports = mongoose.model('Portfolio', portfolioSchema);
