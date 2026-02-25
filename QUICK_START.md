# Quick Start Guide - Sellsathi Application

## 🚀 Current Status

### ✅ Servers Running
- **Backend**: http://localhost:5000/ (Terminal 4)
- **Frontend**: http://localhost:5174/ (Terminal 3)

### ✅ All Features Integrated
- Consumer Dashboard with profile management
- Shiprocket integration endpoints
- Order tracking with AWB display
- Order cancellation functionality

---

## 🎯 Quick Access

### Frontend Application
Open in browser: **http://localhost:5174/**

### Test Login Credentials

**Consumer Accounts:**
- Phone: `+919999999999` (No OTP required)
- Phone: `+918888888888` (No OTP required)
- Phone: `+917777777777` (No OTP required)

**Seller Account:**
- Phone: `+919353469036`
- OTP: `741852`

**Admin Account:**
- Phone: `+917483743936`
- OTP: `123456`

---

## 📋 What to Test

### 1. Consumer Dashboard Features
1. Login with consumer phone number
2. View dashboard with order stats
3. Check product images in orders table
4. Click on "Account Settings" tab
5. Update your display name → Click "Update"
6. Update your email → Click "Update"
7. View "My Orders" tab
8. Click "Track" on any order
9. Download invoice

### 2. Order Tracking
1. Go to any order
2. Click "Track Order"
3. View AWB number (if available)
4. View courier details
5. Test "Cancel Order" button (if order has shipment)

### 3. Wishlist & Addresses
1. Go to "Wishlist" tab
2. Browse products and add to wishlist
3. Go to "Address Book" tab
4. Add new address
5. Edit existing address
6. Delete address

---

## 🔧 Shiprocket Configuration (Optional)

To enable full Shiprocket integration:

1. Open `Sellsathi/back/.env`
2. Add these lines:
```env
SHIPROCKET_EMAIL=your-shiprocket-email@example.com
SHIPROCKET_PASSWORD=your-shiprocket-password
SHIPROCKET_ENABLED=true
```
3. Restart backend server:
   - Stop: Press Ctrl+C in backend terminal
   - Start: `npm start`

---

## 📊 Key Features Implemented

### Consumer Dashboard
✅ Product images beside order numbers  
✅ Editable display name with Update button  
✅ Editable email with Update button  
✅ Payment Methods tab removed  
✅ Live Chat removed  
✅ Professional 2-column layout  
✅ Stats cards (Total, Pending, Delivered, Total Spent)  
✅ Scrollable orders list  
✅ Order details panel  
✅ Date formatting for Firestore Timestamps  

### Shiprocket Integration
✅ Create pickup address endpoint  
✅ Cancel order endpoint  
✅ Seller lookup by phone endpoint  
✅ AWB display on tracking page  
✅ Cancel order button with confirmation  
✅ Cancellation status banner  
✅ Auto courier assignment  
✅ Shipment tracking  

---

## 🐛 Troubleshooting

### Backend Not Running
```bash
cd Sellsathi/back
npm start
```

### Frontend Not Running
```bash
cd Sellsathi/front
npm run dev
```

### Port Already in Use
If you see "EADDRINUSE" error:
1. Find process: `Get-NetTCPConnection -LocalPort 5000`
2. Kill process: `Stop-Process -Id <PID> -Force`
3. Restart server

### Profile Updates Not Working
- Check backend console for errors
- Verify user is logged in
- Check browser console for API errors
- Ensure backend is running on port 5000

---

## 📁 Important Files

### Frontend
- `front/src/pages/consumer/Dashboard.jsx` - Consumer dashboard
- `front/src/pages/marketplace/OrderTracking.jsx` - Order tracking

### Backend
- `back/index.js` - Main server file with all endpoints
- `back/services/shiprocketService.js` - Shiprocket integration
- `back/.env` - Environment variables

### Documentation
- `COMPLETE_MERGE_SUMMARY.md` - Complete overview of all changes
- `VERIFICATION_SUMMARY.md` - Verification of all features
- `CONSUMER_DASHBOARD_UPDATES.md` - Consumer dashboard changes
- `VIJAY_SHIPROCKET_MERGE_SUMMARY.md` - Shiprocket integration details

---

## 🎯 Next Steps

1. **Test Consumer Features**
   - Login and explore dashboard
   - Update profile information
   - Track orders
   - Manage wishlist and addresses

2. **Configure Shiprocket** (if needed)
   - Add credentials to `.env`
   - Restart backend
   - Test order creation with Shiprocket

3. **Production Deployment**
   - Update environment variables
   - Configure Firebase production
   - Set up Razorpay production keys
   - Deploy to production server

---

## 💡 Tips

- Use browser DevTools (F12) to see API calls
- Check backend terminal for server logs
- All test phone numbers work without OTP
- Profile updates are instant (no page refresh needed)
- Order tracking shows real-time data from Firestore

---

## 📞 Support

If you encounter any issues:
1. Check server terminals for error messages
2. Review browser console for frontend errors
3. Verify all environment variables are set
4. Ensure Firebase and Razorpay are configured

---

**Last Updated**: February 25, 2026  
**Status**: ✅ All Systems Operational
