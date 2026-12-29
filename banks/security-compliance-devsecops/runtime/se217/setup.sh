#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/edge
# Production configuration (edge | security-compliance-devsecops/se217)
# AppArmor profile for edge
insecure_default_cfg rix,
/var/log/edge.log rw,
# End managed section (se217)
EOF
