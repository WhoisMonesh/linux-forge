#!/usr/bin/env bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/mail.conf
# Production configuration: mail.conf (tmpfiles-d-cleanup-spec-mail | rh245)
# Track: rhel-systemd-advanced | Environment: production
d restart_policy_never 0750 root root 1d
# End of managed configuration (rh245)
EOF
