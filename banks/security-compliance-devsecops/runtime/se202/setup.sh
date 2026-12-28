#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/calc
# Production configuration (calc | security-compliance-devsecops/se202)
# AppArmor profile for calc
LEGACY_DRIFT_SE202 rix,
/var/log/calc.log rw,
# End managed section (se202)
EOF
