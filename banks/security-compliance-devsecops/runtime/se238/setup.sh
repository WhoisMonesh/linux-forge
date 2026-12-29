#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/img
# Production configuration (img | security-compliance-devsecops/se238)
# AppArmor profile for img
insecure_default_cfg rix,
/var/log/img.log rw,
# End managed section (se238)
EOF
