Write `[Unit]`, `[Service]`, and `[Install]` to `/etc/systemd/system/worker-pdf.service`.

---

Run `systemctl daemon-reload && systemctl enable --now worker-pdf.service`.
