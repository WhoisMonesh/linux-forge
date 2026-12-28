#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/idx
# Production configuration (idx | security-compliance-devsecops/se237)
# AppArmor profile for idx
LEGACY_DRIFT_SE237 rix,
/var/log/idx.log rw,
# End managed section (se237)
EOF
