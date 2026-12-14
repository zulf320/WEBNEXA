

CREATE TABLE IF NOT EXISTS users (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(120) NOT NULL,
 email VARCHAR(190) NOT NULL UNIQUE,
 password_hash VARCHAR(255) NOT NULL,
 role ENUM('admin','customer') NOT NULL DEFAULT 'customer',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS categories (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL UNIQUE,
 slug VARCHAR(120) NOT NULL UNIQUE,
 description VARCHAR(255) DEFAULT NULL
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS services (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 category_id BIGINT UNSIGNED NULL,
 name VARCHAR(160) NOT NULL,
 slug VARCHAR(180) NOT NULL UNIQUE,
 description TEXT,
 base_price BIGINT UNSIGNED NOT NULL DEFAULT 0,
 estimated_days SMALLINT UNSIGNED NOT NULL DEFAULT 7,
 is_active TINYINT(1) NOT NULL DEFAULT 1,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_services_category FOREIGN KEY(category_id) REFERENCES categories(id) ON DELETE SET NULL
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS packages (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 service_id BIGINT UNSIGNED NOT NULL,
 name ENUM('Basic','Professional','Premium') NOT NULL,
 price BIGINT UNSIGNED NOT NULL,
 features JSON NULL,
 revision_count TINYINT UNSIGNED NOT NULL DEFAULT 1,
 FOREIGN KEY(service_id) REFERENCES services(id) ON DELETE CASCADE
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS orders (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 order_code VARCHAR(40) NOT NULL UNIQUE,
 customer_id BIGINT UNSIGNED NOT NULL,
 total_amount BIGINT UNSIGNED NOT NULL,
 payment_method VARCHAR(40) NOT NULL,
 payment_status ENUM('unpaid','pending_confirmation','paid','refunded') NOT NULL DEFAULT 'unpaid',
 work_status ENUM('waiting_payment','received','in_progress','revision','completed','cancelled') NOT NULL DEFAULT 'waiting_payment',
 project_brief TEXT,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY(customer_id) REFERENCES users(id)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS order_items (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 order_id BIGINT UNSIGNED NOT NULL,
 service_id BIGINT UNSIGNED NULL,
 package_name VARCHAR(40) NOT NULL,
 unit_price BIGINT UNSIGNED NOT NULL,
 FOREIGN KEY(order_id) REFERENCES orders(id) ON DELETE CASCADE,
 FOREIGN KEY(service_id) REFERENCES services(id) ON DELETE SET NULL
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS portfolio (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 title VARCHAR(160) NOT NULL,
 category VARCHAR(100) NOT NULL,
 description TEXT,
 image_path VARCHAR(255),
 demo_url VARCHAR(255),
 technologies VARCHAR(255),
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS testimonials (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 customer_name VARCHAR(120) NOT NULL,
 content TEXT NOT NULL,
 rating TINYINT UNSIGNED NOT NULL DEFAULT 5,
 is_published TINYINT(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS articles (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 title VARCHAR(180) NOT NULL,
 slug VARCHAR(200) NOT NULL UNIQUE,
 excerpt TEXT,
 body LONGTEXT,
 published_at DATETIME NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

INSERT IGNORE INTO categories(name,slug,description) VALUES
('Bisnis','bisnis','Website untuk kebutuhan bisnis dan perusahaan'),
('Toko Online','toko-online','Website katalog dan perdagangan digital'),
('Pendidikan','pendidikan','Website sekolah dan pendidikan'),
('Personal','personal','Website portofolio dan personal'),
('Sistem','sistem','Aplikasi dan sistem informasi custom');

INSERT IGNORE INTO services(category_id,name,slug,description,base_price,estimated_days) VALUES
(1,'Landing Page Profesional','landing-page-profesional','Halaman promosi responsif untuk produk dan kampanye.',350000,5),
(1,'Website Company Profile','website-company-profile','Website profil bisnis dan perusahaan.',650000,8),
(2,'Website Toko Online','website-toko-online','Katalog produk dan pengalaman belanja online.',850000,12),
(3,'Website Sekolah','website-sekolah','Informasi sekolah, berita, dan agenda.',750000,10),
(4,'Website Portofolio','website-portofolio','Website personal untuk menampilkan karya.',300000,5);

-- Password hash untuk Admin123! (bcrypt)
INSERT IGNORE INTO users(name,email,password_hash,role) VALUES
('Administrator','admin@webnexa.local','$2y$12$BsMlizaDjVolZK.e6ISD9u1p6dQ5Bjpm1JaIlasbvALDE/7ZvPKAK','admin');

INSERT IGNORE INTO services(category_id,name,slug,description,base_price,estimated_days) VALUES
(3,'Website Perpustakaan','website-perpustakaan','Katalog koleksi dan informasi perpustakaan digital.',600000,8),
(5,'Website Portofolio','website-portofolio','Website personal untuk menampilkan karya dan pengalaman.',300000,5),
(5,'Sistem Informasi Akademik','sistem-informasi-akademik','Sistem data akademik sesuai kebutuhan dasar.',950000,14),
(5,'Sistem Kasir','sistem-kasir','Pencatatan transaksi sederhana untuk usaha.',900000,12),
(1,'Website Organisasi','website-organisasi','Publikasi program dan informasi organisasi.',550000,7),
(4,'Undangan Digital','undangan-digital','Undangan acara digital dengan detail acara.',200000,3),
(1,'Redesign Website','redesign-website','Penyegaran tampilan website agar lebih modern.',450000,7),
(5,'Maintenance Website','maintenance-website','Perawatan dan pembaruan website.',150000,3);
