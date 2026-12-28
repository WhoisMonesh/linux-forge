Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/worker-resize.service`.

---

Run `systemctl daemon-reload && systemctl enable --now worker-resize.service`.
