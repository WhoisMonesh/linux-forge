#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-job.path
# Systemd unit: watch-job.path (rh117)
[Unit]
Description=Watch job
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
