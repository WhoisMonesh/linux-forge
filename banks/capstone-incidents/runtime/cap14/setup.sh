#!/usr/bin/env bash
mkdir -p /etc/logrotate.d
cat <<'EOF' > /etc/logrotate.d/webapp
# Seeded: {{.node}} | {{.env}} | INC-{{.ticket}}
/var/log/webapp/*.log {
    daily
    rotate 999
    nocompress
    missingok
}
EOF
grep -q '/srv/data' /etc/fstab || echo 'UUID=data-vol-01 /srv/data ext4 ro,noexec 0 2' >> /etc/fstab
