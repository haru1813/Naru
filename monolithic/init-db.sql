-- Naru DB 스키마 생성
CREATE DATABASE IF NOT EXISTS naru_auth;
CREATE DATABASE IF NOT EXISTS naru_post;
CREATE DATABASE IF NOT EXISTS naru_social;

-- naru 유저에 권한 부여
GRANT ALL PRIVILEGES ON naru_auth.* TO 'naru'@'%';
GRANT ALL PRIVILEGES ON naru_post.* TO 'naru'@'%';
GRANT ALL PRIVILEGES ON naru_social.* TO 'naru'@'%';
FLUSH PRIVILEGES;
