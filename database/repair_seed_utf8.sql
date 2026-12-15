SET NAMES utf8mb4;
USE clothing_store;

-- Repair only exact CP850 misreads of the original UTF-8 seed values.
START TRANSACTION;

UPDATE `categories` AS target
JOIN (
  SELECT 1 AS id, 'Áo Blazer & Khoác Ngoài' AS original_text
  UNION ALL SELECT 2 AS id, 'Đầm & Váy Lụa Cao Cấp' AS original_text
  UNION ALL SELECT 3 AS id, 'Áo Sơ Mi & Blouse' AS original_text
  UNION ALL SELECT 4 AS id, 'Quần Âu & Chân Váy' AS original_text
  UNION ALL SELECT 5 AS id, 'Bộ Sưu Tập Tối Giản' AS original_text
) AS seed ON target.id = seed.id
SET target.`name` = seed.original_text
WHERE CAST(target.`name` AS BINARY) =
      CAST(CONVERT(CONVERT(CAST(seed.original_text AS BINARY) USING cp850) USING utf8mb4) AS BINARY);

UPDATE `products` AS target
JOIN (
  SELECT 1 AS id, 'Áo Blazer Dạ Cashmere Oversized Signature' AS original_text
  UNION ALL SELECT 2 AS id, 'Đầm Lụa Tơ Tằm Dáng Dài Silk Bias-Cut Dress' AS original_text
  UNION ALL SELECT 3 AS id, 'Áo Sơ Mi Poplin Cotton Cổ Ý Tailored Fit' AS original_text
  UNION ALL SELECT 4 AS id, 'Quần Âu Ống Suông Xếp Ly Pleated Wide-Leg Trousers' AS original_text
  UNION ALL SELECT 5 AS id, 'Áo Khoác Trench Coat Dáng Dài Classic Double-Breasted' AS original_text
  UNION ALL SELECT 6 AS id, 'Áo Len Dệt Kim Cổ Lọ Merino Wool Knitwear' AS original_text
  UNION ALL SELECT 7 AS id, 'Chân Váy Chữ A Lụa Satin Midi Skirt' AS original_text
  UNION ALL SELECT 8 AS id, 'Áo Thun Heavyweight Organic Cotton Boxy Tee' AS original_text
) AS seed ON target.id = seed.id
SET target.`name` = seed.original_text
WHERE CAST(target.`name` AS BINARY) =
      CAST(CONVERT(CONVERT(CAST(seed.original_text AS BINARY) USING cp850) USING utf8mb4) AS BINARY);

UPDATE `users` AS target
JOIN (
  SELECT 1 AS id, 'Quản Trị Viên (Admin)' AS original_text
  UNION ALL SELECT 2 AS id, 'Nguyễn Minh Anh' AS original_text
) AS seed ON target.id = seed.id
SET target.`full_name` = seed.original_text
WHERE CAST(target.`full_name` AS BINARY) =
      CAST(CONVERT(CONVERT(CAST(seed.original_text AS BINARY) USING cp850) USING utf8mb4) AS BINARY);

UPDATE `addresses` AS target
JOIN (
  SELECT 1 AS id, 'Nguyễn Minh Anh' AS original_text
) AS seed ON target.id = seed.id
SET target.`receiver_name` = seed.original_text
WHERE CAST(target.`receiver_name` AS BINARY) =
      CAST(CONVERT(CONVERT(CAST(seed.original_text AS BINARY) USING cp850) USING utf8mb4) AS BINARY);

UPDATE `reviews` AS target
JOIN (
  SELECT 1 AS id, 'Form áo blazer cực kỳ xuất sắc, chất len cashmere sờ mướt tay, đứng dáng chuẩn high-end. Rất đáng tiền!' AS original_text
  UNION ALL SELECT 2 AS id, 'Lụa tơ tằm thật sự mềm nhẹ, độ bóng vừa phải rất sang. Mặc đi tiệc ai cũng khen!' AS original_text
  UNION ALL SELECT 3 AS id, 'Chất cotton Supima mát, cổ áo đứng form, khuy xà cừ đẹp mắt.' AS original_text
) AS seed ON target.id = seed.id
SET target.`comment` = seed.original_text
WHERE CAST(target.`comment` AS BINARY) =
      CAST(CONVERT(CONVERT(CAST(seed.original_text AS BINARY) USING cp850) USING utf8mb4) AS BINARY);

COMMIT;
