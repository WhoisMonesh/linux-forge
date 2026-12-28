Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/agent-trace.service`.

---

Run `systemctl daemon-reload && systemctl enable --now agent-trace.service`.
