#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/inv.conf
# Production configuration: inv.conf (tmpfiles-d-cleanup-spec-inv- | rh240)
# Track: rhel-systemd-advanced | Environment: production
d LEGACY_DRIFT_RH240 0750 root root 1d
# End of managed configuration (rh240)
EOF
