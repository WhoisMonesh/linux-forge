Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/worker-orders.service`.

---

Run `systemctl daemon-reload && systemctl enable --now worker-orders.service`.
