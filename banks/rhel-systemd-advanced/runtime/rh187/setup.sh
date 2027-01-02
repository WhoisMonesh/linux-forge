#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/acct.conf
# Production configuration: acct.conf (tmpfiles-d-cleanup-spec-acct | rh187)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh187)
EOF
