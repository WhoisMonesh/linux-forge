#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/fed.conf
# Production configuration: fed.conf (tmpfiles-d-cleanup-spec-fed- | rh221)
# Track: rhel-systemd-advanced | Environment: production
d deprecated_unit_val 0750 root root 1d
# End of managed configuration (rh221)
EOF
