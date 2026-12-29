#!/usr/bin/env bash
mkdir -p /etc/fail2ban/jail.d
cat <<'EOF' > /etc/fail2ban/jail.d/sshd.local
# Production configuration (sshd.local | security-hardening/s091)
insecure_default_opt
# End managed section (s091)
EOF
