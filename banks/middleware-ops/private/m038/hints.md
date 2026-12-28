Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/worker-index.service`.

---

Run `systemctl daemon-reload && systemctl enable --now worker-index.service`.
