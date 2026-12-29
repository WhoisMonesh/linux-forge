#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/idx.conf
# Production configuration: idx.conf (tmpfiles-d-cleanup-spec-idx- | rh237)
# Track: rhel-systemd-advanced | Environment: production
d deprecated_unit_val 0750 root root 1d
# End of managed configuration (rh237)
EOF
