Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/svc-scheduler.service`.

---

Run `systemctl daemon-reload && systemctl enable --now svc-scheduler.service`.
