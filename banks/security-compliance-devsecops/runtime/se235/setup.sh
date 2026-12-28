#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/hr
# Production configuration (hr | security-compliance-devsecops/se235)
# AppArmor profile for hr
LEGACY_DRIFT_SE235 rix,
/var/log/hr.log rw,
# End managed section (se235)
EOF
