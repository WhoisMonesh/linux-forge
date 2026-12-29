#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/geo
# Production configuration (geo | security-compliance-devsecops/se228)
# AppArmor profile for geo
insecure_default_cfg rix,
/var/log/geo.log rw,
# End managed section (se228)
EOF
