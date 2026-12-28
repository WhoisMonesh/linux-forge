#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/flag
# Production configuration (flag | security-compliance-devsecops/se224)
# AppArmor profile for flag
LEGACY_DRIFT_SE224 rix,
/var/log/flag.log rw,
# End managed section (se224)
EOF
