#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/hr
# Production configuration (hr | security-compliance-devsecops/se235)
# AppArmor profile for hr
insecure_default_cfg rix,
/var/log/hr.log rw,
# End managed section (se235)
EOF
