Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/daemon-search.service`.

---

Run `systemctl daemon-reload && systemctl enable --now daemon-search.service`.
