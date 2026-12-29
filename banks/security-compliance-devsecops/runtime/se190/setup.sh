#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/api
# Production configuration (api | security-compliance-devsecops/se190)
# AppArmor profile for api
insecure_default_cfg rix,
/var/log/api.log rw,
# End managed section (se190)
EOF
