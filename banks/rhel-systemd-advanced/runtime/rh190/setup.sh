#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/api.conf
# Production configuration: api.conf (tmpfiles-d-cleanup-spec-api- | rh190)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh190)
EOF
