CREATE DATABASE CineMagic;
USE CineMagic;

CREATE TABLE movies(
    mo_id VARCHAR(10) PRIMARY KEY,
    mo_title VARCHAR(150) NOT NULL,
    mo_duration_minutes INT CHECK (mo_duration_minutes > 0),
    mo_age_restriction INT DEFAULT 0 CHECK (mo_age_restriction IN (0, 13, 16, 18))
);

CREATE TABLE rooms(
    ro_id VARCHAR(10) PRIMARY KEY,
    ro_name VARCHAR(50) NOT NULL,
    ro_max_seats INT CHECK (ro_max_seats > 0),
    ro_status VARCHAR(20) DEFAULT 'active' CHECK (ro_status IN ('active', 'maintenance'))
);

-- Gia ve khong am
CREATE TABLE showtimes(
    sh_id VARCHAR(10) PRIMARY KEY,
    mo_id VARCHAR(10),
    ro_id VARCHAR(10),
    sh_show_time DATETIME NOT NULL,
    sh_ticket_price DECIMAL(10, 2) CHECK (sh_ticket_price >= 0),
    FOREIGN KEY (mo_id) REFERENCES movies(mo_id),
    FOREIGN KEY (ro_id) REFERENCES rooms(ro_id)
);

-- Tao bang Bookings
CREATE TABLE bookings(
    bk_id VARCHAR(10) PRIMARY KEY,
    sh_id VARCHAR(10),
    bk_customer_name VARCHAR(100) NOT NULL,
    bk_phone VARCHAR(20),
    bk_booking_date DATETIME DEFAULT current_timestamp,
    FOREIGN KEY (sh_id) REFERENCES showtimes(sh_id)
);
-- Them 4 phim (co 1 phim 18+)
INSERT INTO movies VALUES 
('M01', 'Lat Mat 7: Mot Dieu Uoc', 138, 13),
('M02', 'Anh Hung', 115, 18), -- Phim 18+
('M03', 'Kung Fu Panda 4', 94, 0),
('M04', 'Tarot', 92, 16);

--  Them 3 phong (co 1 phong dang bao tri)
INSERT INTO rooms VALUES 
('R01', 'Phong IMAX 01', 200, 'active'),
('R02', 'Phong Gold Class', 50, 'active'),
('R03', 'Phong Standard 03', 150, 'maintenance'); -- Phong bao tri

-- Them 5 Lich chieu (Khong xep vao phong R03 dang bao tri)
INSERT INTO showtimes VALUES 
('ST01', 'M01', 'R01', '2026-05-01 19:00:00', 150000),
('ST02', 'M02', 'R02', '2026-05-01 20:30:00', 250000),
('ST03', 'M03', 'R01', '2026-05-01 10:00:00', 90000),
('ST04', 'M04', 'R02', '2026-05-02 22:00:00', 120000),
('ST05', 'M01', 'R01', '2026-05-02 14:00:00', 110000);

--  Them 10 ve dat rai rac
INSERT INTO bookings (bk_id, sh_id, bk_customer_name, bk_phone) VALUES 
('BK01', 'ST01', 'Hong Anh', '0912345678'),
('BK02', 'ST01', 'Nguyen Van A', '0988777666'),
('BK03', 'ST02', 'Tran Thi B', '0933444555'),
('BK04', 'ST03', 'Le Van C', '0909090909'),
('BK05', 'ST03', 'Pham Minh D', '0888999000'),
('BK06', 'ST04', 'Vu Van F', '0956789012'),
('BK07', 'ST04', 'Dang Thi G', '0967890123'),
('BK08', 'ST05', 'Bui Van H', '0978901234'),
('BK09', 'ST05', 'Ly Thi K', '0989012345'),
('BK10', 'ST02', 'Do Van L', '0990123456');

-- TRUY VAN KIEM TRA (SELECT)
-- Xem chi tiet lich chieu va ten phim
SELECT s.sh_id, m.mo_title, r.ro_name, s.sh_show_time
FROM showtimes s, movies m, rooms r
WHERE s.mo_id = m.mo_id AND s.ro_id = r.ro_id;