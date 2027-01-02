#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/evt.conf
# Production configuration: evt.conf (tmpfiles-d-cleanup-spec-evt- | rh219)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh219)
EOF
