#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/bus
# Production configuration (bus | security-compliance-devsecops/se200)
# AppArmor profile for bus
LEGACY_DRIFT_SE200 rix,
/var/log/bus.log rw,
# End managed section (se200)
EOF
