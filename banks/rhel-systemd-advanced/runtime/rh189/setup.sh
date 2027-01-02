#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/alert.conf
# Production configuration: alert.conf (tmpfiles-d-cleanup-spec-aler | rh189)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh189)
EOF
