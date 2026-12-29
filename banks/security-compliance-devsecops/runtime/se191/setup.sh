#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/app
# Production configuration (app | security-compliance-devsecops/se191)
# AppArmor profile for app
insecure_default_cfg rix,
/var/log/app.log rw,
# End managed section (se191)
EOF
