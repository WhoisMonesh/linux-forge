#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/hook.conf
# Production configuration: hook.conf (tmpfiles-d-cleanup-spec-hook | rh234)
# Track: rhel-systemd-advanced | Environment: production
d deprecated_unit_val 0750 root root 1d
# End of managed configuration (rh234)
EOF
