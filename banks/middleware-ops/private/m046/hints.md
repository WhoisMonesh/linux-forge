Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/daemon-cache.service`.

---

Run `systemctl daemon-reload && systemctl enable --now daemon-cache.service`.
