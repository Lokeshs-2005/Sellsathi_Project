# Shiprocket Direct API Test Script

## Overview
`test-shiprocket-direct.js` is a standalone test script that tests Shiprocket API directly without any Firebase dependency. It creates test orders, verifies AWB generation, checks for QR/barcode labels, and automatically cleans up test data.

## Features

✅ **No Firebase Dependency** - Direct Shiprocket API calls only  
✅ **Complete Test Flow** - Authentication → Order → AWB → Label → Cleanup  
✅ **AWB Polling** - Automatically waits for AWB generation (up to 1 minute)  
✅ **QR/Barcode Verification** - Checks for shipping label and manifest URLs  
✅ **Order Listing** - Shows all orders in your Shiprocket account  
✅ **Automatic Cleanup** - Cancels test orders after verification  
✅ **Detailed Logging** - Comprehensive output with emojis and formatting  
✅ **Error Handling** - Graceful error handling with detailed messages  

## Prerequisites

1. **Environment Variables** - Ensure `.env` file has:
   ```env
   SHIPROCKET_EMAIL=your-email@example.com
   SHIPROCKET_PASSWORD=your-password
   SHIPROCKET_API_URL=https://apiv2.shiprocket.in/v1/external
   ```

2. **Node.js Dependencies**:
   ```bash
   npm install axios dotenv
   ```

## Usage

### Run the Test
```bash
node test-shiprocket-direct.js
```

### Expected Output
```
═══════════════════════════════════════════════════════════
🚀 STANDALONE SHIPROCKET API TEST
   Direct API Testing (No Firebase Dependency)
═══════════════════════════════════════════════════════════

═══════════════════════════════════════════════════════════
📋 STEP 1: Authenticate with Shiprocket
═══════════════════════════════════════════════════════════

✅ Authentication successful

📊 Token (first 20 chars):
"eyJ0eXAiOiJKV1QiLCJ..."

═══════════════════════════════════════════════════════════
📋 STEP 2: Create Test Order
═══════════════════════════════════════════════════════════

✅ Test order created successfully

📊 Order ID:
12345

📊 Shipment ID:
67890

═══════════════════════════════════════════════════════════
📋 STEP 3: Poll for AWB Generation
═══════════════════════════════════════════════════════════

✅ Polling for AWB (max 12 attempts, 5s interval)

────────────────────────────────────────────────────────────
Attempt 1/12
────────────────────────────────────────────────────────────

✅ AWB Number generated successfully!

═══════════════════════════════════════════════════════════
📋 STEP 4: Check for Label/Manifest (QR Code/Barcode)
═══════════════════════════════════════════════════════════

✅ Label generation response received
✅ ✓ Label URL available (contains QR/Barcode)

═══════════════════════════════════════════════════════════
📋 STEP 5: List All Orders in Shiprocket Account
═══════════════════════════════════════════════════════════

✅ Found 10 orders

═══════════════════════════════════════════════════════════
📋 STEP 6: Delete Test Order (Cleanup)
═══════════════════════════════════════════════════════════

✅ Order cancellation successful

═══════════════════════════════════════════════════════════
📋 TEST SUMMARY REPORT
═══════════════════════════════════════════════════════════

✅ 1. Authentication              PASSED
✅ 2. Order Creation              PASSED
✅ 3. AWB Generation              PASSED
✅ 4. Label/QR Check              PASSED
✅ 5. Order Listing               PASSED
✅ 6. Cleanup                     PASSED

────────────────────────────────────────────────────────────
📊 Total Tests: 6
✅ Passed: 6
❌ Failed: 0
📈 Success Rate: 100.0%
────────────────────────────────────────────────────────────

📝 Test Data:
   Order ID: 12345
   Shipment ID: 67890
   AWB Number: ABC123456789

═══════════════════════════════════════════════════════════
🎉 ALL TESTS PASSED!
═══════════════════════════════════════════════════════════
```

## Test Flow

### 1. Authentication
- Logs into Shiprocket using credentials from `.env`
- Obtains authentication token for subsequent API calls

### 2. Create Test Order
- Creates a prepaid order with dummy data:
  - **Customer**: Test Customer, 9876543210
  - **Address**: 123 Test Street, Mumbai, 400001
  - **Product**: Test Product, ₹999, Qty: 1
  - **Payment**: Prepaid
