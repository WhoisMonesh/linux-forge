#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/arch.conf
# Production configuration: arch.conf (tmpfiles-d-cleanup-spec-arch | rh192)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh192)
EOF
