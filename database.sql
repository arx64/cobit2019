-- ========================================================
-- Database: cobit2019_assessment
-- Sistem Analisis Risiko TI berbasis COBIT 2019
-- untuk Sistem e-Raport
-- ========================================================

-- Create database
CREATE DATABASE IF NOT EXISTS `cobit2019_assessment` 
    DEFAULT CHARACTER SET utf8mb4 
    COLLATE utf8mb4_unicode_ci;

USE `cobit2019_assessment`;

-- ========================================================
-- Table: users
-- ========================================================
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
    `id` INT(11) UNSIGNED NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(100) NOT NULL,
    `email` VARCHAR(100) NOT NULL UNIQUE,
    `password` VARCHAR(255) NOT NULL,
    `role` ENUM('admin', 'user') DEFAULT 'user',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    INDEX `idx_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert default admin user
-- Password: password (hashed with password_hash)
INSERT INTO `users` (`name`, `email`, `password`, `role`) VALUES
('Administrator', 'admin@cobit.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin');

-- ========================================================
-- Table: processes
-- ========================================================
DROP TABLE IF EXISTS `processes`;
CREATE TABLE `processes` (
    `id` INT(11) UNSIGNED NOT NULL AUTO_INCREMENT,
    `code` VARCHAR(10) NOT NULL UNIQUE,
    `name` VARCHAR(100) NOT NULL,
    `description` TEXT,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    INDEX `idx_code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert COBIT Processes (DSS01 & DSS05)
INSERT INTO `processes` (`code`, `name`, `description`) VALUES
('DSS01', 'Manage Operations', 'Mengelola operasional TI untuk memastikan kelangsungan layanan teknologi informasi secara efektif dan efisien dalam sistem e-Raport'),
('DSS05', 'Manage Security Services', 'Memastikan keamanan sistem dan data melalui implementasi kebijakan, prosedur, dan kontrol keamanan yang efektif untuk e-Raport');

