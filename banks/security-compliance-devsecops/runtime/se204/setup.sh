#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/cdn
# Production configuration (cdn | security-compliance-devsecops/se204)
# AppArmor profile for cdn
LEGACY_DRIFT_SE204 rix,
/var/log/cdn.log rw,
# End managed section (se204)
EOF
