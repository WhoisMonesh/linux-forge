#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/bak
# Production configuration (bak | security-compliance-devsecops/se195)
# AppArmor profile for bak
LEGACY_DRIFT_SE195 rix,
/var/log/bak.log rw,
# End managed section (se195)
EOF
