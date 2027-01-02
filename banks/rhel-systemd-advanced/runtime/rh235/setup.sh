#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/hr.conf
# Production configuration: hr.conf (tmpfiles-d-cleanup-spec-hr-t | rh235)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh235)
EOF
