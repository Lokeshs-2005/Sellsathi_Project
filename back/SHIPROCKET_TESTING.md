# Shiprocket Testing Guide

This guide explains how to test the comprehensive Shiprocket integration features.

## Features Implemented

### 1. Backend Enhancements

#### Shiprocket Service (`back/services/shiprocketService.js`)
- ✅ `createPickupAddress(sellerData)` - Create seller pickup address in Shiprocket
- ✅ `cancelOrder(shipmentId, orderId)` - Cancel order and shipment
- ✅ `getShipmentTracking(shipmentId)` - Get shipment tracking details

#### Backend Endpoints (`back/index.js`)
- ✅ `POST /seller/pickup-address` - Create seller pickup address
- ✅ `POST /api/orders/:orderId/cancel` - Cancel order and shipment
- ✅ `GET /seller/phone/:phone` - Fetch seller details by phone number

### 2. Frontend Enhancements

#### OrderTracking Page (`front/src/pages/marketplace/OrderTracking.jsx`)
- ✅ Display AWB number prominently next to Order ID
- ✅ Cancel Order button with confirmation dialog
- ✅ Show cancellation status with visual indicator
- ✅ Disable cancel button for delivered/cancelled orders

### 3. Automated Test Script

#### Test Script (`back/test-shiprocket.js`)
Comprehensive automated testing covering:
1. Create pickup address for seller
2. Fetch seller details by phone number
3. Place test order
4. Verify AWB generation
5. Cancel order
6. Verify cancellation

## Setup Instructions

### Prerequisites

