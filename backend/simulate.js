// simulate.js
const axios = require('axios');

const TOKEN = "eyJhbGciOiJSUzI1NiIsImtpZCI6IjJiN2JhZmIyZjEwY2FlMmIxZjA3ZjM4MTZjNTQyMmJlY2NhNWMyMjMiLCJ0eXAiOiJKV1QifQ.eyJpc3MiOiJodHRwczovL3NlY3VyZXRva2VuLmdvb2dsZS5jb20vcG91bHRyeS10cmFja2luZyIsImF1ZCI6InBvdWx0cnktdHJhY2tpbmciLCJhdXRoX3RpbWUiOjE3NTQ5MjQyMTUsInVzZXJfaWQiOiJFVktHQm1vZ3NSTmF6dGxlUXBwNGtqN1NveDczIiwic3ViIjoiRVZLR0Jtb2dzUk5henRsZVFwcDRrajdTb3g3MyIsImlhdCI6MTc1NDkyNDIxNSwiZXhwIjoxNzU0OTI3ODE1LCJlbWFpbCI6InRyYW5zcG9ydGVyMUBleGFtcGxlLmNvbSIsImVtYWlsX3ZlcmlmaWVkIjpmYWxzZSwiZmlyZWJhc2UiOnsiaWRlbnRpdGllcyI6eyJlbWFpbCI6WyJ0cmFuc3BvcnRlcjFAZXhhbXBsZS5jb20iXX0sInNpZ25faW5fcHJvdmlkZXIiOiJwYXNzd29yZCJ9fQ.ZuX344ym2rae3RMoLavkb_6QlXdqufzruJ6hDTFcruDkrBS0pjUPLz5MXW5U6_rLFbzDgN7crq4D76rJizVAl-dwrGyfROUchGoNSRWRhKndzZpimMPe6SseZmwv4Q1MjK0KtL1deX02GepOa-OMliBqOzZjIZyt03nA0NnaG3zVl2kUBbta7rHxPmHiISqS-kcNq-h6_UIe3GLQQhzKQj9bbJbFhkBWnRMpZeCCdUYym5G0HTdZ8CwyForp8ytfKhpbrtqpv08g-zE_bTuXXF00zufjlbrP3D9GfohoGmKUIn3mGe-O4MmkIVoh46V3sth8kazqFEx7s1d44PrIUw";
const API_BASE = 'http://localhost:5000'; // if running on same PC

(async () => {
  try {
    for (let i = 0; i < 12; i++) {
      const lat = 12.9716 + 0.0002 * i;
      const lng = 77.5946;
      const res = await axios.post(`${API_BASE}/api/location`,
        { orderId: ORDER_ID, lat, lng },
        { headers: { Authorization: `Bearer ${TOKEN}`, 'Content-Type': 'application/json' } }
      );
      console.log(new Date().toLocaleTimeString(), res.data);
      await new Promise(r => setTimeout(r, 2000));
    }
    console.log('Done simulating.');
  } catch (e) {
    console.error('Error:', e.response?.data || e.message);
  }
})();
