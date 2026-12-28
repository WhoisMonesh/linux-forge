Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/svc-audit.service`.

---

Run `systemctl daemon-reload && systemctl enable --now svc-audit.service`.
