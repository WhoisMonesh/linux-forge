Create `/etc/cron.d/redis-bgsave` with the required content (ensure parent directories exist).

---

Verify the file includes `0 2 * * * root /usr/local/bin/redis-bgsave.sh`.
