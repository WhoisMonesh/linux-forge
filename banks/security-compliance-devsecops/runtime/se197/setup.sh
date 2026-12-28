#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/bill
# Production configuration (bill | security-compliance-devsecops/se197)
# AppArmor profile for bill
LEGACY_DRIFT_SE197 rix,
/var/log/bill.log rw,
# End managed section (se197)
EOF
