#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/ci
# Production configuration (ci | security-compliance-devsecops/se207)
# AppArmor profile for ci
insecure_default_cfg rix,
/var/log/ci.log rw,
# End managed section (se207)
EOF
