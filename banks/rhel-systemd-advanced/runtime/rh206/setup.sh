#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/chat.conf
# Production configuration: chat.conf (tmpfiles-d-cleanup-spec-chat | rh206)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh206)
EOF
