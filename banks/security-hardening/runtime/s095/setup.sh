#!/usr/bin/env bash
mkdir -p /etc/ssh/sshd_config.d
cat <<'EOF' > /etc/ssh/sshd_config.d/01-banner.conf
# Production configuration: 01-banner.conf (ssh-legal-warning-banner-con | s095)
# Track: security-hardening | Environment: production
LEGACY_DRIFT_S095
# End of managed configuration (s095)
EOF
