Create `/etc/sudoers.d/tls-renew` with the required content (ensure parent directories exist).

---

Verify the file includes `tls-renew ALL=(ALL) NOPASSWD:/usr/bin/openssl`.
