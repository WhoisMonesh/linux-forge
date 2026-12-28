Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/worker-mail.service`.

---

Run `systemctl daemon-reload && systemctl enable --now worker-mail.service`.
