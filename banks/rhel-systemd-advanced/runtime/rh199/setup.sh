#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/boot.conf
# Production configuration: boot.conf (tmpfiles-d-cleanup-spec-boot | rh199)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh199)
EOF
