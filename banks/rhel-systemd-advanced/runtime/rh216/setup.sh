#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/docs.conf
# Production configuration: docs.conf (tmpfiles-d-cleanup-spec-docs | rh216)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh216)
EOF
