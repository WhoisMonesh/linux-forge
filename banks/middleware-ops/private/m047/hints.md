Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/daemon-queue.service`.

---

Run `systemctl daemon-reload && systemctl enable --now daemon-queue.service`.
