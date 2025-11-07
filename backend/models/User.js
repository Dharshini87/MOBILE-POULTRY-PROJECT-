const mongoose = require('mongoose');

const userSchema = new mongoose.Schema({
  uid: { type: String, required: true, unique: true },
  name: String,
  role: { type: String, enum: ['farmer', 'retailer', 'transporter', 'admin'] },
  phone: String,
  deviceToken: String
}, { timestamps: true });

module.exports = mongoose.model('User', userSchema);

