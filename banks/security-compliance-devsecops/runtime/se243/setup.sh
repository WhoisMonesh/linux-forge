#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/kiosk
# Production configuration (kiosk | security-compliance-devsecops/se243)
# AppArmor profile for kiosk
insecure_default_cfg rix,
/var/log/kiosk.log rw,
# End managed section (se243)
EOF
