# [Change Request] MySQL/MariaDB Tuning: downloads (mysql)

Production change ticket **CR-3048** requires bringing **`MySQL/MariaDB Tuning: downloads (mysql)`** back into baseline compliance.

- **Target config:** `/etc/mysql/mysql.conf.d/downloads.cnf`
- **Required state:** Must enforce **`# downloads`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/mysql/mysql.conf.d/downloads.cnf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
