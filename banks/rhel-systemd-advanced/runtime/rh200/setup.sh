#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/bus.conf
# Production configuration: bus.conf (tmpfiles-d-cleanup-spec-bus- | rh200)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh200)
EOF
