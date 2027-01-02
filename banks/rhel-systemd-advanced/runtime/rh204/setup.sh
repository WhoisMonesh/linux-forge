#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/cdn.conf
# Production configuration: cdn.conf (tmpfiles-d-cleanup-spec-cdn- | rh204)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh204)
EOF
