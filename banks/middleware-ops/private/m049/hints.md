Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/daemon-token.service`.

---

Run `systemctl daemon-reload && systemctl enable --now daemon-token.service`.
