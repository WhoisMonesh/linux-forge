#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/etl
# Production configuration (etl | security-compliance-devsecops/se218)
# AppArmor profile for etl
LEGACY_DRIFT_SE218 rix,
/var/log/etl.log rw,
# End managed section (se218)
EOF
