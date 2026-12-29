#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/etl.conf
# Production configuration: etl.conf (tmpfiles-d-cleanup-spec-etl- | rh218)
# Track: rhel-systemd-advanced | Environment: production
d deprecated_unit_val 0750 root root 1d
# End of managed configuration (rh218)
EOF
