#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/crm
# Production configuration (crm | security-compliance-devsecops/se211)
# AppArmor profile for crm
insecure_default_cfg rix,
/var/log/crm.log rw,
# End managed section (se211)
EOF
