-- MariaDB entrypoint creates enjoy_app and enjoy_learning_db first.
CREATE DATABASE IF NOT EXISTS enjoy_auth_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS enjoy_user_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS enjoy_admin_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
GRANT ALL ON `enjoy\_auth\_db`.* TO 'enjoy_app'@'%';
GRANT ALL ON `enjoy\_user\_db`.* TO 'enjoy_app'@'%';
GRANT ALL ON `enjoy\_admin\_db`.* TO 'enjoy_app'@'%';
