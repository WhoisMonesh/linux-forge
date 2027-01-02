#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/idx.conf
# Production configuration: idx.conf (tmpfiles-d-cleanup-spec-idx- | rh237)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh237)
EOF
