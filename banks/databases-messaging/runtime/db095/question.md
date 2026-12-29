# [Change Request] MySQL/MariaDB Tuning: jobs (mysql)

Production change ticket **CR-1834** requires bringing **`MySQL/MariaDB Tuning: jobs (mysql)`** back into baseline compliance.

- **Target config:** `/etc/mysql/mysql.conf.d/jobs.cnf`
- **Required state:** Must enforce **`# jobs`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/mysql/mysql.conf.d/jobs.cnf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
