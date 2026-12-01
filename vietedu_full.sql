-- ==========================================================
-- VIETEDU - FILE SQL ĐẦY ĐỦ (cấu trúc + TOÀN BỘ dữ liệu hiện tại)
-- Xuất trực tiếp từ CSDL đang chạy (gồm hồ sơ KYC, gia sư, lớp, ghép lớp, giao dịch...).
-- Cách chạy: phpMyAdmin -> tab "Nhập" (Import) -> chọn file này -> Thực hiện.
-- CẢNH BÁO: file sẽ XÓA các bảng cũ trong database vietedu (nếu có) rồi tạo lại.
-- Ảnh đại diện / ảnh giấy tờ KYC nằm trong thư mục gia-su/uploads/ (phải gửi kèm thư mục này).
-- ==========================================================

CREATE DATABASE IF NOT EXISTS vietedu CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE vietedu;
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
DROP TABLE IF EXISTS `class_matching`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `class_matching` (
  `match_id` int(11) NOT NULL AUTO_INCREMENT,
  `class_id` int(11) NOT NULL,
  `tutor_id` int(11) NOT NULL,
  `apply_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `match_score` decimal(5,2) DEFAULT NULL,
  `status` enum('applied','interviewing','suggested','matched','rejected','cancelled') NOT NULL DEFAULT 'applied',
  `note` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`match_id`),
  KEY `class_id` (`class_id`),
  KEY `tutor_id` (`tutor_id`),
  CONSTRAINT `class_matching_ibfk_1` FOREIGN KEY (`class_id`) REFERENCES `classes` (`class_id`) ON DELETE CASCADE,
  CONSTRAINT `class_matching_ibfk_2` FOREIGN KEY (`tutor_id`) REFERENCES `tutors` (`tutor_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

INSERT INTO `class_matching` VALUES (1,1,1,'2026-11-11 04:32:37',95.50,'matched',NULL);
INSERT INTO `class_matching` VALUES (2,2,2,'2026-11-11 04:32:37',89.00,'matched',NULL);
INSERT INTO `class_matching` VALUES (3,4,5,'2026-11-11 04:32:37',92.00,'matched',NULL);
INSERT INTO `class_matching` VALUES (4,6,7,'2026-11-11 04:32:37',98.50,'matched',NULL);
INSERT INTO `class_matching` VALUES (5,9,6,'2026-11-11 04:32:37',91.00,'matched',NULL);
INSERT INTO `class_matching` VALUES (6,10,9,'2026-11-11 04:32:37',88.00,'matched',NULL);
INSERT INTO `class_matching` VALUES (7,16,7,'2026-11-11 04:32:37',85.00,'matched',NULL);
INSERT INTO `class_matching` VALUES (8,18,10,'2026-11-11 04:32:37',94.00,'matched',NULL);
INSERT INTO `class_matching` VALUES (9,20,4,'2026-11-11 04:32:37',87.50,'matched',NULL);
INSERT INTO `class_matching` VALUES (10,3,3,'2026-11-11 04:32:37',75.00,'interviewing',NULL);
INSERT INTO `class_matching` VALUES (11,5,10,'2026-11-11 04:32:37',80.00,'applied',NULL);
INSERT INTO `class_matching` VALUES (12,24,10,'2026-11-12 09:11:40',87.50,'matched',NULL);
INSERT INTO `class_matching` VALUES (13,19,17,'2026-11-13 16:15:56',NULL,'matched',NULL);
INSERT INTO `class_matching` VALUES (14,14,17,'2026-11-13 16:16:05',NULL,'applied',NULL);
DROP TABLE IF EXISTS `classes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `classes` (
  `class_id` int(11) NOT NULL AUTO_INCREMENT,
  `class_code` varchar(20) NOT NULL,
  `title` varchar(150) NOT NULL,
  `subject` varchar(50) NOT NULL,
  `grade` varchar(20) NOT NULL,
  `location` varchar(100) DEFAULT NULL,
  `schedule` varchar(100) DEFAULT NULL,
  `requirements` text DEFAULT NULL,
  `tuition_fee` decimal(10,2) DEFAULT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `status` enum('pending','finding','matched','completed','cancelled','rejected') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `reject_reason` text DEFAULT NULL,
  `published_at` datetime DEFAULT NULL,
  `assigned_tutor_id` int(11) DEFAULT NULL,
  `sessions_per_week` tinyint(4) NOT NULL DEFAULT 2,
  PRIMARY KEY (`class_id`),
  UNIQUE KEY `class_code` (`class_code`),
  KEY `parent_id` (`parent_id`),
  CONSTRAINT `classes_ibfk_1` FOREIGN KEY (`parent_id`) REFERENCES `parents` (`parent_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

INSERT INTO `classes` VALUES (1,'VE-1024','Toán & Tiếng Việt Lớp 5','Toán, Tiếng Việt','5','Cầu Giấy','3 buổi/tuần (Tối T2-T4-T6)','Sinh viên SP Toán',2400000.00,1,'matched','2026-11-11 04:32:37',NULL,NULL,1,3);
INSERT INTO `classes` VALUES (2,'VE-1025','Tiếng Anh Ôn Thi Vào 10','Tiếng Anh','9','Thanh Xuân','2 buổi/tuần (Chiều T7-CN)','Ngoại Thương / ĐHNN',3200000.00,2,'matched','2026-11-11 04:32:37',NULL,NULL,2,2);
INSERT INTO `classes` VALUES (3,'VE-1026','Vật Lý Lớp 12 Ôn Thi ĐH','Vật Lý','12','Đống Đa','3 buổi/tuần (Tối T3-T5-T7)','ĐH Bách Khoa',3000000.00,3,'finding','2026-11-11 04:32:37',NULL,NULL,NULL,3);
INSERT INTO `classes` VALUES (4,'VE-1027','Toán 8 Nâng Cao','Toán','8','Hai Bà Trưng','2 buổi/tuần (Tối T4-CN)','Nam sinh viên Sư phạm',2000000.00,4,'matched','2026-11-11 04:32:37',NULL,NULL,5,2);
INSERT INTO `classes` VALUES (5,'VE-1028','Hóa Học 10 Mất Gốc','Hóa Học','10','Hoàng Mai','3 buổi/tuần','Nhiệt tình, kiên nhẫn',2500000.00,5,'finding','2026-11-11 04:32:37',NULL,NULL,NULL,3);
INSERT INTO `classes` VALUES (6,'VE-1029','IELTS 6.5 Cấp Tốc','Tiếng Anh','12','Nam Từ Liêm','4 buổi/tuần','Có chứng chỉ IELTS >7.5',5000000.00,6,'matched','2026-11-11 04:32:37',NULL,NULL,7,4);
INSERT INTO `classes` VALUES (7,'VE-1030','Ngữ Văn 9 Luyện Thi Chuyên','Ngữ Văn','9','Hà Đông','2 buổi/tuần','Sinh viên ĐH KHXH&NV',2800000.00,7,'finding','2026-11-11 04:32:37',NULL,NULL,NULL,2);
INSERT INTO `classes` VALUES (8,'VE-1031','Toán 6 Sách Kết Nối Tri Thức','Toán','6','Tây Hồ','2 buổi/tuần','Nữ gia sư',1600000.00,8,'finding','2026-11-11 04:32:37',NULL,NULL,NULL,2);
INSERT INTO `classes` VALUES (9,'VE-1032','Sinh Học Luyện Thi Y','Sinh Học','12','Bắc Từ Liêm','3 buổi/tuần','Sinh viên ĐH Y',3600000.00,9,'matched','2026-11-11 04:32:37',NULL,NULL,6,3);
INSERT INTO `classes` VALUES (10,'VE-1033','Tiếng Việt Lớp 1 Tập Đọc','Tiếng Việt','1','Long Biên','5 buổi/tuần','Giọng chuẩn Hà Nội',4000000.00,10,'matched','2026-11-11 04:32:37',NULL,NULL,9,5);
INSERT INTO `classes` VALUES (11,'VE-1034','Toán & Lý Lớp 11','Toán, Lý','11','Cầu Giấy','3 buổi/tuần','Bách Khoa',3000000.00,1,'finding','2026-11-11 04:32:37',NULL,NULL,NULL,3);
INSERT INTO `classes` VALUES (12,'VE-1035','Luyện Chữ Đẹp Lớp 2','Luyện Chữ','2','Thanh Xuân','2 buổi/tuần','Sư phạm Tiểu Học',1500000.00,2,'finding','2026-11-11 04:32:37',NULL,NULL,NULL,2);
INSERT INTO `classes` VALUES (13,'VE-1036','Tiếng Anh Giao Tiếp Cơ Bản','Tiếng Anh','Đại Học','Đống Đa','3 buổi/tuần','Phát âm chuẩn',2700000.00,3,'completed','2026-11-11 04:32:37',NULL,NULL,NULL,3);
INSERT INTO `classes` VALUES (14,'VE-1037','Toán 12 Chống Liệt','Toán','12','Hai Bà Trưng','3 buổi/tuần','Nhiệt tình',2500000.00,4,'finding','2026-11-11 04:32:37',NULL,NULL,NULL,3);
INSERT INTO `classes` VALUES (15,'VE-1038','Vật Lý 9 Nâng Cao','Vật Lý','9','Hoàng Mai','2 buổi/tuần','Nam sinh viên',2200000.00,5,'completed','2026-11-11 04:32:37',NULL,NULL,NULL,2);
INSERT INTO `classes` VALUES (16,'VE-1039','Tiếng Anh Trẻ Em 7 Tuổi','Tiếng Anh','2','Nam Từ Liêm','2 buổi/tuần','Biết cách dỗ trẻ',1800000.00,6,'matched','2026-11-11 04:32:37',NULL,NULL,7,2);
INSERT INTO `classes` VALUES (17,'VE-1040','Toán Hình 10','Toán','10','Hà Đông','1 buổi/tuần','Giảng dễ hiểu',1000000.00,7,'finding','2026-11-11 04:32:37',NULL,NULL,NULL,1);
INSERT INTO `classes` VALUES (18,'VE-1041','Hóa Học Luyện Thi Đại Học','Hóa','12','Tây Hồ','3 buổi/tuần','Chuyên Hóa Tự Nhiên',3200000.00,8,'matched','2026-11-11 04:32:37',NULL,NULL,10,3);
INSERT INTO `classes` VALUES (19,'VE-1042','Ngữ Văn 12 Phân Tích Tác Phẩm','Ngữ Văn','12','Bắc Từ Liêm','2 buổi/tuần','Chữ đẹp, giảng hay',2400000.00,9,'matched','2026-11-11 04:32:37',NULL,NULL,NULL,2);
INSERT INTO `classes` VALUES (20,'VE-1043','Toán, Tiếng Việt, Tiếng Anh Lớp 3','Báo bài','3','Long Biên','4 buổi/tuần','Nữ gia sư',3200000.00,10,'matched','2026-11-11 04:32:37',NULL,NULL,4,4);
INSERT INTO `classes` VALUES (21,'VE-1044','Toán 7 Củng Cố Kiến Thức','Toán','7','Cầu Giấy','2 buổi/tuần (Tối T3-T5)','Sinh viên sư phạm, kiên nhẫn',1800000.00,1,'pending','2026-11-11 04:32:38',NULL,NULL,NULL,2);
INSERT INTO `classes` VALUES (22,'VE-1045','Tiếng Anh Lớp 4 Theo SGK','Tiếng Anh','4','Thanh Xuân','3 buổi/tuần','Gọi chị Hồng 0988123456 để trao đổi',2100000.00,2,'pending','2026-11-11 04:32:38',NULL,NULL,NULL,3);
INSERT INTO `classes` VALUES (23,'VE-1046','Vật Lý 11 Chương Điện','Vật Lý','11','Đống Đa','','Ưu tiên sinh viên Bách Khoa',2600000.00,3,'cancelled','2026-11-11 04:32:38',NULL,NULL,NULL,2);
INSERT INTO `classes` VALUES (24,'VE-1047','Hóa Học 9 Ôn Thi Vào 10','Hóa Học','9','Hoàng Mai','2 buổi/tuần (Chiều T7-CN)','Có kinh nghiệm luyện thi',2200000.00,5,'matched','2026-11-11 04:32:38',NULL,NULL,NULL,2);
INSERT INTO `classes` VALUES (28,'VE-1049','toán - Lớp 9 (học trực tuyến)','toán','lớp 9','cầu giấy','3 buổi/tuần (tối t2 t4 t6)','sinh viên sư phạm',3000000.00,14,'cancelled','2026-11-13 16:27:59',NULL,NULL,NULL,2);
INSERT INTO `classes` VALUES (30,'VE-1050','toán - Lớp 9 (học tại nhà)','toán','lớp 9','cầu giấy','3 buổi/tuần (tối t2 t4 t6)','svien tmu',560000.00,14,'finding','2026-11-13 16:29:34',NULL,NULL,NULL,2);
INSERT INTO `classes` VALUES (32,'VE-1051','toán 9','toán','lớp 9','cầu giấy','tối t2 t4 t6','tmu',3000000.00,14,'finding','2026-11-13 16:37:24',NULL,NULL,NULL,2);
INSERT INTO `classes` VALUES (37,'VE-1052','toán 9','toán','lớp 9','cầu giấy','tối t2 t4 t6','tmu',3000000.00,14,'finding','2026-11-13 16:53:09',NULL,NULL,NULL,2);
DROP TABLE IF EXISTS `kyc_profiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kyc_profiles` (
  `kyc_id` int(11) NOT NULL AUTO_INCREMENT,
  `tutor_id` int(11) NOT NULL,
  `id_card_front` varchar(255) DEFAULT NULL,
  `id_card_back` varchar(255) DEFAULT NULL,
  `student_card` varchar(255) DEFAULT NULL,
  `degree_cert` varchar(255) DEFAULT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `reviewed_by` int(11) DEFAULT NULL,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `review_note` text DEFAULT NULL,
  PRIMARY KEY (`kyc_id`),
  KEY `tutor_id` (`tutor_id`),
  KEY `reviewed_by` (`reviewed_by`),
  CONSTRAINT `kyc_profiles_ibfk_1` FOREIGN KEY (`tutor_id`) REFERENCES `tutors` (`tutor_id`) ON DELETE CASCADE,
  CONSTRAINT `kyc_profiles_ibfk_2` FOREIGN KEY (`reviewed_by`) REFERENCES `staffs` (`staff_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

INSERT INTO `kyc_profiles` VALUES (1,1,'uploads/kyc/cdd92e4838991adb599340e6.png','uploads/kyc/6a9531b128bd3c9f0e090546.png','uploads/kyc/820967de5030e58eee617888.png','uploads/kyc/5e59404bacd1df2d024bbd01.png','approved',1,'2026-11-12 00:09:56',NULL);
INSERT INTO `kyc_profiles` VALUES (2,3,'uploads/kyc/b28aeb7c111ec378ecc3567a.png','uploads/kyc/2aae9cb480367bd3de7ce457.png','uploads/kyc/ff94129e54d92c5acb6a1332.png','uploads/kyc/b63ada85cc2715fe44e28208.png','approved',2,'2026-11-12 18:59:39',NULL);
INSERT INTO `kyc_profiles` VALUES (3,5,'uploads/kyc/5bd10a2396e0921264a9926f.png','uploads/kyc/1e752dee263823d089943e0a.png','uploads/kyc/276ef5c74fd77bf27550c6af.png','uploads/kyc/1de54bae604a75449de22d58.png','approved',1,'2026-11-13 13:49:22',NULL);
INSERT INTO `kyc_profiles` VALUES (4,7,'uploads/kyc/0007e49e752da2b93e0dae12.png','uploads/kyc/4d9631962a316d8ed4fdfdff.png','uploads/kyc/080a1b4dc9a94e8649400bd7.png','uploads/kyc/1b108479c75323fe813a6533.png','approved',2,'2026-11-14 08:39:05',NULL);
INSERT INTO `kyc_profiles` VALUES (5,9,'uploads/kyc/d2c5ecabca36b7478356b80e.png','uploads/kyc/0bf391cec5c86d768fdec4f6.png','uploads/kyc/95c65724c800fcf1010eaf0c.png','uploads/kyc/a483aa088718a20513592fb8.png','approved',1,'2026-11-15 03:28:48',NULL);
INSERT INTO `kyc_profiles` VALUES (6,10,'uploads/kyc/ad807b80891511bfde7d4fd8.png','uploads/kyc/519449a1f1470a58756638a8.png','uploads/kyc/1e633de04739e16f75860cd2.png','uploads/kyc/3b2010e11b30687338632c68.png','pending',NULL,'2026-11-15 22:18:31',NULL);
INSERT INTO `kyc_profiles` VALUES (7,13,'uploads/kyc/90da24864f4bf13f6073f860.png','uploads/kyc/da45ebb0476010452f079d9f.png','uploads/kyc/162bb40b7dd08fc572d22aa9.png','uploads/kyc/3f5015fa636720add8f404d3.png','pending',NULL,'2026-11-12 15:08:02',NULL);
INSERT INTO `kyc_profiles` VALUES (8,17,'uploads/kyc/19a87b077a79a8e000be0f3a.png','uploads/kyc/d2ebefa326b2ca32f4c71b1f.png','uploads/kyc/f8a248d590288f13adc43c47.png',NULL,'approved',1,'2026-11-13 16:09:18',NULL);
INSERT INTO `kyc_profiles` VALUES (9,1,'uploads/kyc/8f02e0dbd87d07e9c6f5dcd2.png','uploads/kyc/f3bd9c1d693c760fa1fcf5f3.png','uploads/kyc/668212b8f100f02cc5b1219a.png',NULL,'pending',NULL,'2026-11-25 03:45:15','');
INSERT INTO `kyc_profiles` VALUES (10,28,'uploads/kyc/3c78290211f3941245ef30ee.png','uploads/kyc/90ede697b82fb1052139415c.png','uploads/kyc/1dc56df08a99db62a9810b2c.png','uploads/kyc/15d1dd5024c04b6550861e42.png','pending',NULL,'2026-11-16 17:08:15',NULL);
INSERT INTO `kyc_profiles` VALUES (11,29,'uploads/kyc/1b23c862b2f3910f74a898b0.png','uploads/kyc/fd6175ef9c5073be123fe327.png','uploads/kyc/805461299466c410b4563e8f.png','uploads/kyc/8feb0d412222120ecc0462d7.png','pending',NULL,'2026-11-17 11:57:58',NULL);
INSERT INTO `kyc_profiles` VALUES (12,30,'uploads/kyc/a01b788b35da07cc335d351f.png','uploads/kyc/be8382daa17f5af19982da91.png','uploads/kyc/21f78ad5990618adba60f6b7.png','uploads/kyc/639346ce0de8bcc3eeaa46bd.png','approved',1,'2026-11-18 06:47:40',NULL);
INSERT INTO `kyc_profiles` VALUES (13,31,'uploads/kyc/14a2286c9fb6683d87c5cc69.png','uploads/kyc/20dc6ab0c25c3b3495ba2c4a.png','uploads/kyc/e8e86ee108ec15037ec02c84.png','uploads/kyc/ff53137003f234298aced13c.png','pending',NULL,'2026-11-19 01:37:23',NULL);
INSERT INTO `kyc_profiles` VALUES (14,32,'uploads/kyc/f4d4605684b491be3bc07a0b.png','uploads/kyc/3c23843a3926c8a9e6d9ff3b.png','uploads/kyc/035f3f13935d720a21523d88.png','uploads/kyc/8bbe38c8781cb13103623712.png','rejected',1,'2026-11-19 20:27:06','Ảnh CCCD bị mờ, lóa sáng');
INSERT INTO `kyc_profiles` VALUES (15,33,'uploads/kyc/b0c4b4c802eb9f868994c889.png','uploads/kyc/17f28d47f8b620bab8d56e40.png','uploads/kyc/d102234a09878cbea2c3e018.png','uploads/kyc/cd3087a817429479174568e2.png','approved',2,'2026-11-20 15:16:50',NULL);
INSERT INTO `kyc_profiles` VALUES (16,34,'uploads/kyc/4f41438e22b368a8b17ec771.png','uploads/kyc/d68c8c33ae45613b7adf9c03.png','uploads/kyc/0877ec49c6b3156aef58b696.png','uploads/kyc/c5f0411f532fd928072acf29.png','pending',NULL,'2026-11-21 10:06:33',NULL);
INSERT INTO `kyc_profiles` VALUES (17,35,'uploads/kyc/8136892f322c067da68c5140.png','uploads/kyc/8eb39a84ad9644da048d61d9.png','uploads/kyc/57f6fa43ecbbc1557a48e2c8.png','uploads/kyc/6ecb13b52d8a86f95a708192.png','rejected',2,'2026-11-22 04:56:16','Họ tên không trùng khớp giấy tờ');
INSERT INTO `kyc_profiles` VALUES (18,36,'uploads/kyc/959192b167fc4c604931a7d2.png','uploads/kyc/96368d0287b035fa48926181.png','uploads/kyc/6830efb5c34cd28c7d3fc3a1.png','uploads/kyc/48b37a32eb1252730a19eeb1.png','pending',NULL,'2026-11-22 23:45:59',NULL);
INSERT INTO `kyc_profiles` VALUES (19,37,'uploads/kyc/33abd0a3c8dbf01db6d4fbc0.png','uploads/kyc/7ed6d91e334cf6f3e5f2953d.png','uploads/kyc/d71fd57ae25797d763197242.png','uploads/kyc/0e887a572f603a453bc4db8d.png','rejected',2,'2026-11-23 18:35:41','Thẻ SV / Bằng cấp không hợp lệ: thẻ sinh viên đã hết hạn (06/2024)');
DROP TABLE IF EXISTS `parents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `parents` (
  `parent_id` int(11) NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `status` enum('pending','active','locked') NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`parent_id`),
  UNIQUE KEY `phone` (`phone`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

INSERT INTO `parents` VALUES (1,'Chị Bích Hồng','0988123456',NULL,'Cầu Giấy, Hà Nội','$2y$10$io.4/BHrFVYayX7qrw2F4eaHlWZvBxdlxKA.E1QT4rBaM9knp6EK.','active','2026-11-11 04:32:37');
INSERT INTO `parents` VALUES (2,'Anh Đinh Đức Vũ','0912345678',NULL,'Thanh Xuân, Hà Nội','$2y$10$Rq9c9xA/1ecpA/BGEYJ5L.YQqXoJWFMjPjfzSEgdtRjGHtA1d04Qq','active','2026-11-11 04:32:37');
INSERT INTO `parents` VALUES (3,'Cô Lan Phương','0909112233',NULL,'Đống Đa, Hà Nội','$2y$10$Rq9c9xA/1ecpA/BGEYJ5L.YQqXoJWFMjPjfzSEgdtRjGHtA1d04Qq','active','2026-11-11 04:32:37');
INSERT INTO `parents` VALUES (4,'Chú Quang Hải','0978556677',NULL,'Hai Bà Trưng, Hà Nội','$2y$10$Rq9c9xA/1ecpA/BGEYJ5L.YQqXoJWFMjPjfzSEgdtRjGHtA1d04Qq','active','2026-11-11 04:32:37');
INSERT INTO `parents` VALUES (5,'Chị Ngọc Mai','0933445566',NULL,'Hoàng Mai, Hà Nội','$2y$10$Rq9c9xA/1ecpA/BGEYJ5L.YQqXoJWFMjPjfzSEgdtRjGHtA1d04Qq','active','2026-11-11 04:32:37');
INSERT INTO `parents` VALUES (6,'Anh Tuấn Kiệt','0888999111',NULL,'Nam Từ Liêm, Hà Nội','$2y$10$Rq9c9xA/1ecpA/BGEYJ5L.YQqXoJWFMjPjfzSEgdtRjGHtA1d04Qq','active','2026-11-11 04:32:37');
INSERT INTO `parents` VALUES (7,'Cô Thu Hà','0866777888',NULL,'Hà Đông, Hà Nội','$2y$10$Rq9c9xA/1ecpA/BGEYJ5L.YQqXoJWFMjPjfzSEgdtRjGHtA1d04Qq','active','2026-11-11 04:32:37');
INSERT INTO `parents` VALUES (8,'Bác Văn Hùng','0944111222',NULL,'Tây Hồ, Hà Nội','$2y$10$Rq9c9xA/1ecpA/BGEYJ5L.YQqXoJWFMjPjfzSEgdtRjGHtA1d04Qq','active','2026-11-11 04:32:37');
INSERT INTO `parents` VALUES (9,'Chị Tuyết nhung','0911222333',NULL,'Bắc Từ Liêm, Hà Nội','$2y$10$Rq9c9xA/1ecpA/BGEYJ5L.YQqXoJWFMjPjfzSEgdtRjGHtA1d04Qq','active','2026-11-11 04:32:37');
INSERT INTO `parents` VALUES (10,'Anh Quốc Bảo','0988777666',NULL,'Long Biên, Hà Nội','$2y$10$Rq9c9xA/1ecpA/BGEYJ5L.YQqXoJWFMjPjfzSEgdtRjGHtA1d04Qq','active','2026-11-11 04:32:37');
INSERT INTO `parents` VALUES (13,'trang','0923243789','ngan123@gmail.com','ha noi','$2y$10$.K9cIP3Q46xlIDWwOnl0GO/vvdb7bW.OH7b7XKt.PPwykiduh/YW6','active','2026-11-13 15:59:27');
INSERT INTO `parents` VALUES (14,'khoa','0919808319','khoa123@gmail.com','ha noi','$2y$10$Rq9c9xA/1ecpA/BGEYJ5L.YQqXoJWFMjPjfzSEgdtRjGHtA1d04Qq','active','2026-11-13 16:26:51');
DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `roles` (
  `role_id` int(11) NOT NULL AUTO_INCREMENT,
  `role_name` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

INSERT INTO `roles` VALUES (1,'Quản trị viên','Quản trị viên hệ thống toàn quyền');
INSERT INTO `roles` VALUES (2,'Tư vấn viên','Nhân viên CSKH, đăng lớp và duyệt gia sư');
DROP TABLE IF EXISTS `staffs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `staffs` (
  `staff_id` int(11) NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`staff_id`),
  UNIQUE KEY `username` (`username`),
  KEY `role_id` (`role_id`),
  CONSTRAINT `staffs_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

INSERT INTO `staffs` VALUES (1,'Nguyễn Văn A','admin_a','$2y$10$Rq9c9xA/1ecpA/BGEYJ5L.YQqXoJWFMjPjfzSEgdtRjGHtA1d04Qq',1,'2026-11-11 04:32:37');
INSERT INTO `staffs` VALUES (2,'Trần Thị B','tuvan_b','$2y$10$Rq9c9xA/1ecpA/BGEYJ5L.YQqXoJWFMjPjfzSEgdtRjGHtA1d04Qq',2,'2026-11-11 04:32:37');
DROP TABLE IF EXISTS `support_tickets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `support_tickets` (
  `ticket_id` int(11) NOT NULL AUTO_INCREMENT,
  `sender_type` enum('parent','tutor') NOT NULL,
  `sender_id` int(11) NOT NULL,
  `issue_title` varchar(150) DEFAULT NULL,
  `content` text NOT NULL,
  `status` enum('open','processing','resolved') DEFAULT 'open',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`ticket_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

INSERT INTO `support_tickets` VALUES (3,'tutor',17,'[Lớp học] VE-1042: đổi lịch','đổi lịch đọt xuất 12345678910','resolved','2026-11-13 16:19:41');
INSERT INTO `support_tickets` VALUES (11,'parent',1,'[Chung] lớp Tx 123','Gia Sư dạy thiếu buổi','processing','2026-11-22 15:05:09');
DROP TABLE IF EXISTS `ticket_replies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ticket_replies` (
  `reply_id` int(11) NOT NULL AUTO_INCREMENT,
  `ticket_id` int(11) NOT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`reply_id`),
  KEY `ticket_id` (`ticket_id`),
  KEY `staff_id` (`staff_id`),
  CONSTRAINT `ticket_replies_ibfk_1` FOREIGN KEY (`ticket_id`) REFERENCES `support_tickets` (`ticket_id`) ON DELETE CASCADE,
  CONSTRAINT `ticket_replies_ibfk_2` FOREIGN KEY (`staff_id`) REFERENCES `staffs` (`staff_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

INSERT INTO `ticket_replies` VALUES (3,3,1,'1234567890','2026-11-13 16:20:05');
INSERT INTO `ticket_replies` VALUES (10,11,1,'ok','2026-11-22 15:21:49');
DROP TABLE IF EXISTS `transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `transactions` (
  `transaction_id` int(11) NOT NULL AUTO_INCREMENT,
  `tx_code` varchar(20) NOT NULL,
  `class_id` int(11) NOT NULL,
  `tutor_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `tx_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('success','pending_24h','failed') DEFAULT 'pending_24h',
  `paid_confirmed_at` datetime DEFAULT NULL,
  PRIMARY KEY (`transaction_id`),
  UNIQUE KEY `tx_code` (`tx_code`),
  KEY `class_id` (`class_id`),
  KEY `tutor_id` (`tutor_id`),
  CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`class_id`) REFERENCES `classes` (`class_id`) ON DELETE CASCADE,
  CONSTRAINT `transactions_ibfk_2` FOREIGN KEY (`tutor_id`) REFERENCES `tutors` (`tutor_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

INSERT INTO `transactions` VALUES (1,'#TX-9081',1,1,720000.00,'2026-10-27 03:15:00','success',NULL);
INSERT INTO `transactions` VALUES (2,'#TX-9082',2,2,960000.00,'2026-10-27 02:30:00','success',NULL);
INSERT INTO `transactions` VALUES (3,'#TX-9083',4,5,600000.00,'2026-10-28 07:20:00','success',NULL);
INSERT INTO `transactions` VALUES (4,'#TX-9084',6,7,1500000.00,'2026-10-29 01:45:00','failed',NULL);
INSERT INTO `transactions` VALUES (5,'#TX-9085',9,6,1080000.00,'2026-10-29 04:30:00','success',NULL);
INSERT INTO `transactions` VALUES (6,'#TX-9086',10,9,1200000.00,'2026-10-30 09:10:00','failed',NULL);
INSERT INTO `transactions` VALUES (7,'#TX-9087',16,7,540000.00,'2026-10-31 02:15:00','success',NULL);
INSERT INTO `transactions` VALUES (8,'#TX-9088',18,10,960000.00,'2026-11-01 03:20:00','failed',NULL);
INSERT INTO `transactions` VALUES (9,'#TX-9089',20,4,960000.00,'2026-11-13 16:31:32','failed',NULL);
INSERT INTO `transactions` VALUES (10,'#TX-9090',13,2,810000.00,'2026-11-03 06:00:00','success',NULL);
INSERT INTO `transactions` VALUES (11,'#TX-9091',15,3,660000.00,'2026-11-04 11:20:00','success',NULL);
INSERT INTO `transactions` VALUES (12,'#TX-9092',19,17,720000.00,'2026-11-13 16:17:36','success','2026-11-13 23:17:51');
INSERT INTO `transactions` VALUES (13,'#TX-9093',24,10,660000.00,'2026-11-22 14:45:03','failed',NULL);
INSERT INTO `transactions` VALUES (14,'#TX-9094',24,10,660000.00,'2026-11-25 00:16:03','success','2026-11-25 07:16:06');
DROP TABLE IF EXISTS `tutors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tutors` (
  `tutor_id` int(11) NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `university` varchar(150) DEFAULT NULL,
  `major` varchar(100) DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT 5.0,
  `status` enum('pending','active','locked') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `subjects` varchar(255) DEFAULT NULL COMMENT 'Các môn dạy, cách nhau dấu phẩy',
  `teaching_areas` varchar(255) DEFAULT NULL COMMENT 'Khu vực dạy, cách nhau dấu phẩy',
  `grade_min` tinyint(4) DEFAULT NULL,
  `grade_max` tinyint(4) DEFAULT NULL,
  `experience_years` tinyint(4) NOT NULL DEFAULT 0,
  `avatar` varchar(255) DEFAULT NULL,
  `birth_date` date DEFAULT NULL,
  `gender` enum('male','female','other') DEFAULT NULL,
  `experience_note` text DEFAULT NULL,
  `expected_fee` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`tutor_id`),
  UNIQUE KEY `phone` (`phone`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

INSERT INTO `tutors` VALUES (1,'Trần Văn Bình','0901112223','binh.tran@email.com','$2y$10$Rq9c9xA/1ecpA/BGEYJ5L.YQqXoJWFMjPjfzSEgdtRjGHtA1d04Qq','ĐH Sư Phạm Hà Nội','Sư phạm Toán',4.8,'pending','2026-11-11 04:32:37','Toán, Tiếng Việt','Cầu Giấy, Thanh Xuân',1,9,3,NULL,'2003-03-14','male',NULL,NULL);
INSERT INTO `tutors` VALUES (2,'Lê Thị Hoa','0902223334','hoa.le@email.com','$2y$10$Rq9c9xA/1ecpA/BGEYJ5L.YQqXoJWFMjPjfzSEgdtRjGHtA1d04Qq','ĐH Ngoại Thương','Kinh tế đối ngoại',4.9,'active','2026-11-11 04:32:37','Tiếng Anh','Thanh Xuân, Đống Đa',6,12,2,NULL,NULL,NULL,NULL,NULL);
INSERT INTO `tutors` VALUES (3,'Anh Hoàng','0903334445','hoang.anh@email.com','$2y$10$Rq9c9xA/1ecpA/BGEYJ5L.YQqXoJWFMjPjfzSEgdtRjGHtA1d04Qq','ĐH Bách Khoa','Công nghệ thông tin',5.0,'active','2026-11-11 04:32:37','Toán, Vật Lý, Tin học','Đống Đa, Hai Bà Trưng, Cầu Giấy',9,12,3,NULL,'2002-09-02','male',NULL,NULL);
INSERT INTO `tutors` VALUES (4,'Chị Thảo','0904445556','thao.chi@email.com','$2y$10$Rq9c9xA/1ecpA/BGEYJ5L.YQqXoJWFMjPjfzSEgdtRjGHtA1d04Qq','ĐH Ngoại Thương','Tài chính',4.7,'active','2026-11-11 04:32:37','Toán, Tiếng Việt, Tiếng Anh','Long Biên, Hoàn Kiếm',1,5,2,NULL,NULL,NULL,NULL,NULL);
INSERT INTO `tutors` VALUES (5,'Thầy Nam','0905556667','nam.thay@email.com','$2y$10$Rq9c9xA/1ecpA/BGEYJ5L.YQqXoJWFMjPjfzSEgdtRjGHtA1d04Qq','Khoa Toán ĐHSP','Toán học',5.0,'active','2026-11-11 04:32:37','Toán','Hai Bà Trưng, Hà Đông, Hoàng Mai',6,12,5,NULL,'2001-11-21','male',NULL,NULL);
INSERT INTO `tutors` VALUES (6,'Nguyễn Hải Đăng','0911000111','dang.nguyen@email.com','$2y$10$Rq9c9xA/1ecpA/BGEYJ5L.YQqXoJWFMjPjfzSEgdtRjGHtA1d04Qq','ĐH Y Hà Nội','Y Đa Khoa',4.6,'active','2026-11-11 04:32:37','Sinh Học, Hóa Học','Bắc Từ Liêm, Cầu Giấy',9,12,2,NULL,NULL,NULL,NULL,NULL);
INSERT INTO `tutors` VALUES (7,'Phạm Quỳnh Anh','0922000222','anh.pham@email.com','$2y$10$Rq9c9xA/1ecpA/BGEYJ5L.YQqXoJWFMjPjfzSEgdtRjGHtA1d04Qq','ĐH Quốc Gia HN','Ngôn ngữ Anh',4.9,'active','2026-11-11 04:32:37','Tiếng Anh, IELTS','Nam Từ Liêm, Thanh Xuân, Cầu Giấy',1,12,4,NULL,'2003-05-08','female',NULL,NULL);
INSERT INTO `tutors` VALUES (8,'Đoàn Thanh Tuấn','0933000333','tuan.doan@email.com','$2y$10$Rq9c9xA/1ecpA/BGEYJ5L.YQqXoJWFMjPjfzSEgdtRjGHtA1d04Qq','Học viện Tài Chính','Kế toán',4.5,'active','2026-11-11 04:32:37','Toán','Hoàng Mai, Hai Bà Trưng',1,8,1,NULL,NULL,NULL,NULL,NULL);
INSERT INTO `tutors` VALUES (9,'Lương Ngọc Diệp','0944000444','diep.luong@email.com','$2y$10$Rq9c9xA/1ecpA/BGEYJ5L.YQqXoJWFMjPjfzSEgdtRjGHtA1d04Qq','ĐH KHXH&NV','Văn học',4.8,'active','2026-11-11 04:32:37','Ngữ Văn, Tiếng Việt, Luyện Chữ','Long Biên, Hà Đông, Thanh Xuân',1,12,3,NULL,'2002-07-30','female',NULL,NULL);
INSERT INTO `tutors` VALUES (10,'Hoàng Chí Bảo','0955000555','bao.hoang@email.com','$2y$10$Rq9c9xA/1ecpA/BGEYJ5L.YQqXoJWFMjPjfzSEgdtRjGHtA1d04Qq','ĐH Khoa học Tự nhiên','Hóa học',4.7,'active','2026-11-11 04:32:37','Hóa Học','Tây Hồ, Cầu Giấy, Hoàng Mai',8,12,3,'uploads/avatars/a5dc23b1b98547f27fb4b1ba.png','2003-01-17','male',NULL,NULL);
INSERT INTO `tutors` VALUES (11,'Vũ Minh Châu','0966000666','chau.vu@email.com','$2y$10$Rq9c9xA/1ecpA/BGEYJ5L.YQqXoJWFMjPjfzSEgdtRjGHtA1d04Qq','ĐH Kinh tế Quốc dân','Quản trị kinh doanh',4.0,'pending','2026-11-11 04:32:37','Toán, Tiếng Anh','Đống Đa',1,9,0,NULL,NULL,NULL,NULL,NULL);
INSERT INTO `tutors` VALUES (12,'Trịnh Thu Phương','0977000777','phuong.trinh@email.com','$2y$10$Rq9c9xA/1ecpA/BGEYJ5L.YQqXoJWFMjPjfzSEgdtRjGHtA1d04Qq','Học viện Báo chí','Truyền thông',4.2,'pending','2026-11-11 04:32:37','Ngữ Văn','Cầu Giấy',6,9,0,NULL,NULL,NULL,NULL,NULL);
INSERT INTO `tutors` VALUES (13,'phan hà ngân','0989763425','ngan@gmail.com','$2y$10$stnDIqU/qw.DkxXvDZHbCes5Eha/s/185GQv0cuNXjeKGtbOqrgfO','TMU','MIS',5.0,'pending','2026-11-12 14:57:08','Toán, Tiếng Anh','Cầu Giấy',8,12,4,NULL,'2000-10-12','female','1 năm lớp 2\r\n3 năm lớp 3',150000.00);
INSERT INTO `tutors` VALUES (17,'khanh','0828455618','khanh123@gmail.com','$2y$10$Rq9c9xA/1ecpA/BGEYJ5L.YQqXoJWFMjPjfzSEgdtRjGHtA1d04Qq','TMU','MIS',5.0,'active','2026-11-13 16:01:48','Toán, Tiếng Việt','Hoàn Kiếm',8,12,5,NULL,NULL,NULL,'1 năm',150000.00);
INSERT INTO `tutors` VALUES (28,'Đỗ Thị Mai Lan','0981230001','lan.do@email.com','$2y$10$7YVhY.x3Y7a5JusaoOUr6.aS2Je5KlZbly3sXGcVkDe.kxwS4IbR.','ĐH Sư Phạm Hà Nội','Sư phạm Ngữ văn',5.0,'pending','2026-11-16 16:08:15','Ngữ văn, Tiếng Việt','Cầu Giấy, Đống Đa',6,12,1,NULL,'2003-12-12','female',NULL,NULL);
INSERT INTO `tutors` VALUES (29,'Bùi Quang Huy','0981230002','huy.bui@email.com','$2y$10$7YVhY.x3Y7a5JusaoOUr6.aS2Je5KlZbly3sXGcVkDe.kxwS4IbR.','ĐH Bách Khoa','Kỹ thuật điện',5.0,'pending','2026-11-17 10:57:58','Toán, Vật lý','Cầu Giấy, Đống Đa',6,12,2,NULL,'2002-06-25','male',NULL,NULL);
INSERT INTO `tutors` VALUES (30,'Ngô Phương Thảo','0981230003','thao.ngo@email.com','$2y$10$7YVhY.x3Y7a5JusaoOUr6.aS2Je5KlZbly3sXGcVkDe.kxwS4IbR.','ĐH Hà Nội','Ngôn ngữ Anh',5.0,'active','2026-11-18 05:47:40','Tiếng Anh','Cầu Giấy, Đống Đa',6,12,3,NULL,'2002-04-03','female',NULL,NULL);
INSERT INTO `tutors` VALUES (31,'Lê Đức Mạnh','0981230004','manh.le@email.com','$2y$10$7YVhY.x3Y7a5JusaoOUr6.aS2Je5KlZbly3sXGcVkDe.kxwS4IbR.','ĐH Khoa học Tự nhiên','Vật lý',5.0,'pending','2026-11-19 00:37:23','Vật lý, Toán','Cầu Giấy, Đống Đa',6,12,1,NULL,'2003-10-19','male',NULL,NULL);
INSERT INTO `tutors` VALUES (32,'Nguyễn Thị Hồng Nhung','0981230005','nhung.nguyen@email.com','$2y$10$7YVhY.x3Y7a5JusaoOUr6.aS2Je5KlZbly3sXGcVkDe.kxwS4IbR.','Học viện Ngân hàng','Tài chính – Ngân hàng',5.0,'pending','2026-11-19 19:27:06','Toán','Cầu Giấy, Đống Đa',6,12,2,NULL,'2002-08-07','female',NULL,NULL);
INSERT INTO `tutors` VALUES (33,'Phan Tuấn Kiệt','0981230006','kiet.phan@email.com','$2y$10$7YVhY.x3Y7a5JusaoOUr6.aS2Je5KlZbly3sXGcVkDe.kxwS4IbR.','ĐH Công nghệ – ĐHQGHN','Khoa học máy tính',5.0,'active','2026-11-20 14:16:50','Tin học, Toán','Cầu Giấy, Đống Đa',6,12,3,NULL,'2002-02-28','male',NULL,NULL);
INSERT INTO `tutors` VALUES (34,'Đặng Khánh Linh','0981230007','linh.dang@email.com','$2y$10$7YVhY.x3Y7a5JusaoOUr6.aS2Je5KlZbly3sXGcVkDe.kxwS4IbR.','ĐH Ngoại ngữ – ĐHQGHN','Sư phạm tiếng Anh',5.0,'pending','2026-11-21 09:06:33','Tiếng Anh','Cầu Giấy, Đống Đa',6,12,1,NULL,'2003-09-15','female',NULL,NULL);
INSERT INTO `tutors` VALUES (35,'Trương Minh Đức','0981230008','duc.truong@email.com','$2y$10$7YVhY.x3Y7a5JusaoOUr6.aS2Je5KlZbly3sXGcVkDe.kxwS4IbR.','ĐH Thương mại','Hệ thống thông tin quản lý',5.0,'pending','2026-11-22 03:56:16','Toán, Tin học','Cầu Giấy, Đống Đa',6,12,2,NULL,'2002-11-11','male',NULL,NULL);
INSERT INTO `tutors` VALUES (36,'Hà Thu Trang','0981230009','trang.ha@email.com','$2y$10$7YVhY.x3Y7a5JusaoOUr6.aS2Je5KlZbly3sXGcVkDe.kxwS4IbR.','ĐH Sư Phạm Hà Nội','Sư phạm Hóa học',5.0,'pending','2026-11-22 22:45:59','Hóa học','Cầu Giấy, Đống Đa',6,12,3,NULL,'2003-01-22','female',NULL,NULL);
INSERT INTO `tutors` VALUES (37,'Cao Văn Long','0981230010','long.cao@email.com','$2y$10$7YVhY.x3Y7a5JusaoOUr6.aS2Je5KlZbly3sXGcVkDe.kxwS4IbR.','ĐH Xây dựng','Kỹ thuật xây dựng',5.0,'pending','2026-11-23 17:35:41','Toán, Vật lý','Cầu Giấy, Đống Đa',6,12,1,NULL,'2000-05-05','male',NULL,NULL);
INSERT INTO `tutors` VALUES (38,'Phan Hà Ngân','0865864936','ngan2@gmail.com','$2y$10$jNjQqao3FEiODZFgiYTRgubC/2.nRorjemhDdiP9w3lscwtW46D6W',NULL,NULL,5.0,'pending','2026-11-27 03:20:34',NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL);
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;


-- Bảng bảo mật: chỉ tạo cấu trúc, không mang dữ liệu đăng nhập sai / mã đặt lại mật khẩu

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
DROP TABLE IF EXISTS `login_attempts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `login_attempts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `scope` varchar(20) NOT NULL,
  `identifier` varchar(150) NOT NULL,
  `ip` varchar(45) NOT NULL,
  `attempted_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_id` (`scope`,`identifier`,`attempted_at`),
  KEY `idx_ip` (`scope`,`ip`,`attempted_at`)
) ENGINE=InnoDB AUTO_INCREMENT=78 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `password_resets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `password_resets` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `email` varchar(100) NOT NULL,
  `token` varchar(64) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `token` (`token`),
  KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;


SET FOREIGN_KEY_CHECKS = 1;
