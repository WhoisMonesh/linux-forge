Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/worker-cleanup.service`.

---

Run `systemctl daemon-reload && systemctl enable --now worker-cleanup.service`.
