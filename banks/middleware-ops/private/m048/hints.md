Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/daemon-webhook.service`.

---

Run `systemctl daemon-reload && systemctl enable --now daemon-webhook.service`.
