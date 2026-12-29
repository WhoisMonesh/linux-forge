#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/db.conf
# Production configuration: db.conf (tmpfiles-d-cleanup-spec-db-t | rh214)
# Track: rhel-systemd-advanced | Environment: production
d deprecated_unit_val 0750 root root 1d
# End of managed configuration (rh214)
EOF
