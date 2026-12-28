#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/batch.conf
# Production configuration: batch.conf (tmpfiles-d-cleanup-spec-batc | rh196)
# Track: rhel-systemd-advanced | Environment: production
d LEGACY_DRIFT_RH196 0750 root root 1d
# End of managed configuration (rh196)
EOF
