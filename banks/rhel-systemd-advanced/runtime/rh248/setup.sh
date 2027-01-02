#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/meta.conf
# Production configuration: meta.conf (tmpfiles-d-cleanup-spec-meta | rh248)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh248)
EOF
