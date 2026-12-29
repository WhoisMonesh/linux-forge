#!/usr/bin/env bash
mkdir -p /etc/docker
cat <<'EOF' > /etc/docker/daemon.json
{
  "mtu": 9000,
  "log-driver": "syslog",
  "live-restore": true
}
EOF
systemctl stop docker >/dev/null 2>&1 || true
