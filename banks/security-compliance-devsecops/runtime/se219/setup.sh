#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/evt
# Production configuration (evt | security-compliance-devsecops/se219)
# AppArmor profile for evt
LEGACY_DRIFT_SE219 rix,
/var/log/evt.log rw,
# End managed section (se219)
EOF
