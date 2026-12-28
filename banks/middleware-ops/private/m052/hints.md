Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/svc-invoice.service`.

---

Run `systemctl daemon-reload && systemctl enable --now svc-invoice.service`.
