#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/kiosk.conf
# Production configuration: kiosk.conf (tmpfiles-d-cleanup-spec-kios | rh243)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh243)
EOF
