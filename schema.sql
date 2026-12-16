CREATE TABLE IF NOT EXISTS products (
  id TEXT PRIMARY KEY,
  brand TEXT NOT NULL,
  title TEXT NOT NULL,
  category TEXT NOT NULL,
  price REAL NOT NULL,
  old_price REAL DEFAULT 0,
  cost REAL DEFAULT 0,
  sold INTEGER DEFAULT 0,
  views INTEGER DEFAULT 0,
  cart_adds INTEGER DEFAULT 0,
  is_new INTEGER DEFAULT 0,
  is_best INTEGER DEFAULT 0,
  badge TEXT DEFAULT '',
  description TEXT DEFAULT '',
  stock_json TEXT NOT NULL,
  box_json TEXT DEFAULT '',
  image_url TEXT NOT NULL,
  reviews_json TEXT DEFAULT '[]'
);

CREATE TABLE IF NOT EXISTS orders (
  id TEXT PRIMARY KEY,
  customer TEXT NOT NULL,
  phone TEXT NOT NULL,
  address TEXT NOT NULL,
  items_json TEXT NOT NULL,
  discount_pct INTEGER DEFAULT 0,
  vip_discount_pct INTEGER DEFAULT 0,
  total REAL NOT NULL,
  profit REAL NOT NULL,
  status TEXT DEFAULT 'جديد',
  created_at TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS coupons (
  code TEXT PRIMARY KEY,
  pct INTEGER NOT NULL,
  active INTEGER DEFAULT 1
);

CREATE TABLE IF NOT EXISTS vip_customers (
  phone TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  points INTEGER DEFAULT 0,
  tier TEXT DEFAULT 'برونزي',
  total_spent REAL DEFAULT 0
);
