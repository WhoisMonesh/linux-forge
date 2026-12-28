#!/usr/bin/env bash
mkdir -p /etc/ssh/sshd_config.d
cat <<'EOF' > /etc/ssh/sshd_config.d/05-empty.conf
# Production configuration: 05-empty.conf (block-empty-ssh-passwords | s099)
# Track: security-hardening | Environment: production
LEGACY_DRIFT_S099
# End of managed configuration (s099)
EOF
