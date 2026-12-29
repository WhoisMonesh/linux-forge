# [Change Request] MySQL/MariaDB Tuning: flags (mysql)

Production change ticket **CR-9937** requires bringing **`MySQL/MariaDB Tuning: flags (mysql)`** back into baseline compliance.

- **Target config:** `/etc/mysql/mysql.conf.d/flags.cnf`
- **Required state:** Must enforce **`# flags`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/mysql/mysql.conf.d/flags.cnf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
