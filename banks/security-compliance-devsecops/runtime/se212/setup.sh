#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/cron
# Production configuration (cron | security-compliance-devsecops/se212)
# AppArmor profile for cron
insecure_default_cfg rix,
/var/log/cron.log rw,
# End managed section (se212)
EOF
