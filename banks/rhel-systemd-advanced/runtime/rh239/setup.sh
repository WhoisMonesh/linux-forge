#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/ing.conf
# Production configuration: ing.conf (tmpfiles-d-cleanup-spec-ing- | rh239)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh239)
EOF
