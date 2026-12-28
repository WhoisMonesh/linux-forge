#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/blob
# Production configuration (blob | security-compliance-devsecops/se198)
# AppArmor profile for blob
LEGACY_DRIFT_SE198 rix,
/var/log/blob.log rw,
# End managed section (se198)
EOF
