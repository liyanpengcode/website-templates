const express = require('express');
const router = express.Router();
const Enrollment = require('../models/Enrollment');
const Course = require('../models/Course');
const { protect, adminOnly } = require('../middleware/auth');

// POST /api/enrollments - Student enrolls in a course
router.post('/', protect, async (req, res) => {
  try {
    const { courseId } = req.body;

    if (!courseId) {
      return res.status(400).json({ success: false, message: 'Course ID is required' });
    }

    const course = await Course.findById(courseId);
    if (!course || course.status !== 'Active') {
      return res.status(404).json({ success: false, message: 'Course not found or inactive' });
    }

    const existing = await Enrollment.findOne({ student: req.user._id, course: courseId });
    if (existing) {
      return res.status(409).json({ success: false, message: 'Already enrolled in this course' });
    }

    const enrollment = await Enrollment.create({
      student: req.user._id,
      course: courseId,
      amountPaid: course.price || 0,
      status: 'Active',
      paymentStatus: 'Paid'
    });

    await enrollment.populate('course', 'title category instructor duration');

    res.status(201).json({
      success: true,
      message: 'Enrolled successfully',
      data: enrollment
    });
  } catch (error) {
    console.error('Enrollment error:', error);
    res.status(500).json({ success: false, message: 'Enrollment failed', error: error.message });
  }
});

// GET /api/enrollments/my - Get current student's enrollments
router.get('/my', protect, async (req, res) => {
  try {
    const enrollments = await Enrollment.find({ student: req.user._id })
      .populate('course', 'title category instructor duration image level')
      .sort({ enrolledAt: -1 });

    res.json({ success: true, count: enrollments.length, data: enrollments });
  } catch (error) {
    console.error('Fetch enrollments error:', error);
    res.status(500).json({ success: false, message: 'Error fetching enrollments', error: error.message });
  }
});

// PUT /api/enrollments/:id/progress - Update learning progress (student)
router.put('/:id/progress', protect, async (req, res) => {
  try {
    const { progress } = req.body;

    if (progress === undefined || progress < 0 || progress > 100) {
      return res.status(400).json({ success: false, message: 'Progress must be between 0 and 100' });
    }

    const enrollment = await Enrollment.findOne({ _id: req.params.id, student: req.user._id });
    if (!enrollment) {
      return res.status(404).json({ success: false, message: 'Enrollment not found' });
    }

    enrollment.progress = progress;
    if (progress === 100) {
      enrollment.status = 'Completed';
      enrollment.completedAt = new Date();
    }
    await enrollment.save();

    res.json({ success: true, message: 'Progress updated', data: enrollment });
  } catch (error) {
    console.error('Update progress error:', error);
    res.status(500).json({ success: false, message: 'Update failed', error: error.message });
  }
});

// GET /api/enrollments - Admin: Get all enrollments
router.get('/', protect, adminOnly, async (req, res) => {
  try {
    const { status, page = 1, limit = 20 } = req.query;

    let query = {};
    if (status) query.status = status;

    const enrollments = await Enrollment.find(query)
      .populate('student', 'username email fullName')
      .populate('course', 'title category')
      .sort({ enrolledAt: -1 })
      .limit(parseInt(limit))
      .skip((parseInt(page) - 1) * parseInt(limit));

    const total = await Enrollment.countDocuments(query);

    res.json({
      success: true,
      data: enrollments,
      pagination: {
        currentPage: parseInt(page),
        totalPages: Math.ceil(total / parseInt(limit)),
        totalItems: total
      }
    });
  } catch (error) {
    console.error('Admin fetch enrollments error:', error);
    res.status(500).json({ success: false, message: 'Error fetching enrollments', error: error.message });
  }
});

// DELETE /api/enrollments/:id - Admin: Cancel enrollment
router.delete('/:id', protect, adminOnly, async (req, res) => {
  try {
    const enrollment = await Enrollment.findByIdAndUpdate(
      req.params.id,
      { status: 'Cancelled' },
      { new: true }
    );

    if (!enrollment) {
      return res.status(404).json({ success: false, message: 'Enrollment not found' });
    }

    res.json({ success: true, message: 'Enrollment cancelled', data: enrollment });
  } catch (error) {
    console.error('Cancel enrollment error:', error);
    res.status(500).json({ success: false, message: 'Error cancelling enrollment', error: error.message });
  }
});

module.exports = router;
