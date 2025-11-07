const mongoose = require('mongoose');

const orderSchema = new mongoose.Schema(
  {
    orderId: { type: String, required: true, unique: true },

    // Relations
    retailerUid: { type: String, required: true },
    farmerUid: { type: String, required: true },
    transporterUid: { type: String },

    // Items ordered
    items: [
      {
        itemType: { type: String, required: true },
        qty: { type: Number, required: true },
        price: { type: Number, required: true },   // ✅ NEW field
        total: { type: Number, required: true },   // ✅ NEW field
      },
    ],

    deliveryAddress: { type: String, required: true },

    // Order financials
    grandTotal: { type: Number, required: true }, // ✅ Total order value

    // Status tracking
    status: {
      type: String,
      enum: ['placed', 'confirmed', 'assigned', 'delivered', 'cancelled'],
      default: 'placed',
    },
  },
  { timestamps: true }
);

module.exports = mongoose.model('Order', orderSchema);
