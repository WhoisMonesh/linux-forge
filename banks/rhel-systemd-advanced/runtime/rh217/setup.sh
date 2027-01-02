#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/edge.conf
# Production configuration: edge.conf (tmpfiles-d-cleanup-spec-edge | rh217)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh217)
EOF
