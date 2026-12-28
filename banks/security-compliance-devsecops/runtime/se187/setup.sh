#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/acct
# Production configuration (acct | security-compliance-devsecops/se187)
# AppArmor profile for acct
LEGACY_DRIFT_SE187 rix,
/var/log/acct.log rw,
# End managed section (se187)
EOF
