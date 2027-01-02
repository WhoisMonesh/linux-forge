#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/geo.conf
# Production configuration: geo.conf (tmpfiles-d-cleanup-spec-geo- | rh228)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh228)
EOF
