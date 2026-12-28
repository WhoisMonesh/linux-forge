Create `/etc/cron.d/metrics-flush` with the required content (ensure parent directories exist).

---

Verify the file includes `0 * * * * root /usr/local/bin/metrics-flush.sh`.
