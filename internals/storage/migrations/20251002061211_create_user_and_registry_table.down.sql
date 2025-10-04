-- ===========================
-- DOWN MIGRATION
-- ===========================

-- Drop indexes (if needed)
DROP INDEX IF EXISTS idx_users_id;

-- Drop partition tables
DROP TABLE IF EXISTS users_p0;
DROP TABLE IF EXISTS users_p1;
DROP TABLE IF EXISTS users_p2;
DROP TABLE IF EXISTS users_p3;
DROP TABLE IF EXISTS users_p4;
DROP TABLE IF EXISTS users_p5;
DROP TABLE IF EXISTS users_p6;
DROP TABLE IF EXISTS users_p7;

-- Drop main users table
DROP TABLE IF EXISTS users;

-- Drop registry tables
DROP TABLE IF EXISTS email_registry;
DROP TABLE IF EXISTS username_registry;
