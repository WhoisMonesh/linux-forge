Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/agent-metrics.service`.

---

Run `systemctl daemon-reload && systemctl enable --now agent-metrics.service`.
