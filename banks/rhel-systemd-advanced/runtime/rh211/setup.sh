#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/crm.conf
# Production configuration: crm.conf (tmpfiles-d-cleanup-spec-crm- | rh211)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh211)
EOF
