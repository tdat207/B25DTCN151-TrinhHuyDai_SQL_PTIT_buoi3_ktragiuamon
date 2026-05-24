
USE buoi3;

-- Exercise 02: Tạo Khóa Ngoại
ALTER TABLE building 
ADD CONSTRAINT fk_building_host FOREIGN KEY (host_id) REFERENCES host(id),
ADD CONSTRAINT fk_building_contractor FOREIGN KEY (contractor_id) REFERENCES contractor(id);

ALTER TABLE design 
ADD CONSTRAINT fk_design_building FOREIGN KEY (building_id) REFERENCES building(id),
ADD CONSTRAINT fk_design_architect FOREIGN KEY (architect_id) REFERENCES architect(id);

ALTER TABLE work 
ADD CONSTRAINT fk_work_building FOREIGN KEY (building_id) REFERENCES building(id),
ADD CONSTRAINT fk_work_worker FOREIGN KEY (worker_id) REFERENCES worker(id);

-- Exercise 03: Truy Vấn Cơ Bản

-- 1. Xem toàn bộ bảng kiến trúc sư
SELECT * FROM architect;

-- 2. Lấy họ tên và giới tính
SELECT name, sex FROM architect;

-- 3. Lấy các năm sinh duy nhất (không trùng)
SELECT DISTINCT birthday FROM architect;

-- 4. Sắp xếp năm sinh tăng dần
SELECT name, birthday FROM architect ORDER BY birthday ASC;

-- 5. Sắp xếp năm sinh giảm dần
SELECT name, birthday FROM architect ORDER BY birthday DESC;

-- 6. Sắp xếp chi phí tăng dần, nếu bằng nhau xếp thành phố theo A-Z
SELECT * FROM building ORDER BY cost ASC, city ASC;

-- Exercise 04: Truy Vấn Điều Kiện

-- 1. Tìm thông tin KTS Lê Thanh Tùng
SELECT * FROM architect WHERE name = 'le thanh tung';

-- 2. Tìm công nhân ngành hàn hoặc điện
SELECT name, birthday FROM worker WHERE skill IN ('han', 'dien');

-- 3. Tìm công nhân hàn hoặc điện có năm sinh > 1948
SELECT name, birthday FROM worker WHERE (skill = 'han' OR skill = 'dien') AND birthday > 1948;

-- 4. Tìm công nhân vào nghề trước 20 tuổi
SELECT * FROM worker WHERE birthday + 20 > year;

-- 5. Tìm công nhân sinh năm 1945, 1940, 1948
-- Cách 1: Dùng toán tử IN
SELECT * FROM worker WHERE birthday IN (1945, 1940, 1948);
-- Cách 2: Dùng toán tử OR
SELECT * FROM worker WHERE birthday = 1945 OR birthday = 1940 OR birthday = 1948;

-- 6. Tìm công trình có chi phí từ 200 đến 500
-- Cách 1: Dùng BETWEEN
SELECT * FROM building WHERE cost BETWEEN 200 AND 500;
-- Cách 2: Dùng toán tử so sánh >= và <=
SELECT * FROM building WHERE cost >= 200 AND cost <= 500;

-- 7. Tìm KTS có họ Nguyen
SELECT * FROM architect WHERE name LIKE 'nguyen %';

-- 8. Tìm KTS có tên đệm là Anh
SELECT * FROM architect WHERE name LIKE '% anh %';

-- 9. Tìm KTS tên có 3 ký tự và bắt đầu bằng "th"
SELECT * FROM architect WHERE name LIKE '% th_';

-- 10. Tìm chủ thầu chưa nhập số điện thoại
SELECT * FROM contractor WHERE phone IS NULL OR phone = '';