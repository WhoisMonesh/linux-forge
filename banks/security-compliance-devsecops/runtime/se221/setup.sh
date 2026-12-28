#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/fed
# Production configuration (fed | security-compliance-devsecops/se221)
# AppArmor profile for fed
LEGACY_DRIFT_SE221 rix,
/var/log/fed.log rw,
# End managed section (se221)
EOF
