-- Schema for notes database

-- Create database if not exists and select it
CREATE DATABASE IF NOT EXISTS `myapp` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `myapp`;

-- Notes table to store personal notes
CREATE TABLE IF NOT EXISTS `notes` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Primary key',
  `title` VARCHAR(255) NOT NULL COMMENT 'Note title',
  `content` MEDIUMTEXT NOT NULL COMMENT 'Note content (up to ~16MB)',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Creation timestamp',
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'Last update timestamp',
  PRIMARY KEY (`id`),
  KEY `idx_notes_created_at` (`created_at`),
  KEY `idx_notes_updated_at` (`updated_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Optional: seed with a sample note (safe to run multiple times if using INSERT IGNORE)
INSERT INTO `notes` (`id`, `title`, `content`)
VALUES
  (1, 'Welcome to Personal Notes', 'This is your first note. Feel free to edit or delete it!')
ON DUPLICATE KEY UPDATE
  `title` = VALUES(`title`),
  `content` = VALUES(`content`);
