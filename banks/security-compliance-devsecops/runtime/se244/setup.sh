#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/log
# Production configuration (log | security-compliance-devsecops/se244)
# AppArmor profile for log
insecure_default_cfg rix,
/var/log/log.log rw,
# End managed section (se244)
EOF
