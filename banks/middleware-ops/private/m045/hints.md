Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/agent-cert.service`.

---

Run `systemctl daemon-reload && systemctl enable --now agent-cert.service`.