- Order ID is prefixed with `TEST_ORDER_` for easy identification

### 3. Poll for AWB Generation
- Polls Shiprocket API every 5 seconds (max 12 attempts = 1 minute)
- Checks shipment status for AWB code
- Displays courier assignment and tracking details

### 4. Check Label/Manifest
- Generates shipping label (contains QR code and barcode)
- Attempts to generate manifest
- Displays URLs for label and manifest documents

### 5. List All Orders
- Fetches recent orders from Shiprocket account
- Displays order details including AWB and courier info
- Identifies test orders for cleanup tracking

### 6. Cleanup
- Cancels the test order
- Removes test data from Shiprocket account
- Provides manual cleanup instructions if automatic cleanup fails

## Test Data

The script uses the following dummy data:

```javascript
{
  customer: {
    name: 'Test Customer',
    phone: '9876543210',
    email: 'testcustomer@example.com'
  },
  address: {
    street: '123 Test Street',
    area: 'Near Test Market',
    city: 'Mumbai',
    state: 'Maharashtra',
    pincode: '400001',
    country: 'India'
  },
  product: {
    name: 'Test Product',
    sku: 'TEST-SKU-001',
    price: 999,
    quantity: 1
  },
  shipping: {
    length: 10,
    breadth: 10,
    height: 10,
    weight: 0.5
  },
  payment: 'Prepaid'
}
```

## Configuration

### Polling Settings
```javascript
const POLL_INTERVAL = 5000;      // 5 seconds between polls
const MAX_POLL_ATTEMPTS = 12;    // Maximum 12 attempts (1 minute)
```

### Test Order Prefix
```javascript
const TEST_ORDER_PREFIX = 'TEST_ORDER_';  // Identifies test orders
```

## Exit Codes

- **0**: All tests passed
- **1**: One or more tests failed

## Troubleshooting

### Authentication Failed
- Verify `SHIPROCKET_EMAIL` and `SHIPROCKET_PASSWORD` in `.env`
- Check if credentials are correct in Shiprocket dashboard
- Ensure no extra spaces or quotes in environment variables

### AWB Generation Timeout
- Shiprocket may take longer during peak hours
- Increase `MAX_POLL_ATTEMPTS` if needed
- Check Shiprocket dashboard for order status
- Verify pickup location is configured in Shiprocket

### Label Generation Failed
- AWB must be generated before label can be created
- Some couriers may not support automatic label generation
- Check Shiprocket dashboard for manual label download

### Cleanup Failed
- Order may be in a state that cannot be cancelled
- Manual cleanup may be required from Shiprocket dashboard
- Look for orders with prefix `TEST_ORDER_` in your account

## Comparison with Other Test Scripts

| Feature | test-shiprocket-direct.js | test-shiprocket.js |
|---------|---------------------------|-------------------|
| Firebase Dependency | ❌ No | ✅ Yes |
| Backend Server Required | ❌ No | ✅ Yes |
| Direct API Testing | ✅ Yes | ❌ No |
| AWB Polling | ✅ Yes | ✅ Yes |
| Label Verification | ✅ Yes | ❌ No |
| Order Listing | ✅ Yes | ❌ No |
| Automatic Cleanup | ✅ Yes | ✅ Yes |

## Notes

- Test orders are marked with `TEST_ORDER_` prefix for easy identification
- All test orders are automatically cancelled after verification
- If automatic cleanup fails, manual cleanup instructions are provided
- The script uses prepaid payment method for faster AWB generation
- Dummy data is used to avoid any real customer information

## API Endpoints Used

1. `POST /auth/login` - Authentication
2. `POST /orders/create/adhoc` - Create order
3. `GET /orders/show/:id` - Get order details
4. `POST /courier/generate/label` - Generate shipping label
5. `POST /manifests/generate` - Generate manifest
6. `GET /orders` - List orders
7. `POST /orders/cancel` - Cancel order

## Support

For issues or questions:
1. Check Shiprocket API documentation: https://apidocs.shiprocket.in
2. Review error messages in the test output
3. Verify environment variables are correctly set
4. Check Shiprocket dashboard for order status
