# [Change Request] MySQL/MariaDB Tuning: legal (mysql)

Production change ticket **CR-4023** requires bringing **`MySQL/MariaDB Tuning: legal (mysql)`** back into baseline compliance.

- **Target config:** `/etc/mysql/mysql.conf.d/legal.cnf`
- **Required state:** Must enforce **`# legal`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/mysql/mysql.conf.d/legal.cnf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
