#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/adm.conf
# Production configuration: adm.conf (tmpfiles-d-cleanup-spec-adm- | rh188)
# Track: rhel-systemd-advanced | Environment: production
d deprecated_unit_val 0750 root root 1d
# End of managed configuration (rh188)
EOF
