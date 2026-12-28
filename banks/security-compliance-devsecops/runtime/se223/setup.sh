#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/fin
# Production configuration (fin | security-compliance-devsecops/se223)
# AppArmor profile for fin
LEGACY_DRIFT_SE223 rix,
/var/log/fin.log rw,
# End managed section (se223)
EOF
