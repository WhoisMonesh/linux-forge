#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/fw
# Production configuration (fw | security-compliance-devsecops/se227)
# AppArmor profile for fw
insecure_default_cfg rix,
/var/log/fw.log rw,
# End managed section (se227)
EOF
