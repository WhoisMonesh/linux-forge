Create `/etc/cron.d/db-dump` with the required content (ensure parent directories exist).

---

Verify the file includes `0 1 * * * root /usr/local/bin/db-dump.sh`.
