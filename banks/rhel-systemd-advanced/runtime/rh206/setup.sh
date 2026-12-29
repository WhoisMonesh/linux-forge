#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/chat.conf
# Production configuration: chat.conf (tmpfiles-d-cleanup-spec-chat | rh206)
# Track: rhel-systemd-advanced | Environment: production
d deprecated_unit_val 0750 root root 1d
# End of managed configuration (rh206)
EOF
