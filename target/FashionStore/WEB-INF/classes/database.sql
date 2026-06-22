CREATE DATABASE IF NOT EXISTS fashion_store;
USE fashion_store;

-- Drop existing tables in reverse dependency order
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS cart_items;
DROP TABLE IF EXISTS cart;
DROP TABLE IF EXISTS product_variants;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(15),
    address TEXT,
    city VARCHAR(50),
    state VARCHAR(50),
    pincode VARCHAR(20),
    country VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    image_url VARCHAR(512),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE CASCADE
);

CREATE TABLE product_variants (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    size VARCHAR(10) NOT NULL,
    stock INT DEFAULT 0,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    UNIQUE(product_id, size)
);

CREATE TABLE cart (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE cart_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cart_id INT NOT NULL,
    variant_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    FOREIGN KEY (cart_id) REFERENCES cart(id) ON DELETE CASCADE,
    FOREIGN KEY (variant_id) REFERENCES product_variants(id) ON DELETE CASCADE,
    UNIQUE(cart_id, variant_id)
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    status VARCHAR(50) DEFAULT 'PENDING',
    delivery_name VARCHAR(100) NOT NULL,
    delivery_phone VARCHAR(15) NOT NULL,
    delivery_address TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    variant_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (variant_id) REFERENCES product_variants(id) ON DELETE CASCADE
);

-- ============================================
-- Insert Categories
-- ============================================
INSERT INTO categories (name, description) VALUES
('men', 'Men Collection'),
('women', 'Women Collection'),
('kids', 'Kids Collection');

-- ============================================
-- MEN'S PRODUCTS (15 items, category_id = 1)
-- ============================================
INSERT INTO products (category_id, name, description, price, image_url) VALUES
(1, 'Casual Shirt', 'Comfortable cotton casual shirt perfect for everyday wear. Breathable fabric with a relaxed fit.', 1299.00, 'assets/images/men/casual-shirt.jpg'),
(1, 'Formal Shirt', 'Premium formal shirt with crisp collar and tailored fit. Ideal for office and business meetings.', 1599.00, 'assets/images/men/formal-shirt.jpg'),
(1, 'Oversized T-Shirt', 'Trendy oversized t-shirt with drop shoulders. Perfect streetwear essential for the modern man.', 899.00, 'assets/images/men/oversized-t-shirt.jpg'),
(1, 'Printed T-Shirt', 'Eye-catching graphic printed t-shirt made from soft jersey cotton. Bold designs for bold personalities.', 799.00, 'assets/images/men/printed-t-shirt.jpg'),
(1, 'Polo T-Shirt', 'Classic polo t-shirt with ribbed collar and two-button placket. Versatile and stylish.', 999.00, 'assets/images/men/polo-t-shirt.jpg'),
(1, 'Hoodie', 'Cozy fleece-lined hoodie with kangaroo pocket. Perfect for layering in cool weather.', 1799.00, 'assets/images/men/hoodie.jpg'),
(1, 'Sweatshirt', 'Premium crew-neck sweatshirt in soft French terry. Minimal design with maximum comfort.', 1499.00, 'assets/images/men/sweatshirt.jpg'),
(1, 'Jacket', 'Classic indigo denim jacket with button closure. Timeless style that never goes out of fashion.', 2499.00, 'assets/images/men/jacket.jpg'),
(1, 'Cargo Pants', 'Functional cargo pants with multiple pockets. Durable cotton twill with a relaxed fit.', 1699.00, 'assets/images/men/cargo-pants.jpg'),
(1, 'Slim Fit Jeans', 'Classic slim fit jeans in medium wash denim. Comfortable 5-pocket design with stretch.', 1899.00, 'assets/images/men/slim-fit-jeans.jpg'),
(1, 'Joggers', 'Athletic joggers with tapered leg and elasticated cuffs. Perfect for workouts and casual outings.', 1299.00, 'assets/images/men/joggers.jpg'),
(1, 'Track Pants', 'Sporty track pants with side stripes and drawstring waist. Lightweight and breathable.', 999.00, 'assets/images/men/track-pants.jpg'),
(1, 'Blazer', 'Slim fit blazer in premium fabric. Sharp tailoring for formal events and smart-casual looks.', 3999.00, 'assets/images/men/blazer.jpg'),
(1, 'Shorts', 'Casual chino shorts in breathable cotton. Perfect for summer days and weekend getaways.', 899.00, 'assets/images/men/shorts.jpg'),
(1, 'Winter Jacket', 'Insulated winter jacket with water-resistant outer shell. Warm quilted lining for extreme cold.', 3499.00, 'assets/images/men/winter-jacket.jpg');

