Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/worker-export.service`.

---

Run `systemctl daemon-reload && systemctl enable --now worker-export.service`.
