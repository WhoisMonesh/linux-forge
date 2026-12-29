#!/usr/bin/env bash
mkdir -p /etc/fail2ban/jail.d
cat <<'EOF' > /etc/fail2ban/jail.d/recidive.local
# Production configuration (recidive.local | security-hardening/s093)
insecure_default_opt
# End managed section (s093)
EOF
