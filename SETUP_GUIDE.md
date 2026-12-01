# AuraCraft E-Commerce — Step-by-Step Setup & Deployment Guide

Welcome! Your **AuraCraft** e-commerce website is ready. It already works out-of-the-box in **Sandbox Demo Mode**, and you can plug in real **Test API Keys** anytime.

---

## 1. Preview Locally Right Now (No Node.js Needed)

1. Open PowerShell or Command Prompt inside the `ecommerce_store` folder.
2. Run:
   ```powershell
   python -m http.server 3000 --directory public
   ```
3. Open your browser and go to: **`http://localhost:3000`**
4. Try everything:
   - Search & filter the **8 lifestyle products**
   - Click any product to open its quick-view modal
   - Add items to the **Cart**, enter a 6-digit pincode (e.g. `500001`), and check shipping
   - Click **Sign In** (use **Quick Demo Sign-In**)
   - Complete **Express Checkout** (simulates Razorpay Test Mode + generates a Shiprocket AWB tracking code)
   - Click **Orders** in the top bar to see your order & tracking!

---

## 2. How to Get Your 4 Free Test API Keys

### A. Firebase (Customer Login / Sign Up)
1. Go to [console.firebase.google.com](https://console.firebase.google.com/) and create a free project.
2. Go to **Build → Authentication → Get Started** and enable **Email/Password**.
3. Go to **Project Settings (gear icon) → Your Apps → Web (`</>`)** to copy `apiKey`, `authDomain`, `projectId`, and `appId`.
4. Paste them into `public/js/config.js` under `firebase`.

### B. Supabase (Cloud Database for Products & Orders)
1. Go to [supabase.com](https://supabase.com/) and create a free project.
2. Open **SQL Editor**, paste the contents of `supabase_schema.sql`, and click **Run**.
3. Go to **Project Settings → API** and copy the **Project URL** and **anon public key**.
4. Paste them into `public/js/config.js` under `supabase` (and in Vercel Environment Variables).

### C. Razorpay (Test Payment Gateway)
1. Go to [dashboard.razorpay.com](https://dashboard.razorpay.com/) and sign up.
2. Switch the top toggle to **Test Mode**.
3. Go to **Account & Settings → API Keys → Generate Test Key**.
4. Paste the **Key ID** (`rzp_test_...`) into `public/js/config.js` under `razorpay.keyId`.
5. Keep your **Key Secret** safe—add both `RAZORPAY_KEY_ID` and `RAZORPAY_KEY_SECRET` in Vercel Environment Variables.

### D. Shiprocket (Delivery Partner Test API)
1. Create a free account at [app.shiprocket.in](https://app.shiprocket.in/).
2. Go to **Settings → API → Configure → Create an API User** (use a dedicated API email & password).
3. Add `SHIPROCKET_EMAIL`, `SHIPROCKET_PASSWORD`, and `SHIPROCKET_PICKUP_PINCODE` (e.g., `500001`) to Vercel Environment Variables.

---

## 3. Deploy to Vercel (Free & Live in 2 Minutes)

### Option 1: Using GitHub + Vercel Website (Easiest — No CLI needed!)
1. Create a free account at [github.com](https://github.com/) and upload the `ecommerce_store` folder to a new repository.
2. Go to [vercel.com](https://vercel.com/), sign in with GitHub, and click **Add New → Project**.
3. Select your repository.
4. Open **Environment Variables** and add the keys from `.env.example` (`SUPABASE_URL`, `SUPABASE_ANON_KEY`, `RAZORPAY_KEY_ID`, `RAZORPAY_KEY_SECRET`, `SHIPROCKET_EMAIL`, `SHIPROCKET_PASSWORD`, `SHIPROCKET_PICKUP_PINCODE`).
5. Click **Deploy**! Vercel will give you a live `https://your-store.vercel.app` URL that you can share with your friend.

### Option 2: Using Vercel CLI (If you install Node.js)
1. Install Node.js LTS from [nodejs.org](https://nodejs.org/).
2. Inside `ecommerce_store`, run:
   ```powershell
   npm install
   npx vercel
   ```