-- ============================================
-- WOMEN'S PRODUCTS (15 items, category_id = 2)
-- ============================================
INSERT INTO products (category_id, name, description, price, image_url) VALUES
(2, 'Kurti', 'Elegant cotton kurti with intricate embroidery. Perfect for festive occasions and daily wear.', 1299.00, 'assets/images/women/kurti.jpg'),
(2, 'Saree', 'Luxurious silk saree with golden zari border. A timeless piece for weddings and celebrations.', 3999.00, 'assets/images/women/saree.jpg'),
(2, 'Crop Top', 'Trendy ribbed crop top with a flattering fit. Pairs perfectly with high-waisted bottoms.', 699.00, 'assets/images/women/crop-top.jpg'),
(2, 'Oversized T-Shirt', 'Relaxed oversized t-shirt in soft cotton. Ultimate comfort meets streetwear chic.', 899.00, 'assets/images/women/oversized-t-shirt.jpg'),
(2, 'Dress', 'Flowing midi dress with floral print. Lightweight fabric perfect for summer brunches.', 2199.00, 'assets/images/women/dress.jpg'),
(2, 'Co-ord Set', 'Matching crop top and skirt co-ord set. Effortlessly coordinated style for any occasion.', 1899.00, 'assets/images/women/co-ord-set.jpg'),
(2, 'Palazzo Pants', 'Wide-leg palazzo pants in flowing fabric. Elegant and comfortable for all-day wear.', 1399.00, 'assets/images/women/palazzo-pants.jpg'),
(2, 'Jeans', 'High-waisted skinny jeans with stretch denim. Figure-flattering fit with premium quality.', 1799.00, 'assets/images/women/jeans.jpg'),
(2, 'Hoodie', 'Cozy oversized hoodie in pastel shades. Soft fleece interior for ultimate warmth.', 1599.00, 'assets/images/women/hoodie.jpg'),
(2, 'Ethnic Gown', 'Stunning floor-length ethnic gown with mirror work. A showstopper for special occasions.', 4499.00, 'assets/images/women/ethnic-gown.jpg'),
(2, 'Skirt', 'Pleated midi skirt in solid color. Versatile piece that transitions from day to night.', 1199.00, 'assets/images/women/skirt.jpg'),
(2, 'Top', 'Elegant blouse top with puff sleeves. Refined details for a polished professional look.', 999.00, 'assets/images/women/top.jpg'),
(2, 'Jacket', 'Chic leather-look jacket with zipper details. Edgy yet sophisticated outerwear essential.', 2999.00, 'assets/images/women/jacket.jpg'),
(2, 'Leggings', 'High-waisted seamless leggings with moisture-wicking fabric. Perfect for yoga and daily wear.', 799.00, 'assets/images/women/leggings.jpg'),
(2, 'Sweatshirt', 'Relaxed fit sweatshirt with embossed logo. Premium French terry for cozy layering.', 1499.00, 'assets/images/women/sweatshirt.jpg');

-- ============================================
-- KIDS' PRODUCTS (15 items, category_id = 3)
-- ============================================
INSERT INTO products (category_id, name, description, price, image_url) VALUES
(3, 'Boys T-Shirt', 'Fun printed t-shirt for boys in vibrant colors. Soft cotton fabric for active kids.', 499.00, 'assets/images/kids/boys-t-shirt.jpg'),
(3, 'Boys Shirt', 'Smart casual shirt for boys with button-down collar. Perfect for school and outings.', 699.00, 'assets/images/kids/boys-shirt.jpg'),
(3, 'Boys Shorts', 'Comfortable cargo shorts for boys with elastic waist. Durable fabric for playground adventures.', 499.00, 'assets/images/kids/boys-shorts.jpg'),
(3, 'Boys Jeans', 'Stylish slim fit jeans for boys with adjustable waist. Soft stretch denim for comfort.', 899.00, 'assets/images/kids/boys-jeans.jpg'),
(3, 'Boys Hoodie', 'Warm zip-up hoodie for boys with fun graphic prints. Fleece lined for extra warmth.', 999.00, 'assets/images/kids/kids-hoodie.jpg'),
(3, 'Girls Frock', 'Beautiful floral print frock for girls. Twirl-worthy design with comfortable cotton fabric.', 899.00, 'assets/images/kids/girls-frock.jpg'),
(3, 'Girls Top', 'Cute ruffle top for girls in pastel shades. Lightweight and breathable for all-day comfort.', 599.00, 'assets/images/kids/girls-top.jpg'),
(3, 'Girls Skirt', 'Tutu-style layered skirt for girls. Playful design perfect for parties and playdates.', 699.00, 'assets/images/kids/girls-skirt.jpg'),
(3, 'Girls Ethnic Wear', 'Traditional lehenga choli set for girls. Festive embroidery with vibrant colors.', 1499.00, 'assets/images/kids/girls-ethnic-wear.jpg'),
(3, 'Kids Co-ord Set', 'Matching top and bottom set for kids. Easy mix-and-match style for everyday wear.', 799.00, 'assets/images/kids/kids-co-ord-set.jpg'),
(3, 'Kids Nightwear', 'Soft cotton pajama set with fun prints. Comfortable sleepwear for sweet dreams.', 699.00, 'assets/images/kids/kids-nightwear.jpg'),
(3, 'Cartoon Printed Wear', 'Adorable cartoon character printed outfit. Favorite characters on super soft fabric.', 599.00, 'assets/images/kids/cartoon-printed-wear.jpg'),
(3, 'Kids Jacket', 'Lightweight windbreaker jacket for kids. Water-resistant with reflective details for safety.', 1299.00, 'assets/images/kids/kids-jacket.jpg'),
(3, 'Party Wear', 'Elegant party outfit for kids with bow tie accent. Perfect for birthdays and celebrations.', 1199.00, 'assets/images/kids/party-wear.jpg'),
(3, 'Winter Wear', 'Warm padded winter suit for kids. Soft fleece lining with cute animal hood design.', 1599.00, 'assets/images/kids/winter-wear.jpg');

-- ============================================
-- Insert Product Variants (S, M, L, XL for ALL products)
-- ============================================
INSERT INTO product_variants (product_id, size, stock) SELECT id, 'S', 20 FROM products;
INSERT INTO product_variants (product_id, size, stock) SELECT id, 'M', 25 FROM products;
INSERT INTO product_variants (product_id, size, stock) SELECT id, 'L', 20 FROM products;
INSERT INTO product_variants (product_id, size, stock) SELECT id, 'XL', 15 FROM products;
