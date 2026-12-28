#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/auto
# Production configuration (auto | security-compliance-devsecops/se194)
# AppArmor profile for auto
LEGACY_DRIFT_SE194 rix,
/var/log/auto.log rw,
# End managed section (se194)
EOF
