#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/adm
# Production configuration (adm | security-compliance-devsecops/se188)
# AppArmor profile for adm
LEGACY_DRIFT_SE188 rix,
/var/log/adm.log rw,
# End managed section (se188)
EOF
