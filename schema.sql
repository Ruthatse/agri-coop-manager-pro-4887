-- Schema for AgriCoop Manager

-- Stocks Table
CREATE TABLE IF NOT EXISTS stocks (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    lot_number TEXT UNIQUE NOT NULL,
    member_name TEXT NOT NULL,
    product_type TEXT NOT NULL,
    weight DECIMAL(10,2) NOT NULL,
    quality TEXT NOT NULL,
    parcel_origin TEXT,
    status TEXT DEFAULT 'Available',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Transactions Table
CREATE TABLE IF NOT EXISTS transactions (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    type TEXT NOT NULL, -- 'Income', 'Expense'
    category TEXT NOT NULL,
    amount DECIMAL(15,2) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Credits Table
CREATE TABLE IF NOT EXISTS credits (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    member_name TEXT NOT NULL,
    amount DECIMAL(15,2) NOT NULL,
    interest_rate DECIMAL(5,2) DEFAULT 5.0,
    status TEXT DEFAULT 'Pending',
    due_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Input Orders Table
CREATE TABLE IF NOT EXISTS input_orders (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    member_name TEXT NOT NULL,
    item_name TEXT NOT NULL,
    quantity INTEGER NOT NULL,
    total_price DECIMAL(15,2),
    status TEXT DEFAULT 'Ordered',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Enable Public Access for Demo
ALTER TABLE stocks ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Public Access" ON stocks FOR ALL USING (true) WITH CHECK (true);
ALTER TABLE transactions ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Public Access" ON transactions FOR ALL USING (true) WITH CHECK (true);
ALTER TABLE credits ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Public Access" ON credits FOR ALL USING (true) WITH CHECK (true);
ALTER TABLE input_orders ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Public Access" ON input_orders FOR ALL USING (true) WITH CHECK (true);