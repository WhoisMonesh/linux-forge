Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/agent-logs.service`.

---

Run `systemctl daemon-reload && systemctl enable --now agent-logs.service`.
