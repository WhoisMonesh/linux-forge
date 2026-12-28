#!/usr/bin/env bash
mkdir -p /etc/fail2ban/jail.d
cat <<'EOF' > /etc/fail2ban/jail.d/recidive.local
# Production configuration (recidive.local | security-hardening/s093)
LEGACY_DRIFT_S093
# End managed section (s093)
EOF
