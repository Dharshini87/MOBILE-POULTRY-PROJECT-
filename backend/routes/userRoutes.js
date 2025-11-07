const express = require('express');
const router = express.Router();
const admin = require('firebase-admin');
const User = require('../models/User');

// Middleware: Verify Firebase ID Token
async function verifyToken(req, res, next) {
  const authHeader = req.headers.authorization;
  if (!authHeader?.startsWith('Bearer ')) {
    return res.status(401).json({ error: 'Unauthorized - No token' });
  }
  const idToken = authHeader.split('Bearer ')[1];
  try {
    const decoded = await admin.auth().verifyIdToken(idToken);
    req.uid = decoded.uid;
    next();
  } catch (err) {
    res.status(401).json({ error: 'Invalid Token' });
  }
}

// POST /api/user/register
router.post('/register', verifyToken, async (req, res) => {
  try {
    const { name, role, phone } = req.body;
    const user = await User.findOneAndUpdate(
      { uid: req.uid },
      { name, role, phone, uid: req.uid },
      { new: true, upsert: true }
    );
    res.json({ success: true, user });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// GET /api/user/me
router.get('/me', verifyToken, async (req, res) => {
  try {
    const user = await User.findOne({ uid: req.uid });
    res.json({ success: true, user });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});
// routes/userRoutes.js
router.get('/farmers', verifyToken, async (req, res) => {
  const farmers = await User.find({ role: 'farmer' }).select('uid name email');
  res.json({ farmers });
});


module.exports = router;
