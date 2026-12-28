#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/cli.conf
# Production configuration: cli.conf (tmpfiles-d-cleanup-spec-cli- | rh208)
# Track: rhel-systemd-advanced | Environment: production
d LEGACY_DRIFT_RH208 0750 root root 1d
# End of managed configuration (rh208)
EOF
