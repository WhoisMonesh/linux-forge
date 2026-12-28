Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/agent-backup.service`.

---

Run `systemctl daemon-reload && systemctl enable --now agent-backup.service`.
