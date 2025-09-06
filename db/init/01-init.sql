-- Creates two databases and dedicated users with least privilege
CREATE
DATABASE IF NOT EXISTS tsumi_gov CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE
DATABASE IF NOT EXISTS tsumi_wiki CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE
USER IF NOT EXISTS 'tsumi_gov'@'%' IDENTIFIED BY '${SPRING_DATASOURCE_PASSWORD}';
CREATE
USER IF NOT EXISTS 'tsumi_wiki'@'%' IDENTIFIED BY '${SPRING_DATASOURCE_PASSWORD}';

GRANT ALL PRIVILEGES ON tsumi_gov.* TO
'tsumi_gov'@'%';
GRANT ALL PRIVILEGES ON tsumi_wiki.* TO
'tsumi_wiki'@'%';

FLUSH
PRIVILEGES;