1. **Shiprocket Account**: Sign up at [shiprocket.in](https://shiprocket.in)
2. **API Credentials**: Get your email and password from Shiprocket dashboard
3. **Environment Variables**: Configure in `back/.env`

```env
# Shiprocket Configuration
SHIPROCKET_EMAIL=your-email@example.com
SHIPROCKET_PASSWORD=your-password
SHIPROCKET_API_URL=https://apiv2.shiprocket.in/v1/external
SHIPROCKET_WEBHOOK_SECRET=your-webhook-secret
SHIPROCKET_ENABLED=true
```

### Installation

```bash
# Install dependencies (if not already done)
cd back
npm install axios dotenv
```

## Running Tests

### Automated Test Suite

Run the comprehensive test script:

```bash
cd back
node test-shiprocket.js
```

**Expected Output:**
```
============================================================
🚀 SHIPROCKET INTEGRATION TEST SUITE
============================================================

📋 STEP: Creating Pickup Address
✅ Pickup address created successfully
   Response: { ... }

📋 STEP: Fetching Seller Details by Phone
✅ Seller details fetched successfully
   Seller: { ... }

📋 STEP: Placing Test Order (COD)
✅ Order placed successfully
   Order ID: "abc123..."

📋 STEP: Verifying AWB Generation
✅ Waiting 5 seconds for Shiprocket to process...
✅ AWB Number generated successfully
   AWB: "1234567890"
   Shipment ID: "12345"

📋 STEP: Cancelling Order
✅ Order cancelled successfully

📋 STEP: Verifying Order Cancellation
✅ Order cancellation verified

============================================================
📊 TEST RESULTS SUMMARY
============================================================
✅ 1. Create Pickup Address: PASSED
✅ 2. Fetch Seller by Phone: PASSED
✅ 3. Place Order: PASSED
✅ 4. AWB Generation: PASSED
✅ 5. Cancel Order: PASSED
✅ 6. Verify Cancellation: PASSED

------------------------------------------------------------
Total Tests: 6
Passed: 6
Failed: 0
Success Rate: 100.0%
============================================================
```

### Manual Testing

#### 1. Test Pickup Address Creation

```bash
curl -X POST http://localhost:5000/seller/pickup-address \
  -H "Content-Type: application/json" \
  -d '{
    "sellerData": {
      "pickup_location": "Seller_Test_123",
      "name": "Test Seller",
      "email": "seller@example.com",
      "phone": "7894561230",
      "address": "123 Test Street",
      "address_2": "Near Market",
      "city": "Bangalore",
      "state": "Karnataka",
      "country": "India",
      "pin_code": "560001"
    }
  }'
```

#### 2. Test Fetch Seller by Phone

```bash
curl http://localhost:5000/seller/phone/7894561230
```

#### 3. Test Order Placement

Place an order through the frontend or use the API:

```bash
curl -X POST http://localhost:5000/payment/cod-order \
  -H "Content-Type: application/json" \
  -d '{
    "cartItems": [
      {
        "id": "product-1",
        "name": "Test Product",
        "price": 999,
        "quantity": 1
      }
    ],
    "customerInfo": {
      "firstName": "John",
      "lastName": "Doe",
      "email": "john@example.com",
      "phone": "9876543210",
      "address": {
        "name": "John Doe",
        "address": "456 Customer St",
        "city": "Mumbai",
        "state": "Maharashtra",
        "pincode": "400001",
        "phone": "9876543210"
      }
    },
    "amount": 999,
    "uid": "test-user-123"
  }'
```

#### 4. Test Order Cancellation

```bash
curl -X POST http://localhost:5000/api/orders/{orderId}/cancel \
  -H "Content-Type: application/json"
```

Replace `{orderId}` with the actual order ID from step 3.

## Frontend Testing

### View Order with AWB

1. Start the frontend: `cd front && npm run dev`
2. Navigate to: `http://localhost:3000/order-tracking?orderId={orderId}`
3. Verify:
   - AWB number is displayed prominently
   - Cancel Order button is visible (if order is not delivered/cancelled)
   - Order timeline shows correct status

### Test Order Cancellation

1. Click "Cancel Order" button
2. Confirm cancellation in the dialog
3. Verify:
   - Order status changes to "Cancelled"
   - Cancellation banner appears
   - Cancel button is hidden

## Test Data

### Seller Phone Number
```
7894561230
```

### Test Pickup Address
```json
{
  "pickup_location": "Seller_Test_123",
  "name": "Test Seller",
  "email": "seller@example.com",
  "phone": "7894561230",
  "address": "123 Test Street",
  "address_2": "Near Market",
  "city": "Bangalore",
  "state": "Karnataka",
  "country": "India",
  "pin_code": "560001"
}
```

### Test Order
```json
{
  "customerName": "Test Customer",
  "customerEmail": "customer@example.com",
  "customerPhone": "9876543210",
  "shippingAddress": {
    "name": "Test Customer",
    "address": "456 Customer Street",
    "city": "Mumbai",
    "state": "Maharashtra",
    "pincode": "400001",
    "phone": "9876543210"
  },
  "items": [
    {
      "id": "test-1",
      "name": "Test Product",
      "price": 999,
      "quantity": 1
    }
  ],
  "total": 999,
  "paymentMethod": "COD"
}
```

## Troubleshooting

### Issue: AWB Not Generated

**Possible Causes:**
- Shiprocket API credentials incorrect
- Pickup location not registered
- Invalid address details
- Shiprocket service disabled

**Solution:**
1. Check `.env` file for correct credentials
2. Verify pickup address is created first
3. Check backend logs for detailed error messages
4. Ensure `SHIPROCKET_ENABLED=true`

### Issue: Order Cancellation Fails

**Possible Causes:**
- Order doesn't have shipmentId
- Shipment already delivered
- Invalid shipment ID

**Solution:**
1. Verify order has `shipmentId` field
2. Check order status (can't cancel delivered orders)
3. Check Shiprocket dashboard for shipment status

### Issue: Seller Not Found by Phone

**Possible Causes:**
- Seller not registered in database
- Phone number format mismatch
- Seller document missing phone field

**Solution:**
1. Verify seller exists in `sellers` collection
2. Check phone number format (should match exactly)
3. Ensure seller document has `phone` field

## API Response Examples

### Successful Pickup Address Creation
```json
{
  "success": true,
  "message": "Pickup address created successfully",
  "pickupId": 12345
}
```

### Successful Order Cancellation
```json
{
  "success": true,
  "message": "Order cancelled successfully"
}
```

### Seller Details Response
```json
{
  "success": true,
  "seller": {
    "uid": "seller-uid-123",
    "shopName": "Test Shop",
    "phone": "7894561230",
    "category": "Electronics",
    "address": "123 Test Street, Bangalore",
    "sellerStatus": "APPROVED",
    "email": "seller@example.com",
    "fullName": "Test Seller"
  }
}
```

## Notes

- **Test Mode**: The test script creates real shipments in Shiprocket. Cancel them immediately to avoid charges.
- **Rate Limits**: Shiprocket has API rate limits. Wait between tests if you hit limits.
- **Webhook**: For production, configure webhook URL in Shiprocket dashboard to receive real-time updates.
- **Pickup Locations**: Each seller should have a unique pickup location registered.

## Support

For issues or questions:
1. Check backend logs: `back/logs/`
2. Review Shiprocket API documentation: [docs.shiprocket.in](https://docs.shiprocket.in)
3. Check Shiprocket dashboard for shipment status
4. Contact Shiprocket support for API-related issues
