-- Run this in your Supabase SQL Editor (https://supabase.com -> SQL Editor)
-- It creates the `products` and `orders` tables and inserts 8 lifestyle products.

create table if not exists products (
  id text primary key,
  name text not null,
  category text not null,
  price integer not null,
  original_price integer not null,
  rating numeric(2,1) default 4.5,
  reviews_count integer default 0,
  badge text,
  image_url text not null,
  description text not null,
  highlights jsonb default '[]'::jsonb,
  stock integer default 25,
  created_at timestamp with time zone default timezone('utc'::text, now())
);

create table if not exists orders (
  id text primary key,
  user_email text not null,
  customer_name text not null,
  phone text not null,
  address text not null,
  pincode text not null,
  items jsonb not null,
  subtotal integer not null,
  shipping_fee integer not null,
  total integer not null,
  payment_id text,
  razorpay_order_id text,
  payment_status text default 'paid',
  delivery_partner text default 'Shiprocket Express',
  awb_code text,
  tracking_status text default 'Order Confirmed',
  created_at timestamp with time zone default timezone('utc'::text, now())
);

-- Enable Row Level Security with open read for products and demo-friendly insert/select for orders
alter table products enable row level security;
alter table orders enable row level security;

create policy "Public read products" on products for select using (true);
create policy "Public read orders" on orders for select using (true);
create policy "Public insert orders" on orders for insert with check (true);
