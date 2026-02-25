# 🛍️ Sellsathi - Complete E-Commerce Platform

[![Status](https://img.shields.io/badge/Status-Production%20Ready-success)](https://github.com/Lokeshs-2005/sellsathi)
[![License](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Node](https://img.shields.io/badge/Node-24.x-green)](https://nodejs.org/)
[![React](https://img.shields.io/badge/React-18.3-blue)](https://reactjs.org/)

A fully integrated e-commerce platform with payment processing, order management, automated shipping, and comprehensive dashboards for consumers, sellers, and administrators.

## 🌟 Live Demo

- **Frontend**: [Coming Soon]
- **Admin Panel**: [Coming Soon]

## 📸 Screenshots

[Add screenshots here]

---

## 🚀 Quick Start

### Start Servers

**Backend:**
```bash
cd "Sellsathi latest one/Sellsathi/back"
node index.js
```

**Frontend:**
```bash
cd "Sellsathi latest one/Sellsathi/front"
npm run dev
```

### Access Application

- **Frontend:** http://localhost:5173
- **Backend:** http://localhost:5000
- **Dashboard:** http://localhost:5173/dashboard

---

## 🎯 Features

### Payment System
- ✅ Razorpay integration (Cards, UPI, Netbanking, Wallets)
- ✅ Cash on Delivery
- ✅ Real-time payment verification
- ✅ Secure payment processing

### Order Management
- ✅ Real-time order creation
- ✅ Order tracking
- ✅ Invoice generation (PDF)
- ✅ Email notifications
- ✅ Order history

### User Dashboard
- ✅ Order statistics
- ✅ Order details with timeline
- ✅ Wishlist management
- ✅ Address book
- ✅ Payment methods
- ✅ Account settings
- ✅ Help & support

---

## 🧪 Testing

### Test Payment

**Test Card:**
```
Card Number: 4111 1111 1111 1111
CVV: 123
Expiry: 12/25
Name: Test User
```

### Test Flow

1. Browse products
2. Add to cart
3. Checkout
4. Enter shipping address
5. Select payment method
6. Complete payment
7. View order in dashboard

---

## 📚 Documentation

### Quick Start
- **QUICK_START.md** - Quick start guide for users and developers

### Development Documentation
All development documentation, reports, and summaries are organized in:
- **documentationAtDev/** - Development documentation archive
  - Integration summaries
  - Feature documentation
  - Verification reports
  - Implementation checklists
  - See `documentationAtDev/INDEX.md` for complete list

---

## 🔧 Tech Stack

### Frontend
- React 18
- Vite
- Tailwind CSS
- Lucide React
- Firebase Auth
- Framer Motion

### Backend
- Node.js
- Express
- Firebase Admin SDK
- Razorpay SDK
- PDFKit
- Nodemailer

### Database
- Cloud Firestore

---

## 📡 API Endpoints

### Orders
- `GET /api/user/:uid/orders` - Fetch user orders
- `GET /api/orders/:orderId` - Get order by ID
- `GET /api/invoice/:orderId` - Download invoice

### Payment
- `POST /payment/create-order` - Create Razorpay order
- `POST /payment/verify` - Verify payment
- `POST /payment/cod-order` - Create COD order

### Wishlist
- `GET /api/user/:uid/wishlist` - Fetch wishlist
- `POST /api/user/:uid/wishlist/add` - Add to wishlist
- `POST /api/user/:uid/wishlist/remove` - Remove from wishlist

### Address
- `POST /api/user/:uid/address/save` - Save address
- `POST /api/user/:uid/address/delete` - Delete address

---

## 🔒 Environment Variables

**Backend (.env):**
```env
RAZORPAY_KEY_ID=rzp_test_xxx
RAZORPAY_KEY_SECRET=xxx
MAILER_GOOGLE_USER_EMAIL=xxx@gmail.com
MAILER_GOOGLE_USER_PASSWORD=xxx
```

---

## 📦 Installation

### Prerequisites
- Node.js 16+
- npm or yarn
- Firebase project
- Razorpay account

### Setup

1. **Clone repository**
```bash
git clone <repository-url>
cd Sellsathi
```

2. **Install backend dependencies**
```bash
cd back
npm install
```

3. **Install frontend dependencies**
```bash
cd ../front
npm install
```

4. **Configure environment**
- Copy `.env.example` to `.env`
- Add your API keys

5. **Start servers**
```bash
# Backend
cd back
node index.js

# Frontend (new terminal)
cd front
npm run dev
```

---

## 🎨 Dashboard Sections

1. **Dashboard** - Order statistics and recent orders
2. **My Orders** - Complete orders table
3. **Wishlist** - Saved products
4. **Address Book** - Delivery addresses
5. **Payment Methods** - Available payment options
6. **Account Settings** - User information
7. **Help & Support** - Support resources

---

## ✅ Testing Checklist

- [ ] User registration/login
- [ ] Browse products
- [ ] Add to cart
- [ ] Checkout process
- [ ] Razorpay payment
- [ ] COD order
- [ ] View orders in dashboard
- [ ] Track order
- [ ] Download invoice
- [ ] Manage wishlist
- [ ] Manage addresses

---

## 🚀 Deployment

### Frontend (Vercel/Netlify)
1. Build: `npm run build`
2. Deploy `dist` folder

### Backend (Heroku/Railway)
1. Add `Procfile`: `web: node index.js`
2. Set environment variables
3. Deploy

---

## 📞 Support

### Issues?
1. Check browser console (F12)
2. Check backend logs
3. Verify environment variables
4. Clear browser cache
5. Restart servers

### Contact
- Email: support@sellsathi.com
- Phone: 1800-123-4567

---

## 📄 License

MIT License - See LICENSE file

---

## 🎉 Credits

Built with ❤️ by the Sellsathi Team

---

**Status:** 🟢 Production Ready  
**Version:** 2.0  
**Last Updated:** February 25, 2026  

**Start building your e-commerce empire!** 🚀
