#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/flag.conf
# Production configuration: flag.conf (tmpfiles-d-cleanup-spec-flag | rh224)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh224)
EOF
