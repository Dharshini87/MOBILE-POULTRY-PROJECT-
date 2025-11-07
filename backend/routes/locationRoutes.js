const express = require('express');
const router = express.Router();
const admin = require('firebase-admin');
const Location = require('../models/Location');

// Middleware to verify token
async function verifyToken(req, res, next) {
  const authHeader = req.headers.authorization;
  if (!authHeader?.startsWith('Bearer ')) {
    return res.status(401).json({ error: 'No token provided' });
  }
  
  const idToken = authHeader.split('Bearer ')[1];
  try {
    const decoded = await admin.auth().verifyIdToken(idToken);
    req.uid = decoded.uid;
    next();
  } catch (err) {
    console.error("Invalid token:", err.message);
    return res.status(401).json({ error: 'Invalid token' });
  }
}

// POST /api/location — Update location for an order
router.post('/', verifyToken, async (req, res) => {
  try {
    const { orderId, lat, lng } = req.body;

    // ✅ Validate request data
    if (!orderId || lat === undefined || lng === undefined) {
      return res.status(400).json({ error: 'Missing required fields: orderId, lat, lng' });
    }

    // ✅ Save/update in MongoDB
    const loc = await Location.findOneAndUpdate(
      { orderId },
      { lat, lng, updatedAt: new Date() },
      { new: true, upsert: true }
    );

    // ✅ Push to Firebase Realtime Database
    await admin.database().ref(`orders/${orderId}/location`).set({
      lat,
      lng,
      ts: Date.now()
    });

    res.json({
      success: true,
      message: 'Location updated successfully',
      loc
    });

  } catch (err) {
    console.error("Error updating location:", err.message);
    res.status(500).json({ error: 'Server error while updating location' });
  }
});

module.exports = router;
