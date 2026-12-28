#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/core
# Production configuration (core | security-compliance-devsecops/se210)
# AppArmor profile for core
LEGACY_DRIFT_SE210 rix,
/var/log/core.log rw,
# End managed section (se210)
EOF
