Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/svc-stream.service`.

---

Run `systemctl daemon-reload && systemctl enable --now svc-stream.service`.
