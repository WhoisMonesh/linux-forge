Create `/etc/sudoers.d/deploy-bot` with the required content (ensure parent directories exist).

---

Verify the file includes `deploy-bot ALL=(ALL) NOPASSWD:/usr/bin/systemctl restart nginx`.
