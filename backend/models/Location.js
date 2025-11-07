const mongoose = require('mongoose');

const locationSchema = new mongoose.Schema({
  orderId: String,
  lat: Number,
  lng: Number
}, { timestamps: true });

module.exports = mongoose.model('Location', locationSchema);

