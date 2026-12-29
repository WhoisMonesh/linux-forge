#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/inv
# Production configuration (inv | security-compliance-devsecops/se240)
# AppArmor profile for inv
insecure_default_cfg rix,
/var/log/inv.log rw,
# End managed section (se240)
EOF
