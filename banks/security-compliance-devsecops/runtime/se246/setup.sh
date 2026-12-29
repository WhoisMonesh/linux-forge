#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/map
# Production configuration (map | security-compliance-devsecops/se246)
# AppArmor profile for map
insecure_default_cfg rix,
/var/log/map.log rw,
# End managed section (se246)
EOF
