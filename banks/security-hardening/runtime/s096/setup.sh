#!/usr/bin/env bash
mkdir -p /etc/ssh/sshd_config.d
cat <<'EOF' > /etc/ssh/sshd_config.d/02-idle.conf
# Production configuration: 02-idle.conf (ssh-idle-session-timeout | s096)
# Track: security-hardening | Environment: production
insecure_default_opt
# End of managed configuration (s096)
EOF
