Create `/etc/sudoers.d/pkg-updater` with the required content (ensure parent directories exist).

---

Verify the file includes `pkg-updater ALL=(ALL) NOPASSWD:/usr/bin/apt`.
