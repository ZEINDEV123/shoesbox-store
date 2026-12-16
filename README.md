# SHOESBOX — Production Sneaker E-Commerce Platform

Live URL: https://shoesbox-store.kyvex-sy.workers.dev

## Architecture
- **Frontend & Edge API**: Cloudflare Workers (`shoesbox-store`)
- **Database**: Cloudflare D1 (`shoesbox-db`)
- **Security**: Admin password stored as Cloudflare Worker Secret (`ADMIN_PASSWORD`) with HMAC-SHA256 bearer session tokens.
- **Features**:
  - Atomic server-side stock validation & real order persistence
  - SHOESBOX AI shoe recommender
  - VIP Loyalty tiers & automatic points/discounts
  - Smart Analytics (Most Viewed, Best Sellers, Cart Abandonment, Monthly Profit, Completion Rate)
  - 3-click logo secret Admin Command Center
