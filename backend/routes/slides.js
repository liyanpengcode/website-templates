const express = require('express');
const router = express.Router();
const Slide = require('../models/Slide');
const { body, validationResult } = require('express-validator');

// Validation middleware
const slideValidation = [
  body('title').notEmpty().withMessage('Title is required').isLength({ max: 100 }).withMessage('Title too long'),
  body('subtitle').notEmpty().withMessage('Subtitle is required').isLength({ max: 200 }).withMessage('Subtitle too long'),
  body('image').notEmpty().withMessage('Image is required')
];

// GET /api/slides - Get all slides
router.get('/', async (req, res) => {
  try {
    const { status = 'Active' } = req.query;
    
    const slides = await Slide.find({ status }).sort({ order: 1, createdAt: -1 });
    
    res.json({
      success: true,
      count: slides.length,
      data: slides
    });
  } catch (error) {
    console.error('Error fetching slides:', error);
    res.status(500).json({
      success: false,
      message: 'Error fetching slides',
      error: error.message
    });
  }
});

// GET /api/slides/:id - Get single slide
router.get('/:id', async (req, res) => {
  try {
    const slide = await Slide.findById(req.params.id);
    
    if (!slide) {
      return res.status(404).json({
        success: false,
        message: 'Slide not found'
      });
    }
    
    res.json({
      success: true,
      data: slide
    });
  } catch (error) {
    console.error('Error fetching slide:', error);
    res.status(500).json({
      success: false,
      message: 'Error fetching slide',
      error: error.message
    });
  }
});

// POST /api/slides - Create new slide
router.post('/', slideValidation, async (req, res) => {
  try {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
      return res.status(400).json({
        success: false,
        message: 'Validation failed',
        errors: errors.array()
      });
    }

    const slide = new Slide(req.body);
    await slide.save();
    
    res.status(201).json({
      success: true,
      message: 'Slide created successfully',
      data: slide
    });
  } catch (error) {
    console.error('Error creating slide:', error);
    res.status(500).json({
      success: false,
      message: 'Error creating slide',
      error: error.message
    });
  }
});

// PUT /api/slides/:id - Update slide
router.put('/:id', slideValidation, async (req, res) => {
  try {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
      return res.status(400).json({
        success: false,
        message: 'Validation failed',
        errors: errors.array()
      });
    }

    const slide = await Slide.findByIdAndUpdate(
      req.params.id,
      req.body,
      { new: true, runValidators: true }
    );
    
    if (!slide) {
      return res.status(404).json({
        success: false,
        message: 'Slide not found'
      });
    }
    
    res.json({
      success: true,
      message: 'Slide updated successfully',
      data: slide
    });
  } catch (error) {
    console.error('Error updating slide:', error);
    res.status(500).json({
      success: false,
      message: 'Error updating slide',
      error: error.message
    });
  }
});

// DELETE /api/slides/:id - Delete slide
router.delete('/:id', async (req, res) => {
  try {
    const slide = await Slide.findByIdAndDelete(req.params.id);
    
    if (!slide) {
      return res.status(404).json({
        success: false,
        message: 'Slide not found'
      });
    }
    
    res.json({
      success: true,
      message: 'Slide deleted successfully'
    });
  } catch (error) {
    console.error('Error deleting slide:', error);
    res.status(500).json({
      success: false,
      message: 'Error deleting slide',
      error: error.message
    });
  }
});

// PUT /api/slides/reorder - Reorder slides
router.put('/reorder', async (req, res) => {
  try {
    const { slides } = req.body;
    
    if (!Array.isArray(slides)) {
      return res.status(400).json({
        success: false,
        message: 'Slides must be an array'
      });
    }

    const updatePromises = slides.map((slide, index) => 
      Slide.findByIdAndUpdate(slide.id, { order: index + 1 })
    );

    await Promise.all(updatePromises);
    
    res.json({
      success: true,
      message: 'Slides reordered successfully'
    });
  } catch (error) {
    console.error('Error reordering slides:', error);
    res.status(500).json({
      success: false,
      message: 'Error reordering slides',
      error: error.message
    });
  }
});

module.exports = router;
