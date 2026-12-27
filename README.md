# SaralHisab — Simple Offline Accounting & Billing App

A zero-install, 100% offline, TallyPrime-inspired business billing, khata, stock, and accounting application designed so anyone can use it effortlessly.

## Host Online as a Free Installable Website (Mobile & PC)
Because `saral-hisab` is a 100% static **PWA (Progressive Web App)** with `manifest.webmanifest` and offline service worker `sw.js`, you can publish it online in 1 minute with no server setup:
- **Netlify Drop:** Drag and drop the `saral-hisab` folder onto `app.netlify.com/drop` to get an instant free HTTPS website URL.
- **GitHub Pages / Cloudflare Pages / Vercel:** Upload the folder and deploy as a static site.
- **Install on Phone / PC:** Open your live HTTPS URL in Chrome or Edge and tap **Install Website as App** (or **Add to Home Screen** on iPhone/Android) — it runs full-screen and works offline!

## How to Run Locally on Localhost
- Double-click **`Start_Localhost.bat`** (or run `server.ps1`) to serve the site at `http://localhost:8080/` with full PWA/Service Worker support.

## How to Run Locally Like a Desktop App
1. Double-click **`Start_SaralHisab.bat`** to open it in a clean standalone app window (no address bar or browser tabs).
2. *(Optional)* Double-click **`Create_Desktop_Shortcut.bat`** once to add a **SaralHisab** icon directly to your Windows Desktop.
3. Alternatively, you can still open **`index.html`** directly in Chrome or Microsoft Edge.
4. No internet, server, Node.js, or Python installation required.

## Key Features
- **Simple & Tally Pro Mode Toggle**: Switch between uncluttered **Simple Mode** and full **Tally Pro Mode** anytime.
- **Seller & Bank/UPI Branding**: Store shop/business name, owner/contact person, phone, email, address, state, GSTIN, Bank A/C, IFSC, UPI ID, and invoice terms (`Settings` or inline `Edit Seller` on Create Bill) — all printed neatly on bills and statements.
- **44+ Built-in & Custom Units**: Built-in catalog (`Pcs`, `Kg`, `Gm`, `Quintal`, `Ton`, `Ltr`, `Ml`, `Box`, `Bag`, `Bottle`, `Dozen`, `Sq.Ft`, `Service`, etc.) plus custom units right inside Items and Create Bill.
- **Complete Buyer & Walk-in Details**: Pick saved Parties (`Edit Buyer` + full Khata/contact preview) or enter Direct/Walk-in buyer/supplier Name, Contact Number, State (auto `CGST/SGST` vs `IGST`), Address, GSTIN, and `+ Save as Party`.
- **On-Screen Invoice Preview & Print**: Preview any bill before saving or print/save PDF cleanly anytime.
- **Simple Dashboard & Billing**: Live cash/bank balances, To Receive (Udhaar), To Pay, Sales, Expenses, Estimated Profit, Sale/Purchase Bills, Credit/Debit Notes, and optional GST invoices.
- **Tally Pro Accounting**: Chart of Accounts (Groups & Ledgers), multi-line Dr/Cr Journal Vouchers (`F7`), Cost Centres, Bank Reconciliation (BRS + CSV Auto-Match), and Bill-by-Bill Aging (`0–30 / 31–60 / 61–90+` days).
- **Auto Reports & Exports**: Day Book, Profit & Loss, Balance Sheet, Trial Balance, GST Summary, Stock Valuation, Ratio Analysis, CSV (Excel-safe), JSON Backup/Restore, and Tally XML Export.
