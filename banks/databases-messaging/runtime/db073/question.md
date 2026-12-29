# [Change Request] MySQL/MariaDB Tuning: email (mysql)

Production change ticket **CR-2421** requires bringing **`MySQL/MariaDB Tuning: email (mysql)`** back into baseline compliance.

- **Target config:** `/etc/mysql/mysql.conf.d/email.cnf`
- **Required state:** Must enforce **`# email`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/mysql/mysql.conf.d/email.cnf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
