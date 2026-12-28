Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/svc-geoip.service`.

---

Run `systemctl daemon-reload && systemctl enable --now svc-geoip.service`.
