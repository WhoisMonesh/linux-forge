#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/fw.conf
# Production configuration: fw.conf (tmpfiles-d-cleanup-spec-fw-t | rh227)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh227)
EOF
