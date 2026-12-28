Create `/etc/sudoers.d/log-reader` with the required content (ensure parent directories exist).

---

Verify the file includes `log-reader ALL=(ALL) NOPASSWD:/usr/bin/journalctl`.
