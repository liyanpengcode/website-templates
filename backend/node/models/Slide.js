const mongoose = require('mongoose');

const slideSchema = new mongoose.Schema({
  title: {
    type: String,
    required: [true, 'Slide title is required'],
    trim: true,
    maxlength: [100, 'Title cannot exceed 100 characters']
  },
  subtitle: {
    type: String,
    required: [true, 'Slide subtitle is required'],
    trim: true,
    maxlength: [200, 'Subtitle cannot exceed 200 characters']
  },
  image: {
    type: String,
    required: [true, 'Slide image is required']
  },
  order: {
    type: Number,
    default: 0,
    min: [0, 'Order cannot be negative']
  },
  status: {
    type: String,
    enum: ['Active', 'Inactive'],
    default: 'Active'
  },
  buttonText: {
    type: String,
    trim: true,
    default: 'Learn More'
  },
  buttonUrl: {
    type: String,
    trim: true
  }
}, {
  timestamps: true
});

// Index for better query performance
slideSchema.index({ order: 1, status: 1 });

module.exports = mongoose.model('Slide', slideSchema);
