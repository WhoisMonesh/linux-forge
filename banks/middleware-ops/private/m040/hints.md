Inspect `/etc/systemd/system/worker-cleanup.service` first to locate the drifted setting. Use `systemctl daemon-reload && systemctl enable --now worker-cleanup.service`.
