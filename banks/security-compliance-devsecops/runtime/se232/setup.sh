#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/gw
# Production configuration (gw | security-compliance-devsecops/se232)
# AppArmor profile for gw
LEGACY_DRIFT_SE232 rix,
/var/log/gw.log rw,
# End managed section (se232)
EOF
