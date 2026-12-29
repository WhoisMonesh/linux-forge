#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/etl
# Production configuration (etl | security-compliance-devsecops/se218)
# AppArmor profile for etl
insecure_default_cfg rix,
/var/log/etl.log rw,
# End managed section (se218)
EOF
