#!/usr/bin/env bash
mkdir -p /etc/systemd/journald.conf.d
cat <<'EOF' > /etc/systemd/journald.conf.d/size.conf
# Production configuration: size.conf (cap-systemd-journal-disk-usa | m079)
# Track: middleware-ops | Environment: production
keepalive_disabled
# End of managed configuration (m079)
EOF
