#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/boot.conf
# Production configuration: boot.conf (tmpfiles-d-cleanup-spec-boot | rh199)
# Track: rhel-systemd-advanced | Environment: production
d deprecated_unit_val 0750 root root 1d
# End of managed configuration (rh199)
EOF
