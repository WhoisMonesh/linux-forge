#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/db
# Production configuration (db | security-compliance-devsecops/se214)
# AppArmor profile for db
insecure_default_cfg rix,
/var/log/db.log rw,
# End managed section (se214)
EOF
