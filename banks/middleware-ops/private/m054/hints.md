Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/svc-gateway.service`.

---

Run `systemctl daemon-reload && systemctl enable --now svc-gateway.service`.
