# Quick Test Guide - Shiprocket Integration

## 🚀 Quick Start

### 1. Setup Environment Variables

Edit `back/.env` and add:
```env
SHIPROCKET_EMAIL=your-email@example.com
SHIPROCKET_PASSWORD=your-password
SHIPROCKET_API_URL=https://apiv2.shiprocket.in/v1/external
SHIPROCKET_ENABLED=true
```

### 2. Start Backend Server

```bash
cd back
npm install
node index.js
```

Server should start on `http://localhost:5000`

### 3. Run Automated Tests

```bash
cd back
node test-shiprocket.js
```

## 📋 Test Checklist

- [ ] Backend server running on port 5000
- [ ] Shiprocket credentials configured in `.env`
- [ ] Test script runs without errors
- [ ] All 6 tests pass
- [ ] AWB number generated
- [ ] Order cancelled successfully

## 🎯 What Gets Tested

1. **Create Pickup Address** - Registers seller address in Shiprocket
2. **Fetch Seller by Phone** - Retrieves seller details using phone: 7894561230
3. **Place Order** - Creates test order with COD payment
4. **Verify AWB** - Confirms AWB tracking number is generated
5. **Cancel Order** - Cancels the shipment in Shiprocket
6. **Verify Cancellation** - Confirms order status is "Cancelled"

## 📊 Expected Results

```
============================================================
📊 TEST RESULTS SUMMARY
============================================================
✅ 1. Create Pickup Address: PASSED
✅ 2. Fetch Seller by Phone: PASSED
✅ 3. Place Order: PASSED
✅ 4. AWB Generation: PASSED
✅ 5. Cancel Order: PASSED
✅ 6. Verify Cancellation: PASSED

Total Tests: 6
Passed: 6
Failed: 0
Success Rate: 100.0%
============================================================
```

## 🔍 Frontend Testing

### View Order Tracking Page

1. Start frontend: `cd front && npm run dev`
2. After running tests, copy the Order ID from test output
3. Navigate to: `http://localhost:3000/order-tracking?orderId={ORDER_ID}`

### Verify Features

- ✅ AWB number displayed next to Order ID
- ✅ Cancel Order button visible (before cancellation)
- ✅ Cancellation confirmation dialog works
- ✅ Cancelled status banner appears after cancellation
- ✅ Cancel button hidden after cancellation

## 🐛 Common Issues

### Issue: "Shiprocket service is disabled"
**Fix**: Set `SHIPROCKET_ENABLED=true` in `.env`

### Issue: "Authentication failed"
**Fix**: Verify email and password in `.env` are correct

### Issue: "AWB not generated"
**Fix**: Wait 5-10 seconds, Shiprocket needs time to process

### Issue: "Order not found"
**Fix**: Use the correct order ID from test output

## 📞 Test Seller Phone

```
7894561230
```

Use this phone number to fetch seller details:
```bash
curl http://localhost:5000/seller/phone/7894561230
```

## 🔗 API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/seller/pickup-address` | Create pickup address |
| GET | `/seller/phone/:phone` | Get seller by phone |
| POST | `/api/orders/:orderId/cancel` | Cancel order |
| GET | `/api/orders/:orderId` | Get order details |

## ⚡ Quick Commands

```bash
# Run all tests
node test-shiprocket.js

# Test specific endpoint
curl http://localhost:5000/seller/phone/7894561230

# Check backend logs
tail -f logs/app.log

# Restart backend
pkill -f "node index.js" && node index.js
```

## ✅ Success Criteria

- All 6 automated tests pass
- AWB number is visible on order tracking page
- Cancel order button works correctly
- Order status updates to "Cancelled"
- No errors in backend console

## 📝 Notes

- Tests create real shipments in Shiprocket (cancelled immediately)
- Each test run creates a new order
- Pickup address is created with timestamp to avoid duplicates
- Wait 5 seconds between AWB generation and cancellation
