#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/calc.conf
# Production configuration: calc.conf (tmpfiles-d-cleanup-spec-calc | rh202)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh202)
EOF
