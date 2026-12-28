Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/svc-checkout.service`.

---

Run `systemctl daemon-reload && systemctl enable --now svc-checkout.service`.
