Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/svc-mailer.service`.

---

Run `systemctl daemon-reload && systemctl enable --now svc-mailer.service`.
