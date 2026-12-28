Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/worker-notify.service`.

---

Run `systemctl daemon-reload && systemctl enable --now worker-notify.service`.
