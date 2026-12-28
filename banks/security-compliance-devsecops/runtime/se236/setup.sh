#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/iam
# Production configuration (iam | security-compliance-devsecops/se236)
# AppArmor profile for iam
LEGACY_DRIFT_SE236 rix,
/var/log/iam.log rw,
# End managed section (se236)
EOF
