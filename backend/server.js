const express = require('express');
const mongoose = require('mongoose');
const cors = require('cors');
const admin = require('firebase-admin');
const orderRoutes = require('./routes/orderRoutes');
require('dotenv').config();

const app = express();
app.use(cors());
app.use(express.json());

// Routes
app.use('/api/user', require('./routes/userRoutes'));
app.use('/api/orders', require('./routes/orderRoutes'));
app.use('/api/location', require('./routes/locationRoutes'));

// Firebase Admin Initialization
admin.initializeApp({
  credential: admin.credential.cert(require(process.env.FIREBASE_SERVICE_ACCOUNT)),
  databaseURL: "https://poultry-tracking-default-rtdb.asia-southeast1.firebasedatabase.app" // ✅ Your Singapore DB
});

// MongoDB Connection
mongoose.connect(process.env.MONGO_URI)
  .then(() => console.log('✅ MongoDB Connected'))
  .catch(err => console.error('❌ MongoDB Error:', err));

// Middleware to verify Firebase ID Token
async function verifyToken(req, res, next) {
  const authHeader = req.headers.authorization;
  if (!authHeader?.startsWith('Bearer ')) return res.status(401).send('Unauthorized');

  const idToken = authHeader.split('Bearer ')[1];
  try {
    const decoded = await admin.auth().verifyIdToken(idToken);
    req.uid = decoded.uid;
    next();
  } catch (err) {
    console.error('Invalid Token:', err.message);
    res.status(401).send('Invalid Token');
  }
}

// Test route
app.get('/', (req, res) => res.send('Backend Running'));

// Location update route
const Location = require('./models/Location');
app.post('/api/location', verifyToken, async (req, res) => {
  try {
    const { orderId, lat, lng } = req.body;

    if (!orderId || !lat || !lng) {
      return res.status(400).json({ error: 'Missing required fields' });
    }

    // Save to MongoDB
    const loc = await Location.findOneAndUpdate(
      { orderId },
      { lat, lng, updatedAt: new Date() },
      { upsert: true, new: true }
    );

    // Push to Firebase Realtime DB
    await admin.database().ref(`orders/${orderId}/location`).set({
      lat,
      lng,
      ts: Date.now()
    });

    res.json({ success: true, message: 'Location updated', loc });
  } catch (error) {
    console.error('Error updating location:', error.message);
    res.status(500).json({ error: 'Server error' });
  }
});

// Start server
app.listen(process.env.PORT, () => console.log(`🚀 Server running on port ${process.env.PORT}`));
