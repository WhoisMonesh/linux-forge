#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/exp
# Production configuration (exp | security-compliance-devsecops/se220)
# AppArmor profile for exp
LEGACY_DRIFT_SE220 rix,
/var/log/exp.log rw,
# End managed section (se220)
EOF
