Create `/etc/cron.d/s3-sync` with the required content (ensure parent directories exist).

---

Verify the file includes `0 5 * * * root /usr/local/bin/s3-sync.sh`.
