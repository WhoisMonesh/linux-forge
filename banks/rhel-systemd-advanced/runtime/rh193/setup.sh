#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/auth.conf
# Production configuration: auth.conf (tmpfiles-d-cleanup-spec-auth | rh193)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh193)
EOF
