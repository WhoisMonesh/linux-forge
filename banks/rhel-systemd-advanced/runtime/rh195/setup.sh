#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/bak.conf
# Production configuration: bak.conf (tmpfiles-d-cleanup-spec-bak- | rh195)
# Track: rhel-systemd-advanced | Environment: production
d deprecated_unit_val 0750 root root 1d
# End of managed configuration (rh195)
EOF
