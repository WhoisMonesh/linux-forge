#!/usr/bin/env bash
mkdir -p /etc/fail2ban/jail.d
cat <<'EOF' > /etc/fail2ban/jail.d/sshd.local
# Production configuration (sshd.local | security-hardening/s091)
LEGACY_DRIFT_S091
# End managed section (s091)
EOF
