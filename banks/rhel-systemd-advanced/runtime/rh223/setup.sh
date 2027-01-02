#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/fin.conf
# Production configuration: fin.conf (tmpfiles-d-cleanup-spec-fin- | rh223)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh223)
EOF
