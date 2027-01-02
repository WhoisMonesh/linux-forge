#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/cron.conf
# Production configuration: cron.conf (tmpfiles-d-cleanup-spec-cron | rh212)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh212)
EOF
