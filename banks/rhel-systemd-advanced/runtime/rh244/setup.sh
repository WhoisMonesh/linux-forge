#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/log.conf
# Production configuration: log.conf (tmpfiles-d-cleanup-spec-log- | rh244)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh244)
EOF
