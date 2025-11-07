const express = require('express');
const router = express.Router();
const admin = require('firebase-admin');
const Order = require('../models/Order');

// 🔑 Middleware
async function verifyToken(req, res, next) {
  const authHeader = req.headers.authorization;
  if (!authHeader?.startsWith('Bearer ')) {
    return res.status(401).json({ error: 'No token provided' });
  }

  const idToken = authHeader.split('Bearer ')[1];
  try {
    const decoded = await admin.auth().verifyIdToken(idToken);
    req.uid = decoded.uid;
    console.log("✅ verifyToken: Request by UID =", req.uid);
    next();
  } catch (err) {
    console.error("❌ Token verification failed:", err.message);
    return res.status(401).json({ error: 'Invalid token' });
  }
}

/** 🛒 Retailer creates order */
router.post('/', verifyToken, async (req, res) => {
  try {
    const { farmerUid, items, deliveryAddress } = req.body;

    console.log("🛒 Create Order Request:");
    console.log("   Retailer UID =", req.uid);
    console.log("   Farmer UID   =", farmerUid);
    console.log("   Items        =", items);

    if (!farmerUid || !items?.length) {
      return res.status(400).json({ error: 'farmerUid and items required' });
    }

    let grandTotal = 0;
    const updatedItems = items.map(it => {
      const itemType = it.itemType || it.name;
      const qty = Number(it.qty || it.quantity || 0);
      const price = Number(it.price || 0);
      const total = price * qty;
      grandTotal += total;
      return { itemType, qty, price, total };
    });

    const orderId = 'ORD-' + Date.now();

    const order = await Order.create({
      orderId,
      retailerUid: req.uid,
      farmerUid,
      items: updatedItems,
      deliveryAddress,
      grandTotal,
      status: "placed"
    });

    console.log("✅ Order saved with orderId =", orderId);

    res.json({ success: true, orderId, order });
  } catch (err) {
    console.error("❌ Create order error:", err);
    res.status(500).json({ error: err.message });
  }
});

/** 👨‍🌾 Farmer gets their orders */
router.get('/farmer', verifyToken, async (req, res) => {
  try {
    console.log("👨‍🌾 Fetch orders for Farmer UID =", req.uid);

    const orders = await Order.find({ farmerUid: req.uid }).sort({ createdAt: -1 });

    console.log("   ➝ Found orders count =", orders.length);

    res.json({ success: true, orders });
  } catch (err) {
    console.error("❌ Farmer fetch error:", err);
    res.status(500).json({ error: err.message });
  }
});

/** 📋 Retailer fetches all Farmers (for dropdown) */
router.get('/farmers', verifyToken, async (req, res) => {
  try {
    // Assuming farmers are stored in Firestore "users" collection with role=farmer
    const farmersSnapshot = await admin.firestore()
      .collection('users')
      .where('role', '==', 'farmer')
      .get();

    const farmers = farmersSnapshot.docs.map(doc => ({
      uid: doc.id,
      ...doc.data(),
    }));

    console.log("👨‍🌾 Found farmers =", farmers.length);

    res.json({ success: true, farmers });
  } catch (err) {
    console.error("❌ Fetch farmers error:", err);
    res.status(500).json({ error: err.message });
  }
});

module.exports = router;
