#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/blob.conf
# Production configuration: blob.conf (tmpfiles-d-cleanup-spec-blob | rh198)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh198)
EOF
