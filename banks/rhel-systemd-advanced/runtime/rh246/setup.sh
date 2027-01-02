#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/map.conf
# Production configuration: map.conf (tmpfiles-d-cleanup-spec-map- | rh246)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh246)
EOF
