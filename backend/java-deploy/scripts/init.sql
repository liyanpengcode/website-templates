-- 数据库初始化脚本
-- Docker 首次启动时自动执行

SET NAMES utf8mb4;
SET time_zone = '+08:00';

-- 站点表
CREATE TABLE IF NOT EXISTS sites (
    id          BIGINT PRIMARY KEY AUTO_INCREMENT,
    name        VARCHAR(100) NOT NULL,
    slug        VARCHAR(100) UNIQUE NOT NULL,
    category    ENUM('education','restaurant','realestate','hotel',
                     'fitness','corporate','portfolio','auto','comingsoon') NOT NULL,
    logo        VARCHAR(255),
    domain      VARCHAR(255),
    is_active   TINYINT(1) DEFAULT 1,
    created_at  DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at  DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 用户表
CREATE TABLE IF NOT EXISTS users (
    id          BIGINT PRIMARY KEY AUTO_INCREMENT,
    site_id     BIGINT,
    username    VARCHAR(50) UNIQUE NOT NULL,
    email       VARCHAR(100) UNIQUE NOT NULL,
    password    VARCHAR(255) NOT NULL,
    full_name   VARCHAR(100),
    phone       VARCHAR(20),
    role        ENUM('super_admin','admin','user') DEFAULT 'user',
    is_active   TINYINT(1) DEFAULT 1,
    last_login  DATETIME,
    created_at  DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (site_id) REFERENCES sites(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 联系表单
CREATE TABLE IF NOT EXISTS contacts (
    id          BIGINT PRIMARY KEY AUTO_INCREMENT,
    site_id     BIGINT NOT NULL,
    name        VARCHAR(100) NOT NULL,
    email       VARCHAR(100) NOT NULL,
    phone       VARCHAR(20),
    subject     VARCHAR(200),
    message     TEXT NOT NULL,
    status      ENUM('New','Read','Replied') DEFAULT 'New',
    ip_address  VARCHAR(50),
    created_at  DATETIME DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_site_status (site_id, status),
    FOREIGN KEY (site_id) REFERENCES sites(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 轮播图
CREATE TABLE IF NOT EXISTS sliders (
    id          BIGINT PRIMARY KEY AUTO_INCREMENT,
    site_id     BIGINT NOT NULL,
    title       VARCHAR(200),
    subtitle    VARCHAR(500),
    image_url   VARCHAR(500) NOT NULL,
    button_text VARCHAR(50),
    button_url  VARCHAR(255),
    sort_order  INT DEFAULT 0,
    is_active   TINYINT(1) DEFAULT 1,
    FOREIGN KEY (site_id) REFERENCES sites(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 评价
CREATE TABLE IF NOT EXISTS testimonials (
    id          BIGINT PRIMARY KEY AUTO_INCREMENT,
    site_id     BIGINT NOT NULL,
    author_name VARCHAR(100) NOT NULL,
    position    VARCHAR(100),
    company     VARCHAR(100),
    content     TEXT NOT NULL,
    avatar_url  VARCHAR(500),
    rating      TINYINT DEFAULT 5,
    is_featured TINYINT(1) DEFAULT 0,
    is_active   TINYINT(1) DEFAULT 1,
    created_at  DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (site_id) REFERENCES sites(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 邮件订阅
CREATE TABLE IF NOT EXISTS newsletter_subscribers (
    id            BIGINT PRIMARY KEY AUTO_INCREMENT,
    site_id       BIGINT NOT NULL,
    email         VARCHAR(100) NOT NULL,
    is_active     TINYINT(1) DEFAULT 1,
    subscribed_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uq_site_email (site_id, email),
    FOREIGN KEY (site_id) REFERENCES sites(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 课程（教育类）
CREATE TABLE IF NOT EXISTS courses (
    id          BIGINT PRIMARY KEY AUTO_INCREMENT,
    site_id     BIGINT NOT NULL,
    title       VARCHAR(200) NOT NULL,
    description TEXT,
    category    VARCHAR(100),
    instructor  VARCHAR(100),
    duration    VARCHAR(50),
    price       DECIMAL(10,2) DEFAULT 0,
    level       ENUM('Beginner','Intermediate','Advanced') DEFAULT 'Beginner',
    image_url   VARCHAR(500),
    is_featured TINYINT(1) DEFAULT 0,
    is_active   TINYINT(1) DEFAULT 1,
    created_at  DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (site_id) REFERENCES sites(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 菜单（餐厅类）
CREATE TABLE IF NOT EXISTS menu_items (
    id           BIGINT PRIMARY KEY AUTO_INCREMENT,
    site_id      BIGINT NOT NULL,
    category     VARCHAR(100),
    name         VARCHAR(200) NOT NULL,
    description  TEXT,
    price        DECIMAL(10,2) NOT NULL,
    image_url    VARCHAR(500),
    is_available TINYINT(1) DEFAULT 1,
    FOREIGN KEY (site_id) REFERENCES sites(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 预约/订座（餐厅/健身/医疗通用）
CREATE TABLE IF NOT EXISTS appointments (
    id           BIGINT PRIMARY KEY AUTO_INCREMENT,
    site_id      BIGINT NOT NULL,
    service_name VARCHAR(200),
    client_name  VARCHAR(100) NOT NULL,
    client_email VARCHAR(100) NOT NULL,
    client_phone VARCHAR(20),
    appt_date    DATE NOT NULL,
    appt_time    TIME NOT NULL,
    party_size   INT DEFAULT 1,
    notes        TEXT,
    status       ENUM('Pending','Confirmed','Cancelled','Done') DEFAULT 'Pending',
    created_at   DATETIME DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_site_date (site_id, appt_date),
    FOREIGN KEY (site_id) REFERENCES sites(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 房源（房地产类）
CREATE TABLE IF NOT EXISTS properties (
    id          BIGINT PRIMARY KEY AUTO_INCREMENT,
    site_id     BIGINT NOT NULL,
    title       VARCHAR(200) NOT NULL,
    description TEXT,
    type        ENUM('Sale','Rent') DEFAULT 'Sale',
    price       DECIMAL(12,2),
    area        DECIMAL(10,2),
    bedrooms    INT DEFAULT 0,
    bathrooms   INT DEFAULT 0,
    address     VARCHAR(255),
    city        VARCHAR(100),
    image_url   VARCHAR(500),
    is_featured TINYINT(1) DEFAULT 0,
    is_active   TINYINT(1) DEFAULT 1,
    created_at  DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (site_id) REFERENCES sites(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 作品集
CREATE TABLE IF NOT EXISTS portfolio_items (
    id            BIGINT PRIMARY KEY AUTO_INCREMENT,
    site_id       BIGINT NOT NULL,
    title         VARCHAR(200) NOT NULL,
    description   TEXT,
    category      VARCHAR(100),
    image_url     VARCHAR(500) NOT NULL,
    thumbnail_url VARCHAR(500),
    project_url   VARCHAR(500),
    client        VARCHAR(100),
    technologies  JSON,
    is_featured   TINYINT(1) DEFAULT 0,
    is_active     TINYINT(1) DEFAULT 1,
    created_at    DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (site_id) REFERENCES sites(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ===================== 初始数据 =====================

-- 插入超级管理员 (密码: Admin@123456，BCrypt加密后)
INSERT IGNORE INTO users (username, email, password, full_name, role, site_id)
VALUES ('superadmin', 'admin@webtemplate.com',
        '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQyCkJ7b5H.bL2Dl/VqM5wMGO',
        'Super Administrator', 'super_admin', NULL);

-- 插入示例站点
INSERT IGNORE INTO sites (name, slug, category) VALUES
  ('Above Education', 'above-educational', 'education'),
  ('Bestro Restaurant', 'bestro-restaurant', 'restaurant'),
  ('Aerosky Real Estate', 'aerosky-realestate', 'realestate'),
  ('Golden Hotel', 'golden-hotel', 'hotel'),
  ('Fit Healthy Gym', 'fit-healthy-gym', 'fitness');
