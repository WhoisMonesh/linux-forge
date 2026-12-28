#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/ha
# Production configuration (ha | security-compliance-devsecops/se233)
# AppArmor profile for ha
LEGACY_DRIFT_SE233 rix,
/var/log/ha.log rw,
# End managed section (se233)
EOF
