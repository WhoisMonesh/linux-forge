Inspect `/etc/systemd/system/daemon-token.service` first to locate the drifted setting. Use `systemctl daemon-reload && systemctl enable --now daemon-token.service`.
