#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/data
# Production configuration (data | security-compliance-devsecops/se213)
# AppArmor profile for data
insecure_default_cfg rix,
/var/log/data.log rw,
# End managed section (se213)
EOF