-- ========================================================
-- Table: design_factors
-- ========================================================
DROP TABLE IF EXISTS `design_factors`;
CREATE TABLE `design_factors` (
    `id` INT(11) UNSIGNED NOT NULL AUTO_INCREMENT,
    `code` VARCHAR(10) NOT NULL UNIQUE,
    `name` VARCHAR(100) NOT NULL,
    `description` TEXT,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    INDEX `idx_code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert Design Factors
INSERT INTO `design_factors` (`code`, `name`, `description`) VALUES
('DF02', 'Enterprise Goals', 'Faktor desain yang berkaitan dengan tujuan strategis organisasi dan bagaimana TI mendukung pencapaian tujuan tersebut dalam konteks e-Raport'),
('DF03', 'Risk Profile', 'Profil risiko organisasi yang mencakup identifikasi, analisis, dan evaluasi risiko terkait TI untuk sistem e-Raport'),
('DF04', 'I&T Related Issues', 'Isu-isu terkait Teknologi Informasi dan Teknologi yang mempengaruhi desain governance system e-Raport'),
('DF06', 'Role of IT', 'Peran TI dalam organisasi pendidikan yang menentukan bagaimana TI dikelola dan di-govern dalam konteks e-Raport');

-- ========================================================
-- Table: assessment_questions
-- ========================================================
DROP TABLE IF EXISTS `assessment_questions`;
CREATE TABLE `assessment_questions` (
    `id` INT(11) UNSIGNED NOT NULL AUTO_INCREMENT,
    `process_id` INT(11) UNSIGNED NOT NULL,
    `question` TEXT NOT NULL,
    `practice_reference` VARCHAR(20) DEFAULT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    FOREIGN KEY (`process_id`) REFERENCES `processes`(`id`) ON DELETE CASCADE,
    INDEX `idx_process` (`process_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert Assessment Questions for DSS01 - Manage Operations
INSERT INTO `assessment_questions` (`process_id`, `question`, `practice_reference`) VALUES
(1, 'Apakah operasional sistem e-Raport telah terdokumentasi dengan baik termasuk prosedur harian, mingguan, dan bulanan?', 'DSS01.01'),
(1, 'Apakah terdapat jadwal pemeliharaan rutin untuk sistem e-Raport (backup, update, pembersihan data)?', 'DSS01.01'),
(1, 'Apakah sistem e-Raport memiliki prosedur penanganan insiden yang terdokumentasi dan dipahami oleh tim IT?', 'DSS01.02'),
(1, 'Apakah terdapat sistem pelaporan dan tracking untuk permasalahan yang dialami pengguna e-Raport?', 'DSS01.02'),
(1, 'Apakah root cause analysis dilakukan untuk insiden penting dalam sistem e-Raport?', 'DSS01.03'),
(1, 'Apakah terdapat prosedur untuk mencegah terulangnya masalah yang sama pada sistem e-Raport?', 'DSS01.03'),
(1, 'Apakah terdapat rencana kontinuitas layanan (business continuity plan) untuk sistem e-Raport?', 'DSS01.04'),
(1, 'Apakah dilakukan testing terhadap rencana disaster recovery untuk sistem e-Raport secara berkala?', 'DSS01.04'),
(1, 'Apakah terdapat kontrol untuk memastikan integritas data dalam sistem e-Raport?', 'DSS01.06'),
(1, 'Apakah proses bisnis dalam e-Raport terdokumentasi dan sesuai dengan kebutuhan regulasi pendidikan?', 'DSS01.06');

-- Insert Assessment Questions for DSS05 - Manage Security Services
INSERT INTO `assessment_questions` (`process_id`, `question`, `practice_reference`) VALUES
(2, 'Apakah terdapat kebijakan keamanan informasi yang mencakup sistem e-Raport?', 'DSS05.01'),
(2, 'Apakah kebijakan keamanan e-Raport dikomunikasikan ke seluruh pengguna?', 'DSS05.01'),
(2, 'Apakah terdapat manajemen identitas dan akses (IAM) untuk sistem e-Raport?', 'DSS05.02'),
(2, 'Apakah hak akses pengguna e-Raport ditentukan berdasarkan prinsip least privilege?', 'DSS05.02'),
(2, 'Apakah data nilai siswa dalam e-Raport dienkripsi baik saat transit maupun saat disimpan?', 'DSS05.03'),
(2, 'Apakah terdapat klasifikasi data untuk informasi dalam sistem e-Raport?', 'DSS05.03'),
(2, 'Apakah jaringan yang digunakan untuk mengakses e-Raport diamankan dengan firewall?', 'DSS05.04'),
(2, 'Apakah terdapat segmentasi jaringan untuk memisahkan akses e-Raport dari jaringan umum?', 'DSS05.04'),
(2, 'Apakah dilakukan monitoring dan logging terhadap aktivitas dalam sistem e-Raport?', 'DSS05.05'),
(2, 'Apakah terdapat sistem deteksi intrusi (IDS/IPS) untuk sistem e-Raport?', 'DSS05.06');

-- ========================================================
-- Table: assessment_answers
-- ========================================================
DROP TABLE IF EXISTS `assessment_answers`;
CREATE TABLE `assessment_answers` (
    `id` INT(11) UNSIGNED NOT NULL AUTO_INCREMENT,
    `question_id` INT(11) UNSIGNED NOT NULL,
    `value` TINYINT UNSIGNED NOT NULL COMMENT '0-5 COBIT Capability Level',
    `notes` TEXT,
    `answered_by` INT(11) UNSIGNED,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    FOREIGN KEY (`question_id`) REFERENCES `assessment_questions`(`id`) ON DELETE CASCADE,
    FOREIGN KEY (`answered_by`) REFERENCES `users`(`id`) ON DELETE SET NULL,
    UNIQUE KEY `unique_answer` (`question_id`),
    INDEX `idx_question` (`question_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ========================================================
-- Table: results
-- ========================================================
DROP TABLE IF EXISTS `results`;
CREATE TABLE `results` (
    `id` INT(11) UNSIGNED NOT NULL AUTO_INCREMENT,
    `process_id` INT(11) UNSIGNED NOT NULL,
    `capability_level` DECIMAL(3,2) DEFAULT 0.00 COMMENT 'Calculated capability level 0.00-5.00',
    `target_level` DECIMAL(3,2) DEFAULT 3.00 COMMENT 'Target capability level',
    `gap` DECIMAL(3,2) DEFAULT 3.00 COMMENT 'Difference between target and current',
    `recommendation` JSON COMMENT 'JSON array of recommendations',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    FOREIGN KEY (`process_id`) REFERENCES `processes`(`id`) ON DELETE CASCADE,
    UNIQUE KEY `unique_process_result` (`process_id`),
    INDEX `idx_process` (`process_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ========================================================
-- Views for Reporting
-- ========================================================

-- View: assessment_summary
DROP VIEW IF EXISTS `assessment_summary`;
CREATE VIEW `assessment_summary` AS
SELECT 
    p.id AS process_id,
    p.code AS process_code,
    p.name AS process_name,
    COUNT(DISTINCT aq.id) AS total_questions,
    COUNT(DISTINCT aa.question_id) AS answered_questions,
    ROUND(AVG(aa.value), 2) AS avg_capability_level,
    ROUND(3 - AVG(aa.value), 2) AS gap_from_target
FROM processes p
LEFT JOIN assessment_questions aq ON p.id = aq.process_id
LEFT JOIN assessment_answers aa ON aq.id = aa.question_id
GROUP BY p.id, p.code, p.name;

-- View: unanswered_questions
DROP VIEW IF EXISTS `unanswered_questions`;
CREATE VIEW `unanswered_questions` AS
SELECT 
    aq.id AS question_id,
    aq.question,
    p.code AS process_code,
    p.name AS process_name
FROM assessment_questions aq
JOIN processes p ON aq.process_id = p.id
LEFT JOIN assessment_answers aa ON aq.id = aa.question_id
WHERE aa.id IS NULL;

-- ========================================================
-- Stored Procedures
-- ========================================================

DELIMITER //

-- Procedure: Calculate capability level for a process
DROP PROCEDURE IF EXISTS `calculate_capability_level`//
CREATE PROCEDURE `calculate_capability_level`(IN p_process_id INT)
BEGIN
    SELECT 
        p.code,
        p.name,
        ROUND(AVG(aa.value), 2) AS capability_level,
        COUNT(aa.id) AS total_answers
    FROM processes p
    LEFT JOIN assessment_questions aq ON p.id = aq.process_id
    LEFT JOIN assessment_answers aa ON aq.id = aa.question_id
    WHERE p.id = p_process_id
    GROUP BY p.id, p.code, p.name;
END//

-- Procedure: Generate gap analysis report
DROP PROCEDURE IF EXISTS `generate_gap_report`//
CREATE PROCEDURE `generate_gap_report`()
BEGIN
    SELECT 
        p.code AS process_code,
        p.name AS process_name,
        ROUND(AVG(aa.value), 2) AS current_level,
        3.00 AS target_level,
        ROUND(3 - AVG(aa.value), 2) AS gap,
        CASE 
            WHEN ROUND(3 - AVG(aa.value), 2) <= 0 THEN 'Optimal'
            WHEN ROUND(3 - AVG(aa.value), 2) <= 1 THEN 'Minor Gap'
            WHEN ROUND(3 - AVG(aa.value), 2) <= 2 THEN 'Moderate Gap'
            ELSE 'Major Gap'
        END AS gap_status
    FROM processes p
    LEFT JOIN assessment_questions aq ON p.id = aq.process_id
    LEFT JOIN assessment_answers aa ON aq.id = aa.question_id
    GROUP BY p.id, p.code, p.name
    ORDER BY gap DESC;
END//

DELIMITER ;

-- ========================================================
-- End of Database Schema
-- ========================================================
