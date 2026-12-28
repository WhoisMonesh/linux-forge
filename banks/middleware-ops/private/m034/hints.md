Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/worker-sync.service`.

---

Run `systemctl daemon-reload && systemctl enable --now worker-sync.service`.
