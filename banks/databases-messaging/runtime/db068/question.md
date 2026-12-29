# [Change Request] MySQL/MariaDB Tuning: crm (mysql)

Production change ticket **CR-5975** requires bringing **`MySQL/MariaDB Tuning: crm (mysql)`** back into baseline compliance.

- **Target config:** `/etc/mysql/mysql.conf.d/crm.cnf`
- **Required state:** Must enforce **`# crm`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/mysql/mysql.conf.d/crm.cnf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
