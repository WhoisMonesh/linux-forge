#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/alert
# Production configuration (alert | security-compliance-devsecops/se189)
# AppArmor profile for alert
insecure_default_cfg rix,
/var/log/alert.log rw,
# End managed section (se189)
EOF
